---
name: Nowhere dense and meagre sets
aliases: [nowhere dense, meagre set, meager set, first category, comeagre, residual, Baire property, Choquet game]
topics: [metric-and-polish, basics]
summary: Subsets whose closures have empty interior (nowhere dense), countable unions of nowhere dense sets (meagre), and the Choquet game characterising completeness.
---
## Definition

Let $X$ be a topological space and $A \subseteq X$.

- $A$ is **nowhere dense** in $X$ if $\operatorname{int}(\overline{A}) = \emptyset$; equivalently, every nonempty open set $U \subseteq X$ contains a nonempty open set $V \subseteq U$ disjoint from $A$.
- $A$ is **meagre** (or of the **first category**) in $X$ if $A$ is a countable union of nowhere dense subsets of $X$.
- $A$ is **comeagre** (or **residual**) in $X$ if $X \setminus A$ is meagre; equivalently, $A$ contains a countable intersection of dense open sets.
- $A$ has the **Baire property** (or *property of Baire*) if there is an open set $U \subseteq X$ such that the symmetric difference $A \triangle U$ is meagre.

A space $X$ is of the [second category](../properties/second-category.md) if $X$ is not meagre in itself, and a [Baire space](../properties/baire.md) if every nonempty open subset of $X$ is non-meagre (equivalently, every countable intersection of dense open sets is dense).

## The Choquet game

The **Choquet game** on a nonempty space $X$ is a two-player infinite game: in round $0$, Player I picks a nonempty open set $U_0$ and a point $x_0 \in U_0$, and Player II responds with an open set $V_0$ with $x_0 \in V_0 \subseteq U_0$. In round $n + 1$, Player I picks an open set $U_{n+1} \subseteq V_n$ and a point $x_{n+1} \in U_{n+1}$, and Player II picks an open set $V_{n+1}$ with $x_{n+1} \in V_{n+1} \subseteq U_{n+1}$. Player II wins if $\bigcap_{n \in \mathbb{N}} V_n \ne \emptyset$.

Spaces in which Player II has a winning strategy are [strongly Choquet](../properties/strongly-choquet.md); every strongly Choquet space is Baire, and a second-countable $T_1$ space is [Polish](../properties/polish.md) if and only if it is strongly Choquet (Choquet's theorem).
