---
name: Countable T₁ Noetherian Baire spaces are finite
kind: implication
hypotheses: [countable, t1, noetherian, baire]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_countable_of_t1_of_noetherian_of_baire
---
## Statement

Every [countable](../properties/countable.md) [T₁](../properties/t1.md) [Noetherian](../properties/noetherian.md) [Baire](../properties/baire.md) space is [finite](../properties/finite.md).

## Proof

Let $X$ be countable, T₁, Noetherian, and Baire, and let $I$ be the set of isolated points of $X$. Every nonempty open subspace $U \subseteq X$ is countable, T₁, and Baire, so $U$ cannot have empty intersection with $I$ (otherwise the complements $U \setminus \{x\}$ for $x \in U$ would be countably many dense open subsets of $U$ with empty intersection). Thus $I$ is dense in $X$. Because $X$ is Noetherian, the discrete subspace $I$ is compact and therefore finite. Because $X$ is T₁, the finite set $I$ is closed, so $X = \overline{I} = I$ is finite. $\blacksquare$
