---
name: A space that is CGWH and Noetherian is well-based
kind: implication
hypotheses:
- cgwh
- noetherian
conclusion: well-based
status: lean
lean: TopologyByExample.ForbiddenTriples.T227
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T227 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is CGWH](../properties/cgwh.md) and [is Noetherian](../properties/noetherian.md), then $X$ [is well-based](../properties/well-based.md).

## Proof

$X$ [is weak Hausdorff](cgwh-implies-weak-hausdorff.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is finite](noetherian-unique-sequential-limits-implies-finite.md), [is Alexandrov](finite-implies-alexandrov.md), and [is first countable](alexandrov-implies-first-countable.md).

Thus $X$ [is well-based](first-countable-implies-well-based.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is CGWH and is Noetherian.
* [The cross fan](../spaces/cross-fan/index.md) is CGWH and is not well-based.
* [The uncountable cofinite-plus-generic spectrum](../spaces/spec-reals/index.md) is Noetherian and is not well-based.
