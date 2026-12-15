---
name: A space that has all countable subsets closed and is sequential is a $W$-space
kind: implication
hypotheses:
- countable-sets-closed
- sequential
conclusion: w-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T409
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T409 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is sequential](../properties/sequential.md), then $X$ [is a $W$-space](../properties/w-space.md).

## Proof

$X$ [is strongly KC](countable-sets-closed-implies-strongly-kc.md), [is KC](strongly-kc-implies-kc-space.md), and [has unique sequential limits](kc-implies-unique-sequential-limits.md). It follows that $X$ [is T₁](unique-sequential-limits-implies-t1.md), [has countable tightness](sequential-implies-countable-tightness.md), and [is discrete](t1-countable-sets-closed-countable-tightness-implies-discrete.md).

It follows that $X$ [is linearly orderable](discrete-implies-linearly-orderable.md) and [is first countable](linearly-orderable-countable-tightness-implies-first-countable.md). Thus $X$ [is a $W$-space](first-countable-implies-w-space.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is sequential.
* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not a $W$-space.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is sequential and is not a $W$-space.
