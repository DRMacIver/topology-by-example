---
name: A space that is CGWH and Noetherian is a door space
kind: implication
hypotheses:
- cgwh
- noetherian
conclusion: door
status: lean
lean: TopologyByExample.ForbiddenTriples.T289
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T289 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is CGWH](../properties/cgwh.md) and [is Noetherian](../properties/noetherian.md), then $X$ [is a door space](../properties/door.md).

## Proof

$X$ [is weak Hausdorff](cgwh-implies-weak-hausdorff.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is finite](noetherian-unique-sequential-limits-implies-finite.md), [is Alexandrov](finite-implies-alexandrov.md), and [is T₁](weak-hausdorff-implies-t1.md).

It follows that $X$ [is discrete](alexandrov-t1-implies-discrete.md). Thus $X$ [is a door space](discrete-implies-door.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is CGWH and is not a door space.
* [The empty space](../spaces/empty-space/index.md) is CGWH and is Noetherian.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not a door space and is Noetherian.
