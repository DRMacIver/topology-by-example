---
name: Sigma-compact extremally disconnected spaces with countable pi-character have the countable chain condition
kind: implication
hypotheses:
  - sigma-compact
  - extremally-disconnected
  - countable-pi-character
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.ccc_of_sigmaCompact_of_extremallyDisconnected_of_countablePiCharacter
lean_proof: "fun U hU hD => @TopologyByExample.ccc_of_sigmaCompact_of_extremallyDisconnected_of_countablePiCharacter _ _ h3 h2 h1 U (fun s hs => (hU s hs).1) (fun s hs => (hU s hs).2) hD"
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md), [extremally disconnected](../properties/extremally-disconnected.md) space with [countable $\pi$-character](../properties/countable-pi-character.md) satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $X$ be such a space, and suppose for a contradiction that $\mathcal{U}$ is an uncountable pairwise disjoint family of nonempty open subsets of $X$. Write $X = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact. Since every member of $\mathcal{U}$ is nonempty, it meets some $K_n$, so for some $n_0 \in \mathbb{N}$ the subfamily $\mathcal{A} = \{U \in \mathcal{U} : U \cap K_{n_0} \ne \emptyset\}$ is uncountable.

Set $S = \overline{\bigcup \mathcal{A}}$. Because $X$ is extremally disconnected and $\bigcup \mathcal{A}$ is open, $S$ is clopen. For each countable subset $\mathcal{C} \subseteq \mathcal{A}$, the set $\overline{\bigcup \mathcal{C}}$ is likewise clopen, so
$$F_{\mathcal{C}} = S \setminus \overline{\bigcup \mathcal{C}}$$
is clopen. For any finite collection $\mathcal{C}_1, \dots, \mathcal{C}_m$ of countable subsets of $\mathcal{A}$, their union $\mathcal{D} = \bigcup_{j=1}^m \mathcal{C}_j$ is still countable, so there exists $U_0 \in \mathcal{A} \setminus \mathcal{D}$. Any point $y \in U_0 \cap K_{n_0}$ belongs to $S$ and misses $\overline{\bigcup \mathcal{C}_j}$ for every $j$ (because $U_0$ is an open neighbourhood of $y$ disjoint from $\bigcup \mathcal{C}_j$). Thus the closed subsets $K_{n_0} \cap F_{\mathcal{C}}$ of $K_{n_0}$ have the finite intersection property.

By compactness of $K_{n_0}$, there exists a point $x \in \bigcap_{\mathcal{C}} F_{\mathcal{C}}$. Let $\mathcal{B}$ be a countable local $\pi$-base at $x$ consisting of nonempty open sets, and let $\mathcal{B}' = \{W \in \mathcal{B} : W \subseteq S\}$. Each $W \in \mathcal{B}'$ is nonempty and contained in $\overline{\bigcup \mathcal{A}}$, so it meets some member $U_W \in \mathcal{A}$. The collection $\mathcal{C}_0 = \{U_W : W \in \mathcal{B}'\}$ is a countable subset of $\mathcal{A}$, so $F_{\mathcal{C}_0}$ is an open neighbourhood of $x$. By definition of a local $\pi$-base, some $W \in \mathcal{B}$ satisfies $W \subseteq F_{\mathcal{C}_0} \subseteq S$. Then $W \in \mathcal{B}'$, so $W$ meets $U_W \in \mathcal{C}_0$, contradicting $W \subseteq S \setminus \overline{\bigcup \mathcal{C}_0}$. $\blacksquare$
