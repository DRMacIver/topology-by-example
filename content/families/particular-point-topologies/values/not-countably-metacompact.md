---
property: countably-metacompact
value: false
when: [infinite]
status: lean
lean: TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite
---
Suppose every countable open cover had a point-finite open refinement. Every
nonempty member of such a refinement contains the particular point $p$, so
point-finiteness at $p$ makes the collection of nonempty members finite.
Choosing an original cover member containing each of them gives a finite
subcover. The space would therefore be countably compact, hence
[limit point compact](../../../theorems/countably-compact-implies-limit-point-compact.md).
This contradicts the fact that the infinite set of ordinary points has
[no accumulation point](not-limit-point-compact.md). $\blacksquare$
