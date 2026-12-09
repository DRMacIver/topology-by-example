---
name: T₀ bihomogeneous spaces are T₁
kind: implication
hypotheses:
- t0
- bihomogeneous
conclusion: t1
status: lean
lean: TopologyByExample.t0_bihomogeneous_t1
---
## Statement

Every [$T_0$](../properties/t0.md) [bihomogeneous](../properties/bihomogeneous.md) space is [$T_1$](../properties/t1.md).

## Proof

Suppose $y \in \overline{\{x\}}$. By bihomogeneity there is an autohomeomorphism $h$ of $X$ with $h(x) = y$ and $h(y) = x$. Continuity of $h$ sends $y \in \overline{\{x\}}$ to $x \in \overline{\{y\}}$. Since $X$ is $T_0$, mutual specialization implies $x = y$, so every singleton is closed. $\blacksquare$
