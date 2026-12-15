---
name: A space that has all countable subsets closed and is Fréchet–Urysohn is scattered
kind: implication
hypotheses:
- countable-sets-closed
- frechet-urysohn
conclusion: scattered
status: lean
lean: TopologyByExample.ForbiddenTriples.T249
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T249 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is Fréchet–Urysohn](../properties/frechet-urysohn.md), then $X$ [is scattered](../properties/scattered.md).

## Proof

$X$ [is strongly KC](countable-sets-closed-implies-strongly-kc.md), [is KC](strongly-kc-implies-kc-space.md), and [has unique sequential limits](kc-implies-unique-sequential-limits.md). It follows that $X$ [is T₁](unique-sequential-limits-implies-t1.md), [is sequential](frechet-urysohn-implies-sequential.md), and [has countable tightness](sequential-implies-countable-tightness.md).

It follows that $X$ [is discrete](t1-countable-sets-closed-countable-tightness-implies-discrete.md). Thus $X$ [is scattered](discrete-implies-scattered.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is Fréchet–Urysohn.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) has all countable subsets closed and is not scattered.
* [The circle](../spaces/circle/index.md) is Fréchet–Urysohn and is not scattered.
