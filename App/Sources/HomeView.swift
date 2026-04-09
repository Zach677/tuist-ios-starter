import SwiftUI
import __PROJECT_NAME__Domain

struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "sparkles.rectangle.stack")
                    .font(.system(size: 42))
                Text(__PROJECT_NAME__DomainMarker.title)
                    .font(.title2.weight(.semibold))
                Text("Replace this starter UI with your product surface.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
            }
            .padding(24)
            .navigationTitle("__PROJECT_NAME__")
        }
    }
}

#Preview {
    HomeView()
}
