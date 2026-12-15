---
name: A space that is CGWH and Noetherian has finitely generated total homology
kind: implication
hypotheses:
- cgwh
- noetherian
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.ForbiddenTriples.T437
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T437 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is CGWH](../properties/cgwh.md) and [is Noetherian](../properties/noetherian.md), then $X$ [has finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

$X$ [is weak Hausdorff](cgwh-implies-weak-hausdorff.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is finite](noetherian-unique-sequential-limits-implies-finite.md), [is countable](finite-implies-countable.md), and [is T₁](weak-hausdorff-implies-t1.md).

It follows that $X$ [is totally path disconnected](countable-t1-implies-totally-path-disconnected.md). Thus $X$ [has finitely generated total homology](finite-totally-path-disconnected-implies-finitely-generated-homology.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is CGWH and does not have finitely generated total homology.
* [The empty space](../spaces/empty-space/index.md) is CGWH and is Noetherian.
* [The Noetherian space of a maximal almost disjoint family](../spaces/noetherian-mad/index.md) does not have finitely generated total homology and is Noetherian.
