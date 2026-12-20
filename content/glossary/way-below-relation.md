---
name: Way-below relation
aliases: [way below, approximates, compact element, finite element]
topics: [order-and-domain]
summary: The order-theoretic approximation relation $x \ll y$ in a poset or open-set lattice.
---
## Definition

Let $(P, \le)$ be a partially ordered set. An element $x \in P$ is **way below** $y \in P$ (or *approximates* $y$), written $x \ll y$, if whenever $D \subseteq P$ is a nonempty [directed](dcpo.md) subset that has a least upper bound $\sup D$ with $y \le \sup D$, there exists $d \in D$ such that $x \le d$.

An element $k \in P$ with $k \ll k$ is called a **compact element** (or *finite element*). In a poset of subsets ordered by inclusion (such as the power set of a set), $A \ll B$ holds if and only if $A \subseteq B$ and $A$ is finite, so the compact elements are precisely the finite subsets.

## Basic properties and topological form

The relation $\ll$ is transitive and satisfies $x \ll y \implies x \le y$ (taking $D = \{y\}$). It is also stable under the ambient order: $x' \le x \ll y \le y'$ implies $x' \ll y'$.

In the lattice $\mathcal{O}(X)$ of open subsets of a topological space $X$ ordered by inclusion, an open set $U$ is way below an open set $V$ if and only if every open cover of $V$ has a finite subcollection covering $U$. A space $X$ is [core-compact](../properties/core-compact.md) precisely when every open set $V$ is the union of the open sets $U \ll V$. For example, if $U \subseteq K \subseteq V$ with $K$ compact, then $U \ll V$, so every [locally compact](../properties/locally-compact.md) space is core-compact, whereas the [Hofmann–Lawson core-compact non-locally-compact space](../spaces/hofmann-lawson-space/index.md) shows that the converse fails.
