---
name: A space that is completely linearly orderable and has all countable subsets closed is $LC^1$
kind: implication
hypotheses:
- complete-linearly-orderable
- countable-sets-closed
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T485
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T485 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is completely linearly orderable](../properties/complete-linearly-orderable.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is linearly orderable](complete-linearly-orderable-implies-linearly-orderable.md), [is locally orderable](linearly-orderable-implies-locally-orderable.md), and [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md). It follows that $X$ [is compact](complete-linearly-orderable-implies-compact.md), [is countably compact](compact-implies-countably-compact.md), and [is sequentially compact](linearly-orderable-countably-compact-implies-sequentially-compact.md).

It follows that $X$ [is finite](sequentially-discrete-sequentially-compact-implies-finite.md), [is Alexandrov](finite-implies-alexandrov.md), and [is locally path connected](alexandrov-implies-locally-path-connected.md). It follows that $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md) and [is $LC$](locally-contractible-implies-lc.md).

Thus $X$ [is $LC^1$](lc-implies-lc-one.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is completely linearly orderable and has all countable subsets closed.
* [The Cantor set](../spaces/cantor-set/index.md) is completely linearly orderable and is not $LC^1$.
* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not $LC^1$.
