---
name: A space that is CGWH and Noetherian has a countable homeomorphism group
kind: implication
hypotheses:
- cgwh
- noetherian
conclusion: countable-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T091
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T091 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is CGWH](../properties/cgwh.md) and [is Noetherian](../properties/noetherian.md), then $X$ [has a countable homeomorphism group](../properties/countable-homeomorphism-group.md).

## Proof

$X$ [is weak Hausdorff](cgwh-implies-weak-hausdorff.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is finite](noetherian-unique-sequential-limits-implies-finite.md) and [has countably many continuous self-maps](finite-implies-countable-endomorphisms.md).

Thus $X$ [has a countable homeomorphism group](countable-endomorphisms-implies-countable-homeomorphism-group.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is CGWH and does not have a countable homeomorphism group.
* [The empty space](../spaces/empty-space/index.md) is CGWH and is Noetherian.
* [The cofinite topology on $\mathbb{R}$](../spaces/cofinite-reals/index.md) does not have a countable homeomorphism group and is Noetherian.
