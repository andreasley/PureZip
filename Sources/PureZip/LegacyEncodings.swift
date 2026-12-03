import Foundation

/// Convenience constants for the classic Mac OS text encodings, for use as
/// `legacyNameEncoding` when reading archives created on pre-OS X systems
/// (e.g. by StuffIt or the classic Finder).
///
/// Foundation already provides `.macOSRoman`; these expose the other common
/// script-specific variants through the same `String.Encoding` type.
public extension String.Encoding {
    /// Classic Mac OS Japanese (a Shift-JIS variant).
    static let macOSJapanese = String.Encoding(classicMacCFEncoding: 1)
    /// Classic Mac OS Traditional Chinese (Big-5 based).
    static let macOSChineseTraditional = String.Encoding(classicMacCFEncoding: 2)
    /// Classic Mac OS Simplified Chinese (GB 2312 based).
    static let macOSChineseSimplified = String.Encoding(classicMacCFEncoding: 25)
    /// Classic Mac OS Korean (EUC-KR based).
    static let macOSKorean = String.Encoding(classicMacCFEncoding: 3)
    /// Classic Mac OS Cyrillic.
    static let macOSCyrillic = String.Encoding(classicMacCFEncoding: 7)
    /// Classic Mac OS Greek.
    static let macOSGreek = String.Encoding(classicMacCFEncoding: 6)
    /// Classic Mac OS Turkish.
    static let macOSTurkish = String.Encoding(classicMacCFEncoding: 35)
    /// Classic Mac OS Central European (Czech, Polish, Hungarian, ...).
    static let macOSCentralEuropean = String.Encoding(classicMacCFEncoding: 29)
    /// Classic Mac OS Hebrew.
    static let macOSHebrew = String.Encoding(classicMacCFEncoding: 5)
    /// Classic Mac OS Arabic.
    static let macOSArabic = String.Encoding(classicMacCFEncoding: 4)
    /// Classic Mac OS Thai.
    static let macOSThai = String.Encoding(classicMacCFEncoding: 21)
    /// Classic Mac OS Croatian.
    static let macOSCroatian = String.Encoding(classicMacCFEncoding: 36)
    /// Classic Mac OS Icelandic.
    static let macOSIcelandic = String.Encoding(classicMacCFEncoding: 37)
    /// Classic Mac OS Romanian.
    static let macOSRomanian = String.Encoding(classicMacCFEncoding: 38)
}

private extension String.Encoding {
    /// Builds a `String.Encoding` from the Core Foundation `CFStringEncoding`
    /// value of a classic Mac OS script encoding (`kCFStringEncodingMac*`).
    ///
    /// Foundation represents CF encodings that have no dedicated
    /// `NSStringEncoding` constant as `cfEncoding | 0x8000_0000`, which is
    /// exactly what `CFStringConvertEncodingToNSStringEncoding` returns for
    /// these values. The mapping is hard-coded here because the
    /// `CFStringEncodings` enum is not available on non-Apple platforms.
    init(classicMacCFEncoding cfEncoding: UInt32) {
        self.init(rawValue: UInt(cfEncoding) | 0x8000_0000)
    }
}
