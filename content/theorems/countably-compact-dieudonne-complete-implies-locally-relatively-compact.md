---
name: A space that is countably compact and Dieudonné complete is locally relatively compact
kind: implication
hypotheses:
- countably-compact
- dieudonne-complete
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T791
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T791 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is countably compact](../properties/countably-compact.md) and [is Dieudonné complete](../properties/dieudonne-complete.md), then $X$ [is locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

$X$ [is pseudocompact](countably-compact-implies-pseudocompact.md) and [is compact](dieudonne-complete-pseudocompact-implies-compact.md). Thus $X$ [is locally relatively compact](compact-implies-locally-relatively-compact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is countably compact and is Dieudonné complete.
* [Novak's space](../spaces/novak-space/index.md) is countably compact and is not locally relatively compact.
* [The space of rational numbers](../spaces/rationals/index.md) is Dieudonné complete and is not locally relatively compact.
