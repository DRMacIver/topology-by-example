---
name: A space that has all countable subsets closed and has no closed point is $LC^1$
kind: implication
hypotheses:
- countable-sets-closed
- ~has-closed-point
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T697
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T697 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [has no closed point](../properties/has-closed-point.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is strongly KC](countable-sets-closed-implies-strongly-kc.md), [is KC](strongly-kc-implies-kc-space.md), and [has unique sequential limits](kc-implies-unique-sequential-limits.md). It follows that $X$ [is T₁](unique-sequential-limits-implies-t1.md) and [is empty](t1-nonempty-implies-has-closed-point.md).

Since $X$ is empty, it is zero-dimensional. Since $X$ is empty, it is second countable.

It follows that $X$ [is linearly orderable](zero-dimensional-second-countable-t1-implies-linearly-orderable.md) and [is locally orderable](linearly-orderable-implies-locally-orderable.md). Since $X$ is empty, it is locally path connected.

It follows that $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md) and [is $LC$](locally-contractible-implies-lc.md). Thus $X$ [is $LC^1$](lc-implies-lc-one.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and has no closed point.
* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not $LC^1$.
* [Gao's space of binary functions](../spaces/gao-space/index.md) has no closed point and is not $LC^1$.
