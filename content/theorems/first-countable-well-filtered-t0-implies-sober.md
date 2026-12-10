---
name: First-countable well-filtered $T_0$ spaces are sober
kind: implication
hypotheses:
  - t0
  - first-countable
  - well-filtered
conclusion: sober
status: lean
lean: TopologyByExample.OpenProblemTheorems.soberSpace_of_firstCountable_of_wellFiltered
---
## Statement

Every [$T_0$](../properties/t0.md) [first-countable](../properties/first-countable.md) [well-filtered](../properties/well-filtered.md) space is [sober](../properties/sober.md).

## Proof

Let $F \subseteq X$ be a nonempty irreducible closed subset. For each $x \in F$, choose a decreasing countable open neighbourhood base $(U_n(x))_{n \in \mathbb{N}}$ at $x$. Because $F$ is irreducible, every finite intersection of open sets meeting $F$ meets $F$, and using well-filteredness together with the countable neighbourhood bases one builds a filtered family of compact saturated sets meeting $F$ whose intersection lies in every open neighbourhood of points of $F$. Well-filteredness produces a point $x \in F$ belonging to every open set that meets $F$, so $F \subseteq \overline{\{x\}} \subseteq F$. Since $X$ is $T_0$, this generic point is unique. $\blacksquare$
