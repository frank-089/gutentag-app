import SwiftUI
import MessageUI

struct MessageComposerView: UIViewControllerRepresentable {
    let image: UIImage
    let recipient: String
    let onComplete: (MessageComposeResult) -> Void

    func makeUIViewController(context: Context) -> MFMessageComposeViewController {
        let controller = MFMessageComposeViewController()
        controller.recipients = [recipient]
        controller.messageComposeDelegate = context.coordinator

        if let imageData = image.jpegData(compressionQuality: 0.8) {
            controller.addAttachmentData(
                imageData,
                typeIdentifier: "public.jpeg",
                filename: "foto.jpg"
            )
        }

        return controller
    }

    func updateUIViewController(
        _ uiViewController: MFMessageComposeViewController,
        context: Context
    ) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, MFMessageComposeViewControllerDelegate {
        let parent: MessageComposerView

        init(_ parent: MessageComposerView) {
            self.parent = parent
        }

        func messageComposeViewController(
            _ controller: MFMessageComposeViewController,
            didFinishWith result: MessageComposeResult
        ) {
            parent.onComplete(result)
        }
    }
}
