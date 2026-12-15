---
name: A space that is Dieudonné complete and pseudocompact is ω-bounded
kind: implication
hypotheses:
- dieudonne-complete
- pseudocompact
conclusion: omega-bounded
status: lean
lean: TopologyByExample.ForbiddenTriples.T793
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T793 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is Dieudonné complete](../properties/dieudonne-complete.md) and [is pseudocompact](../properties/pseudocompact.md), then $X$ [is ω-bounded](../properties/omega-bounded.md).

## Proof

$X$ [is compact](dieudonne-complete-pseudocompact-implies-compact.md). Thus $X$ [is ω-bounded](compact-implies-omega-bounded.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is Dieudonné complete and is not ω-bounded.
* [The circle](../spaces/circle/index.md) is Dieudonné complete and is pseudocompact.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is not ω-bounded and is pseudocompact.
