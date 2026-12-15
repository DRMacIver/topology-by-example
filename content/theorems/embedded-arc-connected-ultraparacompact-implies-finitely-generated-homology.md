---
name: A space that is connected by embedded arcs and ultraparacompact has finitely generated total homology
kind: implication
hypotheses:
- embedded-arc-connected
- ultraparacompact
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.ForbiddenTriples.T272
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T272 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [has finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

$X$ [is arc connected](embedded-arc-connected-implies-arc-connected.md), [is path connected](arc-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](embedded-arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [has at most one point](indiscrete-t0-implies-subsingleton.md). Thus $X$ [has finitely generated total homology](subsingleton-implies-finitely-generated-homology.md). $\blacksquare$

## Examples

* [The uncountable bouquet of circles](../spaces/uncountable-bouquet/index.md) is connected by embedded arcs and does not have finitely generated total homology.
* [The empty space](../spaces/empty-space/index.md) is connected by embedded arcs and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) does not have finitely generated total homology and is ultraparacompact.
