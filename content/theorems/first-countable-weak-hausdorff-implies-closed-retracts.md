---
name: A space that is first countable and weak Hausdorff has closed retracts
kind: implication
hypotheses:
- first-countable
- weak-hausdorff
conclusion: closed-retracts
status: lean
lean: TopologyByExample.ForbiddenTriples.T419
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T419 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is first countable](../properties/first-countable.md) and [is weak Hausdorff](../properties/weak-hausdorff.md), then $X$ [has closed retracts](../properties/closed-retracts.md).

## Proof

$X$ [is Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md), [is sequential](frechet-urysohn-implies-sequential.md), and [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md). It follows that $X$ [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).

Thus $X$ [has closed retracts](sequential-unique-sequential-limits-implies-closed-retracts.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a nonclosed retract and is first countable.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) has a nonclosed retract and is weak Hausdorff.
* [The circle](../spaces/circle/index.md) is first countable and is weak Hausdorff.
