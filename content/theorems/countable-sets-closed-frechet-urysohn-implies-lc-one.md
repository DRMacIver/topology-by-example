---
name: A space that has all countable subsets closed and is Fréchet–Urysohn is $LC^1$
kind: implication
hypotheses:
- countable-sets-closed
- frechet-urysohn
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T059
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T059 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is Fréchet–Urysohn](../properties/frechet-urysohn.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is strongly KC](countable-sets-closed-implies-strongly-kc.md), [is KC](strongly-kc-implies-kc-space.md), and [has unique sequential limits](kc-implies-unique-sequential-limits.md). It follows that $X$ [is T₁](unique-sequential-limits-implies-t1.md), [is sequential](frechet-urysohn-implies-sequential.md), and [has countable tightness](sequential-implies-countable-tightness.md).

It follows that $X$ [is discrete](t1-countable-sets-closed-countable-tightness-implies-discrete.md), [is linearly orderable](discrete-implies-linearly-orderable.md), and [is locally orderable](linearly-orderable-implies-locally-orderable.md). It follows that $X$ [is completely metrizable](discrete-implies-completely-metrizable.md), [is locally connected](discrete-implies-locally-connected.md), and [is locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).

It follows that $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md) and [is $LC$](locally-contractible-implies-lc.md). Thus $X$ [is $LC^1$](lc-implies-lc-one.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is Fréchet–Urysohn.
* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not $LC^1$.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is Fréchet–Urysohn and is not $LC^1$.
