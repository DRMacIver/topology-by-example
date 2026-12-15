---
name: A space that is a $G_\delta$ space and ultraparacompact is completely normal
kind: implication
hypotheses:
- gdelta-space
- ultraparacompact
conclusion: completely-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T574
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T574 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is a $G_\delta$ space](../properties/gdelta-space.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is completely normal](../properties/completely-normal.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is perfectly normal](normal-gdelta-space-implies-perfectly-normal.md). Thus $X$ [is completely normal](perfectly-normal-implies-completely-normal.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is not completely normal and is a $G_\delta$ space.
* [The Dieudonné plank on the reals](../spaces/dieudonne-plank/index.md) is not completely normal and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) is a $G_\delta$ space and is ultraparacompact.
