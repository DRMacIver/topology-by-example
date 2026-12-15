---
name: A space that is a $k_{\omega,3}$-space and Noetherian is locally simply connected
kind: implication
hypotheses:
- k-omega-3-space
- noetherian
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T738
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T738 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is Noetherian](../properties/noetherian.md), then $X$ [is locally simply connected](../properties/locally-simply-connected.md).

## Proof

$X$ [is $k_1$-Hausdorff](k-omega-3-space-implies-k1-hausdorff.md), [is KC](k1-hausdorff-implies-kc-space.md), and [has a basis of compact open sets](noetherian-implies-compact-open-basis.md). It follows that $X$ [is zero-dimensional](kc-compact-open-basis-implies-zero-dimensional.md), [is locally connected](noetherian-implies-locally-connected.md), and [is hereditarily Lindelöf](noetherian-implies-hereditarily-lindelof.md).

It follows that $X$ [is Lindelöf](hereditarily-lindelof-implies-lindelof.md), [is second countable](locally-connected-zero-dimensional-lindelof-implies-second-countable.md), and [is compact](noetherian-implies-compact.md). It follows that $X$ [has closed retracts](compact-kc-space-implies-closed-retracts.md), [is T₁](closed-retracts-implies-t1.md), and [is linearly orderable](zero-dimensional-second-countable-t1-implies-linearly-orderable.md).

It follows that $X$ [is locally orderable](linearly-orderable-implies-locally-orderable.md), [is locally path connected](locally-connected-zero-dimensional-implies-locally-path-connected.md), and [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md). Thus $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,3}$-space and is not locally simply connected.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is Noetherian.
* [The Noetherian space of a maximal almost disjoint family](../spaces/noetherian-mad/index.md) is not locally simply connected and is Noetherian.
