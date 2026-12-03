---
name: Biconnected spaces that are not T₀ are completely normal
kind: implication
hypotheses: [biconnected, ~t0]
conclusion: completely-normal
status: lean
lean: TopologyByExample.completelyNormalSpace_of_biconnected_not_t0
---
## Statement

Every [biconnected](../properties/biconnected.md) space that is not [T₀](../properties/t0.md) is [completely normal](../properties/completely-normal.md).

## Proof

Let $X$ be a biconnected space that is not T₀. Then $X$ has [at most three points](biconnected-not-t0-three-point-bound.md), and because $X$ is not T₀, at least two distinct points belong to the same open sets (are topologically indistinguishable). Hence there are at most two equivalence classes of topologically indistinguishable points in $X$.

Let $S, T \subseteq X$ be separated sets, meaning $\overline{S} \cap T = S \cap \overline{T} = \emptyset$. If $S = \emptyset$ or $T = \emptyset$, then $\emptyset$ and $X$ give disjoint open neighbourhoods of $S$ and $T$. Otherwise choose $x \in S$ and $y \in T$. The points $x$ and $y$ cannot be topologically indistinguishable: otherwise every open neighbourhood of $y$ would contain $x \in S$, giving $y \in \overline{S} \cap T$, a contradiction. Therefore every point $z \in X$ is topologically indistinguishable from either $x$ or $y$; in the first case every open neighbourhood of $z$ contains $x \in S$, so $z \in \overline{S}$, and in the second case $z \in \overline{T}$.

Thus $\overline{S} \cup \overline{T} = X$. It follows that $X \setminus \overline{T}$ and $X \setminus \overline{S}$ are disjoint open sets, and the separation hypotheses give $S \subseteq X \setminus \overline{T}$ and $T \subseteq X \setminus \overline{S}$. $\blacksquare$
