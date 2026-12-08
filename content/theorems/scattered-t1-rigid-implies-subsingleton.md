---
name: Scattered T₁ rigid spaces have at most one point
kind: implication
hypotheses:
- scattered
- t1
- rigid
conclusion: subsingleton
status: lean
lean: TopologyByExample.PolishSpaces.scattered_t1_rigid_subsingleton
---
## Statement

Every [scattered](../properties/scattered.md) [$T_1$](../properties/t1.md) [rigid](../properties/rigid.md) space [has at most one point](../properties/subsingleton.md).

## Proof

If $|X| \ge 2$, scatteredness supplies an isolated point $a$ and then a point $b$ isolated in $X \setminus \{a\}$. Because $\{a\}$ is closed, $\{b\}$ is also open in $X$. Swapping $a$ and $b$ while fixing all other points yields a nontrivial autohomeomorphism, contradicting rigidity. $\blacksquare$
