---
name: Second-countable Urysohn spaces have a $G_\delta$-diagonal
kind: general
status: lean
lean: TopologyByExample.AlmostDisjointnessPrinciples.isGδ_diagonal_of_secondCountable_urysohn
concerns:
  properties: [second-countable, urysohn]
references:
- {source: rodrigues-2026-almost-disjointness-q-spaces, locator: "Lemma 4.3"}
---
## Statement

Every [second-countable](../properties/second-countable.md) [Urysohn](../properties/urysohn.md) space $X$ has a $G_\delta$-diagonal: the diagonal $\Delta_X = \{(x, x) : x \in X\}$ is a countable intersection of open subsets of $X \times X$.

## Proof

Fix a countable base $\mathcal{B}$ for $X$, and let $\mathcal{P} = \{(U, V) \in \mathcal{B} \times \mathcal{B} : \overline{U} \cap \overline{V} = \emptyset\}$. Then $\mathcal{P}$ is countable, and for each $(U, V) \in \mathcal{P}$ the set
$$W_{U, V} = \bigl((X \setminus \overline{U}) \times (X \setminus \overline{U})\bigr) \cup \bigl((X \setminus \overline{V}) \times (X \setminus \overline{V})\bigr)$$
is open in $X \times X$.

For any $x \in X$ and $(U, V) \in \mathcal{P}$, disjointness of $\overline{U}$ and $\overline{V}$ implies that $x$ misses at least one of $\overline{U}$ and $\overline{V}$, so $(x, x) \in W_{U, V}$. Conversely, if $x \neq y$ in $X$, the Urysohn axiom yields open neighbourhoods $G$ of $x$ and $H$ of $y$ with $\overline{G} \cap \overline{H} = \emptyset$. Choosing basic open sets $U, V \in \mathcal{B}$ with $x \in U \subseteq G$ and $y \in V \subseteq H$ gives $(U, V) \in \mathcal{P}$ with $x \in \overline{U}$ and $y \in \overline{V}$, so $(x, y) \notin W_{U, V}$. Hence $\Delta_X = \bigcap_{(U, V) \in \mathcal{P}} W_{U, V}$ is a $G_\delta$ subset of $X \times X$. $\blacksquare$
