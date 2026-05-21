import UIKit

final class ViewController: UIViewController {

    // MARK: - IBOutlets

    @IBOutlet private weak var historyTextView: UITextView!
    @IBOutlet private weak var minusButton: UIButton!
    @IBOutlet private weak var resetButton: UIButton!
    @IBOutlet private weak var plusButton: UIButton!
    @IBOutlet private weak var counterLabel: UILabel!

    // MARK: - Properties

    private var counter = 0

    private let dateFormatter = Date.FormatStyle.dateTime
        .day()
        .month()
        .year()
        .hour()
        .minute()
        .second()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }

    // MARK: - IBActions

    @IBAction private func tapPlus(_ sender: Any) {
        counter += 1
        
        updateCounterLabel()
        appendHistory(
            "[\(Date().formatted(dateFormatter))]: значение изменено на +1\n"
        )
    }

    @IBAction private func tapMinus(_ sender: Any) {
        if counter > 0 {
            counter -= 1
            
            updateCounterLabel()
            appendHistory(
                "[\(Date().formatted(dateFormatter))]: значение изменено на -1\n"
            )
        } else {
            appendHistory(
                "[\(Date().formatted(dateFormatter))]: ошибка, значение ниже 0\n"
            )
        }
    }

    @IBAction private func tapReset(_ sender: Any) {
        counter = 0
        
        updateCounterLabel()
        appendHistory(
            "[\(Date().formatted(dateFormatter))]: значение сброшено\n"
        )
    }

    // MARK: - Private Methods

    private func setupUI() {
        updateCounterLabel()
        historyTextView.text = "История изменений:\n"
    }

    private func updateCounterLabel() {
        counterLabel.text = "Значение счётчика: \(counter)"
    }

    private func appendHistory(_ text: String) {
        historyTextView.text.append(text)

        let range = NSRange(
            location: historyTextView.text.count - 1,
            length: 1
        )

        historyTextView.scrollRangeToVisible(range)
    }
}
