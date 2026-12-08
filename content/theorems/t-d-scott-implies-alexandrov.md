---
name: '$T_D$ spaces with the Scott topology are Alexandrov'
kind: implication
hypotheses: [t-d, scott]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_tdSpace_of_scott
---
## Statement

Every [$T_D$](../properties/t-d.md) space that [has the Scott topology](../properties/scott.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

Let $X$ be $T_D$ with the Scott topology, and let $\mathcal{S}$ be a family of open sets. Its intersection $W = \bigcap \mathcal{S}$ is saturated. To see that $W$ is Scott-open, let $D$ be a nonempty directed set with least upper bound $s \in W$. Write $\{s\} = U \cap F$ with $U$ open and $F$ closed. Because $U$ is Scott-open and $s \in U$, there exists $d \in D \cap U$. Since $d \le_\tau s$, we have $d \in \overline{\{s\}} \subseteq F$, so $d \in U \cap F = \{s\}$ and $s = d \in D \cap W$. Hence $W$ is Scott-open and therefore open. $\blacksquare$
