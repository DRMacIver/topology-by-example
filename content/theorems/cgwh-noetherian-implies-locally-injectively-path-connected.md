---
name: A space that is CGWH and Noetherian is locally injectively path connected
kind: implication
hypotheses:
- cgwh
- noetherian
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T148
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T148 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is CGWH](../properties/cgwh.md) and [is Noetherian](../properties/noetherian.md), then $X$ [is locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

$X$ [is weak Hausdorff](cgwh-implies-weak-hausdorff.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is finite](noetherian-unique-sequential-limits-implies-finite.md), [is countable](finite-implies-countable.md), and [is T₁](weak-hausdorff-implies-t1.md).

It follows that $X$ [is a Baire space](finite-implies-baire.md), [is coherent](noetherian-implies-coherent.md), and [has a basis of compact open sets](noetherian-implies-compact-open-basis.md). It follows that $X$ [is Hausdorff](countable-t1-baire-coherent-compact-open-basis-implies-t2.md), [is Alexandrov](finite-implies-alexandrov.md), and [is locally path connected](alexandrov-implies-locally-path-connected.md).

Thus $X$ [is locally injectively path connected](hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is CGWH and is not locally injectively path connected.
* [The empty space](../spaces/empty-space/index.md) is CGWH and is Noetherian.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not locally injectively path connected and is Noetherian.
