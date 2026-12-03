// Development-only macOS Vision comparison. This is not an iOS device test.
// Matches expo-text-extractor 2.0.0's VNRecognizeTextRequest defaults and image
// handler, rather than claiming native app accuracy from a mocked adapter.
import Foundation
import Vision
import ImageIO
import Darwin

var cases: [[String: Any]] = []
for file in CommandLine.arguments.dropFirst() {
    let url = URL(fileURLWithPath: file)
    let started = Date()
    do {
        guard let source = CGImageSourceCreateWithURL(url as CFURL, nil),
              let image = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
            throw NSError(domain: "GildestaOcrBenchmark", code: 1,
                          userInfo: [NSLocalizedDescriptionKey: "Could not decode local image"])
        }
        let request = VNRecognizeTextRequest()
        try VNImageRequestHandler(cgImage: image).perform([request])
        let lines: [[String: Any]] = (request.results ?? []).compactMap { observation in
            guard let candidate = observation.topCandidates(1).first else { return nil }
            return ["text": candidate.string,
                    "uncalibratedVisionScore": Double(candidate.confidence),
                    "box": ["x": observation.boundingBox.minX, "y": observation.boundingBox.minY,
                            "width": observation.boundingBox.width, "height": observation.boundingBox.height]]
        }
        var usage = rusage()
        let memoryStatus = getrusage(RUSAGE_SELF, &usage)
        cases.append([
            "id": url.deletingPathExtension().lastPathComponent,
            "text": lines.compactMap { $0["text"] as? String }.joined(separator: "\n"),
            "lines": lines, "durationMs": Int(Date().timeIntervalSince(started) * 1000),
            "processMaxRssMB": memoryStatus == 0 ? Double(usage.ru_maxrss) / 1_048_576 : -1,
            "requestRevision": request.revision, "languages": request.recognitionLanguages,
            "recognitionLevel": request.recognitionLevel.rawValue
        ])
    } catch {
        cases.append(["id": url.lastPathComponent, "error": String(describing: error)])
    }
}
let report: [String: Any] = [
    "engine": "Apple Vision on macOS",
    "platform": ProcessInfo.processInfo.operatingSystemVersionString,
    "caveat": "Mac benchmark, not iPhone performance or native-app acceptance. RSS includes Swift/Vision overhead and is cumulative. Vision scores are not accuracy probabilities; the installed iOS wrapper does not expose them.",
    "corpus": "SJW handwritten recipe-card scans, uploaded by Jengod to Wikimedia Commons, CC BY-SA 4.0",
    "license": "https://creativecommons.org/licenses/by-sa/4.0/",
    "cases": cases
]
let output = try JSONSerialization.data(withJSONObject: report, options: [.prettyPrinted, .sortedKeys])
print(String(decoding: output, as: UTF8.self))
