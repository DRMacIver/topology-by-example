---
name: A space that is Dieudonné complete and pseudocompact is locally relatively compact
kind: implication
hypotheses:
- dieudonne-complete
- pseudocompact
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T792
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T792 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is Dieudonné complete](../properties/dieudonne-complete.md) and [is pseudocompact](../properties/pseudocompact.md), then $X$ [is locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

$X$ [is compact](dieudonne-complete-pseudocompact-implies-compact.md). Thus $X$ [is locally relatively compact](compact-implies-locally-relatively-compact.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is Dieudonné complete and is not locally relatively compact.
* [The circle](../spaces/circle/index.md) is Dieudonné complete and is pseudocompact.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is not locally relatively compact and is pseudocompact.
