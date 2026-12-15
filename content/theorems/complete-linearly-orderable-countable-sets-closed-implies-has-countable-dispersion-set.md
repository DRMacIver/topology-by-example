---
name: A space that is completely linearly orderable and has all countable subsets closed has a countable dispersion set
kind: implication
hypotheses:
- complete-linearly-orderable
- countable-sets-closed
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.ForbiddenTriples.T771
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T771 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is completely linearly orderable](../properties/complete-linearly-orderable.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is linearly orderable](complete-linearly-orderable-implies-linearly-orderable.md), and [is compact](complete-linearly-orderable-implies-compact.md). It follows that $X$ [is countably compact](compact-implies-countably-compact.md), [is sequentially compact](linearly-orderable-countably-compact-implies-sequentially-compact.md), and [is finite](sequentially-discrete-sequentially-compact-implies-finite.md).

It follows that $X$ [is countable](finite-implies-countable.md). Thus $X$ [has a countable dispersion set](countable-implies-countable-dispersion-set.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is completely linearly orderable and has all countable subsets closed.
* [The closed long ray](../spaces/closed-long-ray/index.md) is completely linearly orderable and has no countable dispersion set.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) has all countable subsets closed and has no countable dispersion set.
