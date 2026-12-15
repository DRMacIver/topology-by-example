---
name: A space that is strongly connected and ultraparacompact has finitely generated total homology
kind: implication
hypotheses:
- strongly-connected
- ultraparacompact
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.ForbiddenTriples.T130
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T130 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is strongly connected](../properties/strongly-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [has finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

Suppose instead that $X$ does not have finitely generated total homology. It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is ultraconnected](normal-strongly-connected-implies-ultraconnected.md).

It follows that $X$ [is strongly paracompact](ultraparacompact-implies-strongly-paracompact.md), [is paracompact](strongly-paracompact-implies-paracompact.md), and [is metacompact](paracompact-implies-metacompact.md). It follows that $X$ [has at least two points](subsingleton-implies-finitely-generated-homology.md) and [is not functionally Hausdorff](strongly-connected-functionally-hausdorff-implies-subsingleton.md).

Since $X$ is not functionally Hausdorff, it is nonempty. It follows that $X$ [is not acyclic](acyclic-implies-finitely-generated-homology.md), [is not contractible](contractible-implies-acyclic.md), and [has no focal point](has-focal-point-implies-contractible.md).

It follows that $X$ [is not compact](compact-ultraconnected-implies-has-focal-point.md). But $X$ [is compact](ultraconnected-metacompact-implies-compact.md), a contradiction. $\blacksquare$

## Examples

* [The Kirch space](../spaces/kirch-space/index.md) does not have finitely generated total homology and is strongly connected.
* [The space of rational numbers](../spaces/rationals/index.md) does not have finitely generated total homology and is ultraparacompact.
* [The empty space](../spaces/empty-space/index.md) is strongly connected and is ultraparacompact.
