---
name: A space that has a generic point and is ultraparacompact is ultraconnected
kind: implication
hypotheses:
- has-generic-point
- ultraparacompact
conclusion: ultraconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T502
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T502 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has a generic point](../properties/has-generic-point.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is ultraconnected](../properties/ultraconnected.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is hyperconnected](has-generic-point-implies-hyperconnected.md). It follows that $X$ [is strongly connected](hyperconnected-implies-strongly-connected.md).

Thus $X$ [is ultraconnected](normal-strongly-connected-implies-ultraconnected.md). $\blacksquare$

## Examples

* [The uncountable cofinite-plus-generic spectrum](../spaces/spec-reals/index.md) has a generic point and is not ultraconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a generic point and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) is not ultraconnected and is ultraparacompact.
