---
name: Directed-complete partial order
aliases: [dcpo, directed complete partial order, directed set, algebraic dcpo, continuous dcpo, domain]
topics: [order-and-domain]
summary: A partially ordered set in which every nonempty directed subset has a least upper bound.
---
## Definition

Let $(P, \le)$ be a partially ordered set. A subset $D \subseteq P$ is **directed** if it is nonempty and every two elements $a, b \in D$ have an upper bound $c \in D$ with $a \le c$ and $b \le c$.

A **directed-complete partial order** (abbreviated **dcpo**) is a partially ordered set in which every directed subset $D \subseteq P$ has a least upper bound (supremum) $\sup D$ in $P$.

## Continuous and algebraic dcpos

Using the [way-below relation](way-below-relation.md) $\ll$ on a dcpo $P$:

- $P$ is a **continuous dcpo** (or **continuous domain**) if for every $x \in P$, the set $\mathord{\Downarrow} x = \{y \in P : y \ll x\}$ is directed and has supremum $x$.
- An element $k \in P$ is *compact* (or *finite*) if $k \ll k$. The dcpo $P$ is an **algebraic dcpo** (or **algebraic domain**) if for every $x \in P$, the set $\{k \in P : k \ll k \text{ and } k \le x\}$ is directed and has supremum $x$.

Every algebraic dcpo is continuous. Equipped with its [Scott topology](scott-topology.md), every dcpo is a [$d$-space](../properties/d-space.md), every continuous dcpo is [locally compact](../properties/locally-compact.md) and [sober](../properties/sober.md), and every algebraic dcpo is a [$B$-space](../properties/b-space.md). For example, the ordinal $\omega + 1$ is a countable algebraic dcpo, giving the [Scott topology on $\omega + 1$](../spaces/nat-top-scott/index.md), whereas [Johnstone's non-sober dcpo](../spaces/johnstone-dcpo/index.md) is a countable dcpo that is not continuous and whose Scott topology is not sober.
