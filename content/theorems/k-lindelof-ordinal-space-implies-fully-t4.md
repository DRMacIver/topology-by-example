---
name: A space that is k-Lindelöf and an ordinal space is fully T₄
kind: implication
hypotheses:
- k-lindelof
- ordinal-space
conclusion: fully-t4
status: lean
lean: TopologyByExample.ForbiddenTriples.T558
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T558 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is k-Lindelöf](../properties/k-lindelof.md) and [is an ordinal space](../properties/ordinal-space.md), then $X$ [is fully T₄](../properties/fully-t4.md).

## Proof

$X$ [is linearly orderable](ordinal-space-implies-linearly-orderable.md), [is completely normal](linearly-orderable-implies-completely-normal.md), and [is normal](completely-normal-implies-normal.md). It follows that $X$ [is Hausdorff](linearly-orderable-implies-t2.md), [is T₁](t2-implies-t1.md), and [is pseudonormal](normal-implies-pseudonormal.md).

It follows that $X$ [is regular](t1-pseudonormal-implies-regular.md), [is Lindelöf](k-lindelof-implies-lindelof.md), and [is paracompact](regular-lindelof-implies-paracompact.md). Thus $X$ [is fully T₄](normal-paracompact-implies-fully-t4.md). $\blacksquare$

## Examples

* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is not fully T₄ and is k-Lindelöf.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not fully T₄ and is an ordinal space.
* [The closed ordinal space $[0, \omega_1]$](../spaces/omega-one-plus-one/index.md) is k-Lindelöf and is an ordinal space.
