/// [text] without the accents of French and Italian: É stands with E.
String withoutAccents(String text) => text
    .replaceAll(RegExp('[àâäáã]'), 'a')
    .replaceAll(RegExp('[ÀÂÄÁÃ]'), 'A')
    .replaceAll('ç', 'c')
    .replaceAll('Ç', 'C')
    .replaceAll(RegExp('[éèêë]'), 'e')
    .replaceAll(RegExp('[ÉÈÊË]'), 'E')
    .replaceAll(RegExp('[îïìí]'), 'i')
    .replaceAll(RegExp('[ÎÏÌÍ]'), 'I')
    .replaceAll(RegExp('[ôöòóõ]'), 'o')
    .replaceAll(RegExp('[ÔÖÒÓÕ]'), 'O')
    .replaceAll(RegExp('[ùûüú]'), 'u')
    .replaceAll(RegExp('[ÙÛÜÚ]'), 'U')
    .replaceAll('œ', 'oe')
    .replaceAll('Œ', 'OE');
