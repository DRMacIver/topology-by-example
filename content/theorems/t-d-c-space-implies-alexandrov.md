---
name: '$T_D$ $C$-spaces are Alexandrov'
kind: implication
hypotheses: [t-d, c-space]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_tdSpace_of_cSpace
---
## Statement

Every [$T_D$](../properties/t-d.md) [$C$-space](../properties/c-space.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

Let $X$ be a $T_D$ $C$-space and let $x \in X$. Write $\{x\} = U \cap F$ with $U$ open and $F$ closed. By the $C$-space property, there exists $y \in U$ with $x \in \operatorname{int}(\uparrow y)$. Then $y \le_\tau x$, so $y \in \overline{\{x\}} \subseteq F$, giving $y \in U \cap F = \{x\}$ and $y = x$. Thus $x \in \operatorname{int}(\uparrow x)$. Because $\operatorname{int}(\uparrow x)$ is open and therefore upward-closed, $\uparrow x = \operatorname{int}(\uparrow x)$ is open. Since every point has a smallest open neighbourhood $\uparrow x$, arbitrary intersections of open sets are open. $\blacksquare$
