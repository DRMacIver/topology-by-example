---
name: A space that is CGWH and Noetherian is locally simply connected
kind: implication
hypotheses:
- cgwh
- noetherian
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T509
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T509 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is CGWH](../properties/cgwh.md) and [is Noetherian](../properties/noetherian.md), then $X$ [is locally simply connected](../properties/locally-simply-connected.md).

## Proof

$X$ [is weak Hausdorff](cgwh-implies-weak-hausdorff.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is finite](noetherian-unique-sequential-limits-implies-finite.md), [is T₁](weak-hausdorff-implies-t1.md), and [is linearly orderable](finite-t1-implies-linearly-orderable.md).

It follows that $X$ [is locally orderable](linearly-orderable-implies-locally-orderable.md), [is Alexandrov](finite-implies-alexandrov.md), and [is locally path connected](alexandrov-implies-locally-path-connected.md). It follows that $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md).

Thus $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is CGWH and is not locally simply connected.
* [The empty space](../spaces/empty-space/index.md) is CGWH and is Noetherian.
* [The Noetherian space of a maximal almost disjoint family](../spaces/noetherian-mad/index.md) is not locally simply connected and is Noetherian.
