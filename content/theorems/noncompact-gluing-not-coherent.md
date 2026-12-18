---
name: Noncompact identification obstructs coherence
kind: general
concerns: {properties: [weak-hausdorff, compact, coherent]}
status: lean
lean: TopologyByExample.EvaluationGlue.not_coherent
---
## Statement

Suppose two copies of a compact space $Y$ are identified along a
noncompact subset $S\subseteq Y$. If the resulting quotient is
[weak Hausdorff](../properties/weak-hausdorff.md), it is
not [coherent](../properties/coherent.md).

## Proof

The two copies have compact images. These images are saturated
since the quotient is [$T_1$](weak-hausdorff-implies-t1.md).
Their intersection maps continuously onto $S$ by projection,
so cannot be compact. $\blacksquare$
