import Foundation
import PDFKit
import AppKit
let url=URL(fileURLWithPath:CommandLine.arguments[1])
guard let d=PDFDocument(url:url), d.pageCount == 6 else {fatalError("Expected six pages")}
for i in 0..<d.pageCount {
  let p=d.page(at:i)!
  let r=p.bounds(for:.mediaBox)
  guard abs(r.width-792)<0.5 && abs(r.height-612)<0.5 else {fatalError("Unexpected page size")}
  let img=p.thumbnail(of:NSSize(width:1056,height:816),for:.mediaBox)
  let data=NSBitmapImageRep(data:img.tiffRepresentation!)!.representation(using:.png,properties:[:])!
  try data.write(to:url.deletingLastPathComponent().appendingPathComponent("pdf-render-\(i+1).png"))
  print("page \(i+1): \(r.width) × \(r.height) pt")
}
