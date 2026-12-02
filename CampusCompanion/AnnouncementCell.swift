import UIKit

final class AnnouncementCell: UITableViewCell {
    static let reuseIdentifier = "AnnouncementCell"

    private let iconView = UIImageView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let priorityBadge = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        buildInterface()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func prepareForReuse() {
        super.prepareForReuse()
        priorityBadge.isHidden = true
        iconView.tintColor = .systemBlue
    }

    func configure(with announcement: CampusAnnouncement) {
        titleLabel.text = announcement.title
        subtitleLabel.text = "\(announcement.category) · \(announcement.date)"
        priorityBadge.isHidden = !announcement.isUrgent
        iconView.image = UIImage(systemName: announcement.isUrgent ? "exclamationmark.megaphone.fill" : "megaphone.fill")
        iconView.tintColor = announcement.isUrgent ? .systemRed : .systemBlue
        accessibilityLabel = "\(announcement.priority): \(announcement.title), \(subtitleLabel.text ?? "")"
    }

    private func buildInterface() {
        selectionStyle = .default
        iconView.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 22, weight: .semibold)
        iconView.contentMode = .scaleAspectFit
        iconView.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.font = .preferredFont(forTextStyle: .headline)
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.font = .preferredFont(forTextStyle: .subheadline)
        subtitleLabel.textColor = .secondaryLabel
        subtitleLabel.numberOfLines = 0
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false

        priorityBadge.text = "URGENT"
        priorityBadge.font = .systemFont(ofSize: 10, weight: .bold)
        priorityBadge.textColor = .white
        priorityBadge.backgroundColor = .systemRed
        priorityBadge.layer.cornerRadius = 6
        priorityBadge.clipsToBounds = true
        priorityBadge.textAlignment = .center
        priorityBadge.translatesAutoresizingMaskIntoConstraints = false

        let labels = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        labels.axis = .vertical
        labels.spacing = 4
        labels.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(iconView)
        contentView.addSubview(labels)
        contentView.addSubview(priorityBadge)
        NSLayoutConstraint.activate([
            iconView.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            iconView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 32), iconView.heightAnchor.constraint(equalToConstant: 32),
            labels.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 14),
            labels.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            labels.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            labels.trailingAnchor.constraint(equalTo: priorityBadge.leadingAnchor, constant: -8),
            priorityBadge.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor),
            priorityBadge.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            priorityBadge.widthAnchor.constraint(equalToConstant: 58), priorityBadge.heightAnchor.constraint(equalToConstant: 20)
        ])
    }
}
