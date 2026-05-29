import SwiftUI
import MessageUI

struct ContentView: View {
    @State private var showCamera = false
    @State private var capturedImage: UIImage?
    @State private var showMessageComposer = false
    @State private var showAlert = false
    @State private var alertMessage = ""

    private let recipientNumber = "+4915160177149"

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.4, green: 0.49, blue: 0.92),
                    Color(red: 0.46, green: 0.29, blue: 0.64)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 40) {
                Text("Foto Sender")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(.white)

                Button {
                    if UIImagePickerController.isSourceTypeAvailable(.camera) {
                        showCamera = true
                    } else {
                        alertMessage = "Kamera ist auf diesem Gerät nicht verfügbar."
                        showAlert = true
                    }
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "camera.fill")
                            .font(.title2)
                        Text("Foto aufnehmen & senden")
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(Color(red: 0.46, green: 0.29, blue: 0.64))
                    .padding(.horizontal, 32)
                    .padding(.vertical, 18)
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.25), radius: 12, y: 6)
                }
            }
        }
        .fullScreenCover(isPresented: $showCamera) {
            CameraView { image in
                capturedImage = image
            }
        }
        .onChange(of: showCamera) { _, isPresented in
            guard !isPresented, capturedImage != nil else { return }
            if MFMessageComposeViewController.canSendText() {
                showMessageComposer = true
            } else {
                alertMessage = "iMessage ist auf diesem Gerät nicht verfügbar."
                showAlert = true
                capturedImage = nil
            }
        }
        .sheet(isPresented: $showMessageComposer) {
            if let image = capturedImage {
                MessageComposerView(
                    image: image,
                    recipient: recipientNumber
                ) { _ in
                    showMessageComposer = false
                    capturedImage = nil
                }
            }
        }
        .alert(alertMessage, isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        }
    }
}

#Preview {
    ContentView()
}
