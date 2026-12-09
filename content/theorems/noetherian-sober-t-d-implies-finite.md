---
name: "Noetherian sober $T_D$ spaces are finite"
kind: implication
hypotheses: [noetherian, sober, t-d]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_noetherian_of_sober_of_tdSpace
---
## Statement

Every [Noetherian](../properties/noetherian.md) [sober](../properties/sober.md) [$T_D$](../properties/t-d.md) space is [finite](../properties/finite.md).

## Proof

Suppose $X$ is infinite. By the descending chain condition on closed sets, there is a minimal infinite closed subset $F \subseteq X$. If $F = F_1 \cup F_2$ with closed $F_1, F_2 \subsetneq F$, both $F_1$ and $F_2$ are finite by minimality, contradicting that $F$ is infinite; hence $F$ is irreducible. By sobriety, $F = \overline{\{g\}}$ for some $g \in F$. Since $X$ is $T_D$, $\{g\} = U \cap V$ for some open $U$ and closed $V$, so $F \subseteq V$ and $F \setminus \{g\} = F \setminus U$ is a proper closed subset of $F$, hence finite by minimality. Thus $F = \{g\} \cup (F \setminus \{g\})$ is finite, a contradiction. $\blacksquare$
