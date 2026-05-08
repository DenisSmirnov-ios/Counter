
import UIKit

final class ViewController: UIViewController {
    
  
    @IBOutlet weak var historyTextView: UITextView!
    @IBOutlet weak var minusButton: UIButton!
    @IBOutlet weak var resetButton: UIButton!
    @IBOutlet weak var plusButton: UIButton!
    @IBOutlet weak var tapCount: UILabel!
    
    private var count: Int = 0
    private let timeFormatter = Date.FormatStyle.dateTime.day().month().year().hour().minute().second()
   
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tapCount.text = "Значение счётчика: \(count)"
        historyTextView.text = "История изменений:\n"
    }

    @IBAction func tapPlus(_ sender: Any) {
        count += 1
        tapCount.text = "Значение счётчика: \(count)"
        historyTextView.text.append("[\(Date().formatted(timeFormatter))]: значение изменено на +1\n")
    }
  
    @IBAction func tapMinus(_ sender: Any) {
        if count > 0 {
        count -= 1
        tapCount.text = "Значение счётчика: \(count)"
        historyTextView.text.append("[\(Date().formatted(timeFormatter))]: значение изменено на -1\n")
        } else {
        historyTextView.text.append("[\(Date().formatted(timeFormatter))]: ошибка, значение ниже 0\n")
        }
    }
    
    @IBAction func tapReset(_ sender: Any) {
        count = 0
        tapCount.text = "Значение счётчика: \(count)"
        historyTextView.text.append("[\(Date().formatted(timeFormatter))]: значение сброшено\n")
    }
}
