---
name: T₁ anticompact spaces are KC spaces
kind: implication
hypotheses: [anticompact, t1]
conclusion: kc-space
axioms: []
status: lean
lean: TopologyByExample.kcSpace_of_anticompactSpace_of_t1Space
---
## Statement

Every $T_1$ [anticompact](../properties/anticompact.md) space is a
[KC space](../properties/kc-space.md).

## Proof

Let $K$ be a compact subset of a $T_1$ anticompact space $X$. Because $X$ is
anticompact, $K$ is finite; because $X$ is $T_1$, every finite subset of $X$ is
closed. Thus every compact subset of $X$ is closed. $\blacksquare$
