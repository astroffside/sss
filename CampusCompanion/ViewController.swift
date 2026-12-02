import UIKit
import PhotosUI
import CoreLocation
import MapKit

final class ViewController: UIViewController {
    @IBOutlet private weak var nameTextField: UITextField!
    @IBOutlet private weak var notifySwitch: UISwitch!
    @IBOutlet private weak var roleSegmentedControl: UISegmentedControl!
    @IBOutlet private weak var eventDatePicker: UIDatePicker!
    @IBOutlet private weak var guestStepper: UIStepper!
    @IBOutlet private weak var guestCountLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Campus Companion"
        navigationItem.largeTitleDisplayMode = .never
        roleSegmentedControl.selectedSegmentIndex = 0
        eventDatePicker.minimumDate = Calendar.current.startOfDay(for: Date())
        guestStepper.minimumValue = 1
        guestStepper.maximumValue = 20
        guestStepper.value = 1
        updateGuestCount()
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Profile", style: .plain, target: self, action: #selector(openProfile))
    }

    @objc private func openProfile() {
        navigationController?.pushViewController(ProfileLocationViewController(), animated: true)
    }

    @IBAction private func guestStepperChanged(_ sender: UIStepper) {
        updateGuestCount()
    }

    @IBAction private func exploreButtonTapped(_ sender: UIButton) {
        nameTextField.resignFirstResponder()
        performSegue(withIdentifier: "ShowDetailSegue", sender: self)
    }

    @IBAction private func announcementsButtonTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "ShowAnnouncementsSegue", sender: self)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "ShowDetailSegue",
              let destination = segue.destination as? DetailViewController else { return }

        let enteredName = nameTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        destination.studentName = enteredName.isEmpty ? "Student" : enteredName
        destination.notificationsEnabled = notifySwitch.isOn
        destination.selectedRole = roleSegmentedControl.selectedSegmentIndex == 0 ? "Student" : "Faculty"
        destination.preferredEventDate = eventDatePicker.date
        destination.numberOfGuests = Int(guestStepper.value)
    }

    private func updateGuestCount() {
        guestCountLabel.text = "\(Int(guestStepper.value)) guest\(guestStepper.value == 1 ? "" : "s")"
    }
}

/// Exercise 6: a locally saved profile photo and campus location.
final class ProfileLocationViewController: UIViewController, PHPickerViewControllerDelegate, CLLocationManagerDelegate {
    private let photoView = UIImageView()
    private let mapView = MKMapView()
    private let distanceLabel = UILabel()
    private let locationManager = CLLocationManager()
    // FEU Institute of Technology, Manila. Change this coordinate for another campus.
    private let campus = CLLocation(latitude: 14.6049, longitude: 120.9897)
    private var photoURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("profile-photo.jpg")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Profile & Campus"
        view.backgroundColor = .systemBackground
        photoView.image = UIImage(contentsOfFile: photoURL.path) ?? UIImage(systemName: "person.crop.circle")
        photoView.contentMode = .scaleAspectFill
        photoView.clipsToBounds = true
        photoView.layer.cornerRadius = 60
        photoView.heightAnchor.constraint(equalToConstant: 120).isActive = true
        photoView.widthAnchor.constraint(equalToConstant: 120).isActive = true
        let photoRow = UIStackView(arrangedSubviews: [photoView])
        photoRow.alignment = .center
        let chooseButton = UIButton(type: .system)
        chooseButton.setTitle("Choose Photo", for: .normal)
        chooseButton.addTarget(self, action: #selector(choosePhoto), for: .touchUpInside)
        distanceLabel.text = "Location not yet available"
        distanceLabel.textAlignment = .center
        distanceLabel.numberOfLines = 0
        mapView.heightAnchor.constraint(equalToConstant: 280).isActive = true
        mapView.setRegion(MKCoordinateRegion(center: campus.coordinate, latitudinalMeters: 800, longitudinalMeters: 800), animated: false)
        let pin = MKPointAnnotation()
        pin.coordinate = campus.coordinate
        pin.title = "FEU Institute of Technology"
        mapView.addAnnotation(pin)
        let stack = UIStackView(arrangedSubviews: [photoRow, chooseButton, mapView, distanceLabel])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20)
        ])
        locationManager.delegate = self
        updateAuthorization(locationManager.authorizationStatus)
    }

    @objc private func choosePhoto() {
        var configuration = PHPickerConfiguration()
        configuration.filter = .images
        configuration.selectionLimit = 1
        let picker = PHPickerViewController(configuration: configuration)
        picker.delegate = self
        present(picker, animated: true)
    }

    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        picker.dismiss(animated: true)
        guard let provider = results.first?.itemProvider, provider.canLoadObject(ofClass: UIImage.self) else { return }
        provider.loadObject(ofClass: UIImage.self) { [weak self] object, _ in
            guard let image = object as? UIImage, let data = image.jpegData(compressionQuality: 0.8), let self = self else { return }
            do {
                try data.write(to: self.photoURL, options: .atomic)
                DispatchQueue.main.async { self.photoView.image = image }
            } catch {
                DispatchQueue.main.async { self.distanceLabel.text = "Could not save profile photo." }
            }
        }
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        updateAuthorization(manager.authorizationStatus)
    }

    private func updateAuthorization(_ status: CLAuthorizationStatus) {
        switch status {
        case .notDetermined: locationManager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            mapView.showsUserLocation = true
            locationManager.requestLocation()
        case .denied, .restricted: distanceLabel.text = "Location access is unavailable. Enable it in Settings."
        @unknown default: distanceLabel.text = "Location authorization is unavailable."
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        distanceLabel.text = String(format: "Campus is %.2f km away", location.distance(from: campus) / 1000)
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        distanceLabel.text = "Could not determine your location."
    }
}
