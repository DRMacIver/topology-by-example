# Sigma-locally finite base: independent promotion audit

All three completion modules and all three records pass independent mathematical and prose review. Builds pass without warnings.

- PerfectlyNormalSigmaBasis: for closed F, union the closures of the members of layer n whose closures avoid F. Subfamilies of a locally finite family remain locally finite; their closures remain locally finite, and their union is closed. Regularity supplies a basis member with closure missing F around every point outside F. Thus F is the intersection of countably many open complements. Normality is supplied separately exactly as required by PerfectlyNormalSpace. No hidden T1 assumption; empty spaces work.
- SigmaBasisProduct: pairs of layers are enumerated by Nat.pair/unpair. Locally finite product rectangles are justified by the finite product of intersecting index sets; on_range handles duplicate rectangles. The reverse direction fixes a point of each nonempty factor and uses subspace inheritance. Metadata conditions match; forward_lean records the unconditional forward direction.
- OpenLongRaySigmaBasis: each tail Ici(a) is nonempty and countably compact; sigma basis would force second countability, hence Lindelöf and compactness. Its induced order topology and absence of greatest point contradict compactness. The result record states the stronger tail result correctly, not merely the entire-ray claim.

## Canonical comparison

Ran the real content.grid comparison with load_references and book_claims, on a scratch copy of current197-row content overlaid with three records and property role changed to main. No canonical files edited. Outcomes:110 true,87 false,0 unknown. Source claims: pi-base109 true,72 false,1 unknown (integer-broom/S118); book71 true,31 false,22 unknown. All known pi-base claims agree. Four book discrepancies remain:

| Our row | Book | Raw chart mark | Mathematical obstruction |
|---|---|---|---|
| excluded-point-uncountable |15|General p195 col24:1|Compact, not second countable. Countably compact sigma-base spaces are second countable.|
| either-or |17|General p195 col24:1|Same obstruction; contains the uncountable excluded-point component.|
| opc-rationals |35|General p197 col24:1; metrizability p193 col4:1|Not first countable at infinity; a sigma-locally finite base implies first countability.|
| opc-sequential-fan |99|General p201 col24:1|Not first countable at its fan vertex; a sigma-locally finite base implies first countability.|

All five listed printed cells were visually checked in the existing second-edition chart strips, with column labels and row numbers visible. They are unequivocal1 marks, so no transcription edits are appropriate. Book p37 defines sigma-local finiteness as countable union of locally finite families; p22 defines local finiteness using ambient-point neighbourhoods meeting finitely many members. This agrees with the canonical definition and pi-base P54. These are four mathematical source errors, not convention discrepancies. Pin four content-source differences and note source README errata; leave imported layers and adjudications unchanged.

Detailed cells and executable audit: work/sigma-basis-promotion-audit/cells.json and check.py. Reference extracts remain ignored in the same directory.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
