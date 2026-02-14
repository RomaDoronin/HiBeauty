import UIKit

final class TextViewTestViewController: UIViewController {
    let textView = MyTextViewWithLabel()
    let tableView = UITableView()

    var cells: [UIView] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        textView.backgroundColor = .green

        view.addSubview(textView)
        textView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            textView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            textView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            textView.topAnchor.constraint(equalTo: view.topAnchor, constant: 200)
        ])

        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.topAnchor.constraint(equalTo: textView.bottomAnchor)
        ])
        tableView.backgroundColor = .purple
        tableView.dataSource = self
        tableView.register(RDTableViewCell.self, forCellReuseIdentifier: "RDTableViewCell")

        textView.textViewDidChange = { [weak self] text in
            if text.lowercased().contains("err1") {
                self?.textView.errorText = "Error!"
            } else if text.lowercased().contains("err2") {
                self?.textView.errorText = "Error! Error! Error! Error! Error! Error! Error! Error! Error! Error! Error! Error! Error! Error! Error! "
            } else {
                self?.textView.errorText = nil
            }
        }
        
        
    }
    
    let colors: [UIColor] = [
        .red,
        .green,
        .blue,
        .red,
        .green,
        .blue,
        .red,
        .green,
        .blue,
        .green,
        .blue,
        .red,
        .green,
        .blue,
        .green,
        .blue,
        .red,
        .green,
        .blue,
    ]
}

extension TextViewTestViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        colors.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = RDTableViewCell()
        cell.configurate(color: colors[indexPath.row])
        return cell
    }
}

final class RDTableViewCell: UITableViewCell {
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
    }

    func configurate(color: UIColor) {
        textLabel?.text = "\(color)"
        backgroundColor = color

        contentView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            contentView.heightAnchor.constraint(equalToConstant: 44)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

final class MyTextViewWithLabel: UIView {
    private let label = UILabel()
    private let myTextView = MyTextView()

    var textViewDidChange: ((String) -> Void)? {
        get {
            myTextView.textViewDidChange
        }
        set {
            myTextView.textViewDidChange = newValue
        }
    }

    var errorText: String? {
        get { label.text }
        set {
            if let newValue, !newValue.isEmpty {
                label.text = newValue
            } else {
                label.text = " "
            }
        }
    }

    init() {
        super.init(frame: .zero)

        label.font = .systemFont(ofSize: 12, weight: .semibold)
        label.textColor = .red
        label.numberOfLines = 0
        label.text = " "

        myTextView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(myTextView)
        NSLayoutConstraint.activate([
            myTextView.leadingAnchor.constraint(equalTo: leadingAnchor),
            myTextView.trailingAnchor.constraint(equalTo: trailingAnchor),
            myTextView.topAnchor.constraint(equalTo: topAnchor)
        ])

        label.translatesAutoresizingMaskIntoConstraints = false
        addSubview(label)
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: leadingAnchor),
            label.trailingAnchor.constraint(equalTo: trailingAnchor),
            label.bottomAnchor.constraint(equalTo: bottomAnchor),
            label.topAnchor.constraint(equalTo: myTextView.bottomAnchor, constant: 8)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

final class MyTextView: UIView {
    private let textView: UITextView = {
        let view = UITextView()
        view.font = .systemFont(ofSize: 14, weight: .semibold)
        view.isScrollEnabled = false
        view.textContainer.lineFragmentPadding = 0
        view.textContainerInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        view.backgroundColor = .clear
        return view
    }()

    var textViewDidChange: ((String) -> Void)?

    init() {
        super.init(frame: .zero)

        layer.cornerRadius = 12

        addSubview(textView)
        textView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            textView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 40),
            textView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -40),
            textView.centerYAnchor.constraint(equalTo: centerYAnchor),

            textView.topAnchor.constraint(greaterThanOrEqualTo: topAnchor, constant: 8),
            textView.topAnchor.constraint(lessThanOrEqualTo: topAnchor, constant: 10),

            textView.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -8),
            textView.bottomAnchor.constraint(greaterThanOrEqualTo: bottomAnchor, constant: -10)
        ])

        NSLayoutConstraint.activate([
            heightAnchor.constraint(greaterThanOrEqualToConstant: 40)
        ])

        textView.delegate = self
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension MyTextView: UITextViewDelegate {
    func textViewDidChange(_ textView: UITextView) {
        textViewDidChange?(textView.text)
    }
}
