---
name: Scattered T1 rigid spaces are discrete
kind: implication
hypotheses:
- scattered
- t1
- rigid
conclusion: discrete
status: lean
lean: TopologyByExample.PolishSpaces.scattered_t1_rigid_discrete
---
## Statement

Every [scattered](../properties/scattered.md) [$T_1$](../properties/t1.md) [rigid](../properties/rigid.md) space is [discrete](../properties/discrete.md).

## Proof

If a scattered $T_1$ space has at least two points, it has an isolated point $x_0$, and the nonempty closed complement $X \setminus \{x_0\}$ has an isolated point $x_1$ in the subspace topology, which is also isolated in $X$ since $\{x_0\}$ is closed. Swapping $x_0$ and $x_1$ while fixing all other points gives a nontrivial autohomeomorphism, contradicting rigidity. Hence the space has at most one point and is discrete. $\blacksquare$
