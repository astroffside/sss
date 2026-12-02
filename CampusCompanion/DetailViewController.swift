import UIKit

final class DetailViewController: UIViewController {
    @IBOutlet private weak var messageLabel: UILabel!

    var studentName = "Student"
    var notificationsEnabled = false
    var selectedRole = "Student"
    var preferredEventDate = Date()
    var numberOfGuests = 1
    var announcement: CampusAnnouncement?

    override func viewDidLoad() {
        super.viewDidLoad()
        ensureMessageLabel()
        if let announcement {
            title = "Announcement Details"
            messageLabel.text = "\(announcement.title)\n\nCategory: \(announcement.category)\nDate: \(announcement.date)\nPriority: \(announcement.priority)\nPosted by: \(announcement.postedBy)"
            return
        }

        title = "Campus Events"
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        let notificationStatus = notificationsEnabled ? "on" : "off"
        let guestText = "\(numberOfGuests) guest\(numberOfGuests == 1 ? "" : "s")"
        messageLabel.text = "Welcome, \(studentName)! (\(selectedRole))\nNotifications: \(notificationStatus).\nEvent: \(dateFormatter.string(from: preferredEventDate))\nGuests: \(guestText)"
    }

    private func ensureMessageLabel() {
        guard messageLabel == nil else { return }
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title3)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            label.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            label.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24)
        ])
        messageLabel = label
    }
}
