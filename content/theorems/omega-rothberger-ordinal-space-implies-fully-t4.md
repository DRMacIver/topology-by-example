---
name: A space that is ω-Rothberger and an ordinal space is fully T₄
kind: implication
hypotheses:
- omega-rothberger
- ordinal-space
conclusion: fully-t4
status: lean
lean: TopologyByExample.ForbiddenTriples.T399
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T399 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is ω-Rothberger](../properties/omega-rothberger.md) and [is an ordinal space](../properties/ordinal-space.md), then $X$ [is fully T₄](../properties/fully-t4.md).

## Proof

$X$ [is linearly orderable](ordinal-space-implies-linearly-orderable.md), [is completely normal](linearly-orderable-implies-completely-normal.md), and [is normal](completely-normal-implies-normal.md). It follows that $X$ [is Hausdorff](linearly-orderable-implies-t2.md), [is T₁](t2-implies-t1.md), and [is pseudonormal](normal-implies-pseudonormal.md).

It follows that $X$ [is regular](t1-pseudonormal-implies-regular.md), [is ω-Menger](omega-rothberger-implies-omega-menger.md), and [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). It follows that $X$ [is Lindelöf](omega-lindelof-implies-lindelof.md) and [is paracompact](regular-lindelof-implies-paracompact.md).

Thus $X$ [is fully T₄](normal-paracompact-implies-fully-t4.md). $\blacksquare$

## Examples

* [The gap grid](../spaces/gap-grid/index.md) is not fully T₄ and is ω-Rothberger.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not fully T₄ and is an ordinal space.
* [The ordinal space $[0, \omega \cdot 2]$](../spaces/second-limit-ordinal/index.md) is ω-Rothberger and is an ordinal space.
