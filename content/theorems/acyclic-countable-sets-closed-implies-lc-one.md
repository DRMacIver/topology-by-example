---
name: A space that is acyclic and has all countable subsets closed is $LC^1$
kind: implication
hypotheses:
- acyclic
- countable-sets-closed
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T159
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T159 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is acyclic](../properties/acyclic.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [has finitely generated total homology](acyclic-implies-finitely-generated-homology.md). It follows that $X$ [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md), [is T₁](totally-path-disconnected-implies-t1.md), and [is linearly orderable](finite-t1-implies-linearly-orderable.md).

It follows that $X$ [is locally orderable](linearly-orderable-implies-locally-orderable.md), [is Alexandrov](finite-implies-alexandrov.md), and [is locally path connected](alexandrov-implies-locally-path-connected.md). It follows that $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md) and [is $LC$](locally-contractible-implies-lc.md).

Thus $X$ [is $LC^1$](lc-implies-lc-one.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is acyclic and has all countable subsets closed.
* [The comb space](../spaces/comb-space/index.md) is acyclic and is not $LC^1$.
* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not $LC^1$.
