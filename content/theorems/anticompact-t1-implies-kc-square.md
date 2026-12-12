---
name: Anticompact T₁ spaces have KC squares
kind: implication
hypotheses: [t1, anticompact]
conclusion: kc-square
status: lean
lean: TopologyByExample.kcSquare_of_t1Space_of_anticompactSpace
---
## Statement

Every [anticompact](../properties/anticompact.md) [T₁](../properties/t1.md) space
has a [KC square](../properties/kc-square.md).

## Proof

Both projections of a compact set $K \subseteq X \times X$ are compact, hence
finite. Their product contains $K$, so $K$ is finite and therefore closed in
the T₁ space $X \times X$. $\blacksquare$
