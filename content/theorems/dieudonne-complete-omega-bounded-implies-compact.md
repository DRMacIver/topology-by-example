---
name: A space that is Dieudonné complete and ω-bounded is compact
kind: implication
hypotheses:
- dieudonne-complete
- omega-bounded
conclusion: compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T796
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T796 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is Dieudonné complete](../properties/dieudonne-complete.md) and [is ω-bounded](../properties/omega-bounded.md), then $X$ [is compact](../properties/compact.md).

## Proof

$X$ [is countably compact](omega-bounded-implies-countably-compact.md) and [is pseudocompact](countably-compact-implies-pseudocompact.md). Thus $X$ [is compact](dieudonne-complete-pseudocompact-implies-compact.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is not compact and is Dieudonné complete.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not compact and is ω-bounded.
* [The circle](../spaces/circle/index.md) is Dieudonné complete and is ω-bounded.
