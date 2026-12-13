---
name: 'Scattered spaces are $T_D$'
kind: implication
hypotheses: [scattered]
conclusion: t-d
status: lean
lean: TopologyByExample.ScatteredGaps.td
---
## Statement

Every [scattered](../properties/scattered.md) space is [$T_D$](../properties/t-d.md).

## Proof

For any point $x$, the nonempty set $\overline{\{x\}}$ has an isolated point $y$. An open set isolating $y$ in this closure must contain $x$, so $y=x$. Thus $\{x\}=U\cap\overline{\{x\}}$ for an open set $U$, so $\{x\}$ is locally closed. $\blacksquare$
