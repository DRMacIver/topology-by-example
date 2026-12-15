---
name: A space that is completely linearly orderable and ultraparacompact has a basis of compact open sets
kind: implication
hypotheses:
- complete-linearly-orderable
- ultraparacompact
conclusion: compact-open-basis
status: lean
lean: TopologyByExample.ForbiddenTriples.T634
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T634 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is completely linearly orderable](../properties/complete-linearly-orderable.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [has a basis of compact open sets](../properties/compact-open-basis.md).

## Proof

$X$ [is linearly orderable](complete-linearly-orderable-implies-linearly-orderable.md), [is Hausdorff](linearly-orderable-implies-t2.md), and [is compact](complete-linearly-orderable-implies-compact.md). It follows that $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is completely regular](regular-weakly-locally-compact-implies-completely-regular.md).

It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). It follows that $X$ [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md).

Thus $X$ [has a basis of compact open sets](zero-dimensional-locally-compact-implies-compact-open-basis.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) does not have a basis of compact open sets and is completely linearly orderable.
* [The space of rational numbers](../spaces/rationals/index.md) does not have a basis of compact open sets and is ultraparacompact.
* [The Cantor set](../spaces/cantor-set/index.md) is completely linearly orderable and is ultraparacompact.
