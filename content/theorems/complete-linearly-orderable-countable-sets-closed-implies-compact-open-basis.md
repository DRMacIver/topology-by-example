---
name: A space that is completely linearly orderable and has all countable subsets closed has a basis of compact open sets
kind: implication
hypotheses:
- complete-linearly-orderable
- countable-sets-closed
conclusion: compact-open-basis
status: lean
lean: TopologyByExample.ForbiddenTriples.T873
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T873 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is completely linearly orderable](../properties/complete-linearly-orderable.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [has a basis of compact open sets](../properties/compact-open-basis.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is linearly orderable](complete-linearly-orderable-implies-linearly-orderable.md), and [is a P-space](sequentially-discrete-linearly-orderable-implies-p-space.md). It follows that $X$ [is Hausdorff](linearly-orderable-implies-t2.md), [is compact](complete-linearly-orderable-implies-compact.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md).

It follows that $X$ [is regular](t2-weakly-locally-compact-implies-regular.md), [is zero-dimensional](p-space-regular-zero-dimensional.md), and [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md). Thus $X$ [has a basis of compact open sets](zero-dimensional-locally-compact-implies-compact-open-basis.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) does not have a basis of compact open sets and is completely linearly orderable.
* [The club fan](../spaces/club-fan/index.md) does not have a basis of compact open sets and has all countable subsets closed.
* [The one-point space](../spaces/one-point-space/index.md) is completely linearly orderable and has all countable subsets closed.
