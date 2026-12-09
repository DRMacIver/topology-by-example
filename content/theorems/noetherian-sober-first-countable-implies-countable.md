---
name: "Noetherian sober first-countable spaces are countable"
kind: implication
hypotheses: [noetherian, sober, first-countable]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_noetherian_of_sober_of_firstCountable
---
## Statement

Every [Noetherian](../properties/noetherian.md) [sober](../properties/sober.md) [first countable](../properties/first-countable.md) space is [countable](../properties/countable.md).

## Proof

Suppose $X$ is uncountable. By the descending chain condition on closed sets, there is a minimal uncountable closed subset $F \subseteq X$. By minimality $F$ is irreducible, so sobriety gives $F = \overline{\{g\}}$ for some $g \in F$. Let $\{U_n : n \in \mathbb{N}\}$ be a countable open neighbourhood base at $g$. For each $n$, $F \setminus U_n$ is a proper closed subset of $F$ and is therefore countable. Any point $y \in F \cap \bigcap_n U_n$ satisfies $y \le g$ (since $y \in \overline{\{g\}}$) and $g \le y$ (since every open neighbourhood of $g$ contains some $U_n$), so $y = g$ by the T₀ property. Hence $F = \{g\} \cup \bigcup_n (F \setminus U_n)$ is countable, a contradiction. $\blacksquare$
