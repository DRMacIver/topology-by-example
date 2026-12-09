---
name: Every rigid space is T₀
kind: implication
hypotheses: [rigid]
conclusion: t0
status: lean
lean: TopologyByExample.rigid_t0Space
---
## Statement

Every [rigid](../properties/rigid.md) space is [T₀](../properties/t0.md).

## Proof

Suppose $x$ and $y$ are topologically indistinguishable points of a rigid space $X$. Then every open set contains $x$ if and only if it contains $y$, so the transposition swapping $x$ and $y$ while fixing all other points preserves every open set and is therefore an autohomeomorphism of $X$. By rigidity this transposition equals the identity, so $x = y$. $\blacksquare$
