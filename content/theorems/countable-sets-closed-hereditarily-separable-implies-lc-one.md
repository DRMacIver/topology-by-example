---
name: A space that has all countable subsets closed and is hereditarily separable is $LC^1$
kind: implication
hypotheses:
- countable-sets-closed
- hereditarily-separable
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T149
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T149 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is hereditarily separable](../properties/hereditarily-separable.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is strongly KC](countable-sets-closed-implies-strongly-kc.md), [is KC](strongly-kc-implies-kc-space.md), and [has unique sequential limits](kc-implies-unique-sequential-limits.md). It follows that $X$ [is T₁](unique-sequential-limits-implies-t1.md), [has countable tightness](hereditarily-separable-implies-countable-tightness.md), and [is discrete](t1-countable-sets-closed-countable-tightness-implies-discrete.md).

It follows that $X$ [is linearly orderable](discrete-implies-linearly-orderable.md), [is locally orderable](linearly-orderable-implies-locally-orderable.md), and [is completely metrizable](discrete-implies-completely-metrizable.md). It follows that $X$ [is locally connected](discrete-implies-locally-connected.md), [is locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md), and [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md).

It follows that $X$ [is $LC$](locally-contractible-implies-lc.md). Thus $X$ [is $LC^1$](lc-implies-lc-one.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is hereditarily separable.
* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not $LC^1$.
* [The space of rational numbers](../spaces/rationals/index.md) is hereditarily separable and is not $LC^1$.
