---
name: A space that has all countable subsets closed and is proximal is well-based
kind: implication
hypotheses:
- countable-sets-closed
- proximal
conclusion: well-based
status: lean
lean: TopologyByExample.ForbiddenTriples.T831
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T831 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is proximal](../properties/proximal.md), then $X$ [is well-based](../properties/well-based.md).

## Proof

$X$ [is strongly KC](countable-sets-closed-implies-strongly-kc.md), [is KC](strongly-kc-implies-kc-space.md), and [has unique sequential limits](kc-implies-unique-sequential-limits.md). It follows that $X$ [is T₁](unique-sequential-limits-implies-t1.md), [is a $W$-space](proximal-implies-w-space.md), and [is Fréchet–Urysohn](w-space-implies-frechet-urysohn.md).

It follows that $X$ [is sequential](frechet-urysohn-implies-sequential.md), [has countable tightness](sequential-implies-countable-tightness.md), and [is discrete](t1-countable-sets-closed-countable-tightness-implies-discrete.md). It follows that $X$ [is linearly orderable](discrete-implies-linearly-orderable.md) and [is first countable](linearly-orderable-countable-tightness-implies-first-countable.md).

Thus $X$ [is well-based](first-countable-implies-well-based.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is proximal.
* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not well-based.
* [The Fort space of cardinality $2^{\mathfrak{c}}$](../spaces/fort-two-to-c/index.md) is proximal and is not well-based.
