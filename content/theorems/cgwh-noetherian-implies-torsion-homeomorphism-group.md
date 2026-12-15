---
name: A space that is CGWH and Noetherian has a torsion homeomorphism group
kind: implication
hypotheses:
- cgwh
- noetherian
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T076
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T076 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is CGWH](../properties/cgwh.md) and [is Noetherian](../properties/noetherian.md), then $X$ [has a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).

## Proof

$X$ [is weak Hausdorff](cgwh-implies-weak-hausdorff.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is finite](noetherian-unique-sequential-limits-implies-finite.md) and [has a finite homeomorphism group](finite-implies-finite-homeomorphism-group.md).

Thus $X$ [has a torsion homeomorphism group](finite-homeo-implies-torsion-homeo.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is CGWH and is Noetherian.
* [The circle](../spaces/circle/index.md) is CGWH and does not have a torsion homeomorphism group.
* [The cofinite topology on $\mathbb{N}$](../spaces/cofinite-naturals/index.md) is Noetherian and does not have a torsion homeomorphism group.
