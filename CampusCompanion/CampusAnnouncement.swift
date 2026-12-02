import Foundation

struct CampusAnnouncement {
    let title: String
    let category: String
    let date: String
    let priority: String
    let postedBy: String

    var isUrgent: Bool { priority.caseInsensitiveCompare("Urgent") == .orderedSame }
}

let sampleAnnouncements: [CampusAnnouncement] = [
    CampusAnnouncement(title: "Enrollment Period Extended", category: "Registrar", date: "August 3, 2026", priority: "Urgent", postedBy: "Office of the Registrar"),
    CampusAnnouncement(title: "Library Hours Extended for Finals", category: "Library", date: "August 5, 2026", priority: "Normal", postedBy: "University Library"),
    CampusAnnouncement(title: "Career Fair 2026", category: "Career Center", date: "August 10, 2026", priority: "Normal", postedBy: "Career Services"),
    CampusAnnouncement(title: "Student Council Elections", category: "Student Affairs", date: "August 14, 2026", priority: "Urgent", postedBy: "Student Affairs Office"),
    CampusAnnouncement(title: "Campus Wi-Fi Maintenance Notice", category: "IT Services", date: "August 16, 2026", priority: "Normal", postedBy: "IT Services"),
    CampusAnnouncement(title: "Intramural Sports Sign-Up", category: "Athletics", date: "August 20, 2026", priority: "Normal", postedBy: "Athletics Department")
]
