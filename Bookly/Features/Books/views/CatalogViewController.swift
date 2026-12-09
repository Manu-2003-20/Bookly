import UIKit

class CatalogViewController: UIViewController {
    
    private let books: [Book] = [
        Book(id: 1, title: "The Great Gatsby", author: "F. Scott Fitzgerald"),
        Book(id: 2, title: "Atomic Habits", author: "James Clear"),
        Book(id: 3, title: "Clean Code", author: "Robert C. Martin"),
    ]
    
    private let tableView = UITableView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        title = "Books Catalog"
        
        setupTableView()
        
        for book in books {
            print(book.title)
            print(book.author)
        }
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        tableView.dataSource = self
        tableView.delegate = self
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "BookCell")
    }
}

extension CatalogViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        books.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "BookCell", for: indexPath)
        
        let book = books[indexPath.row]
        
        var content = cell.defaultContentConfiguration()
        content.text = book.title
        content.secondaryText = book.author
        cell.contentConfiguration = content
        
        cell.textLabel?.text = "\(book.title) by \(book.author)"
        return cell
    }
    
}
