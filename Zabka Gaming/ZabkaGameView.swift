import Foundation
import SwiftUI

struct ZabkaEntryScreen: View {
    @StateObject private var loader: ZabkaWebLoader

    init(loader: ZabkaWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            ZabkaWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                ZabkaProgressIndicator(value: percent)
            case .failure(let err):
                ZabkaErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                ZabkaOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct ZabkaProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            ZabkaLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct ZabkaErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct ZabkaOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
