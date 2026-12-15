---
name: A space that has the cofinite topology and is ultraparacompact is a $C$-space
kind: implication
hypotheses:
- has-cofinite-topology
- ultraparacompact
conclusion: c-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T314
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T314 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [has the cofinite topology](../properties/has-cofinite-topology.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is a $C$-space](../properties/c-space.md).

## Proof

$X$ [is Noetherian](has-cofinite-topology-implies-noetherian.md), [is locally connected](noetherian-implies-locally-connected.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md). It follows that $X$ [is normal](ultranormal-implies-normal.md), [is T₁](has-cofinite-topology-implies-t1.md), and [is R₀](t1-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). It follows that $X$ [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md) and [is a $B$-space](alexandrov-implies-b-space.md).

Thus $X$ [is a $C$-space](b-space-implies-c-space.md). $\blacksquare$

## Examples

* [The cofinite topology on $\mathbb{R}$](../spaces/cofinite-reals/index.md) is not a $C$-space and has the cofinite topology.
* [The space of rational numbers](../spaces/rationals/index.md) is not a $C$-space and is ultraparacompact.
* [The empty space](../spaces/empty-space/index.md) has the cofinite topology and is ultraparacompact.
