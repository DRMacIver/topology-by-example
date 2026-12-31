---
name: Groupable ω-subcovers of Rothberger spaces in the Laver model
kind: implication
hypotheses: [rothberger, omega-lindelof]
conclusion: omega-choose-groupable
axioms: [laver-intersections]
status: lean
lean: TopologyByExample.LaverMasks.Principles.groupable
---
## Statement

Assume the
[selection principles for finite intersections and Schreier sets](../axioms/laver-intersections.md).
Every [Rothberger](../properties/rothberger.md)
[ω-Lindelöf](../properties/omega-lindelof.md) space has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

The selection principles for Schreier sets make the space
[Hurewicz](schreier-rothberger-hurewicz.md).
Selection for finite intersections then gives
[groupable ω-subcovers](laver-hurewicz-groupable.md).
$\blacksquare$
