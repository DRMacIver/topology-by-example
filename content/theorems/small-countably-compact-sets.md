---
name: Countably compact sets with at most continuum many points
kind: general
concerns:
  properties: [countably-compact]
status: lean
lean: TopologyByExample.exists_isCountablyCompact_mk_le
---
## Statement

Let $A$ be a [countably compact](../properties/countably-compact.md) subset of a space, and let $C\subseteq A$ be countable. Then there is a countably compact set $B$ with $C\subseteq B\subseteq A$ and $|B|\le\mathfrak c$.

## Proof

If $C$ is empty, let $B=\varnothing$. Otherwise choose for every sequence $u$ in $A$ a cluster point $c(u)\in A$. Let $B$ be the smallest set that contains $C$ and contains $c(u)$ for every sequence $u$ in $B$. Then $C\subseteq B\subseteq A$, and every sequence in $B$ has a cluster point in $B$. So $B$ is countably compact.

It remains to bound $|B|$. A *tree* is a set $\tau$ of finite sequences of natural numbers that contains the empty sequence, contains all initial segments of its elements and has no infinite branches, such that every $\sigma\in\tau$ either has all its extensions $\sigma^\frown n$ with $n\in\mathbb N$ in $\tau$, or has no proper extension in $\tau$. In the second case $\sigma$ is an *end* of $\tau$, and it is labelled by an element of $C$. A labelled tree gives a point of $A$ to each of its vertices: an end gets its label, and every other vertex $\sigma$ gets the point $c(u)$, where $u_n$ is the point given to $\sigma^\frown n$. This defines a point at every vertex, since there are no infinite branches. The *value* of the tree is the point given to the empty sequence.

Every element of $C$ is the value of a tree with one vertex. If $u_n$ is the value of a tree $\tau_n$ for every $n$, then $c(u)$ is the value of the tree that has the trees $\tau_0,\tau_1,\dots$ above the vertices $(0),(1),\dots$. So the set of all values contains $B$. A labelled tree is a subset of a countable set together with a map from some of its elements to the countable set $C$. So there are at most $2^{\aleph_0}=\mathfrak c$ labelled trees, and $|B|\le\mathfrak c$. $\blacksquare$
