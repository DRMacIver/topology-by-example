---
name: '$T_D$ spaces are T₀'
kind: implication
hypotheses: [t-d]
conclusion: t0
status: lean
lean: TopologyByExample.t0Space_of_tdSpace
---
## Statement

Every [$T_D$](../properties/t-d.md) space is [T₀](../properties/t0.md).

## Proof

Let $X$ be a $T_D$ space and suppose $x, y \in X$ have identical closures, so $x \in \overline{\{y\}}$ and $y \in \overline{\{x\}}$. Write $\{x\} = U \cap F$ with $U$ open and $F$ closed. Since $x \in U$ and $x \in \overline{\{y\}}$, we have $y \in U$. Since $x \in F$ and $F$ is closed, $\overline{\{x\}} \subseteq F$, so $y \in F$. Thus $y \in U \cap F = \{x\}$, giving $y = x$. $\blacksquare$
