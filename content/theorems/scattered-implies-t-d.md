---
name: Every scattered space is T_D
kind: implication
hypotheses: [scattered]
conclusion: t-d
status: lean
lean: TopologyByExample.SampleTrivialResolutions.tdSpace_of_scattered
---
## Statement

Every [scattered](../properties/scattered.md) space is [$T_D$](../properties/t-d.md).

## Proof

Let $x \in X$ and $F = \overline{\{x\}}$. Because $X$ is scattered, $F$ has an isolated point $y \in F$, witnessed by an open set $V$ with $V \cap F = \{y\}$. Since $y \in \overline{\{x\}}$ and $V$ is an open neighbourhood of $y$, we must have $x \in V$, hence $x \in V \cap F = \{y\}$ and $x = y$. Thus $\{x\} = V \cap \overline{\{x\}}$ is locally closed. $\blacksquare$
