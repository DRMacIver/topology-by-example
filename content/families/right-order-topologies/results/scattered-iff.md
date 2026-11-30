---
name: Scattered if and only if every nonempty subset has a greatest element
status: lean
lean: Topology.IsUpper.scatteredSpace_iff
order: 13
---
## Statement

Let $X$ be a linearly ordered set with its right order topology. Then $X$ is scattered (every
nonempty subset has a point isolated in it) if and only if every nonempty subset of $X$ has a
greatest element.

## Proof

Every neighbourhood of a point $x$ contains every $y \ge x$, since it contains an open set
containing $x$ and [every open set is an upper set](open-sets-chain.md).

*If every nonempty subset has a greatest element.* Let $S \subseteq X$ be nonempty, with greatest
element $m$. If no point of $S$ lies below $m$, then $X \cap S = \{m\}$, so $m$ is isolated in $S$.
Otherwise the set of points of $S$ below $m$ has a greatest element $m'$, and
$(m', \to) \cap S = \{m\}$: a point of $S$ above $m'$ is at most $m$, and is not below $m$ by the
choice of $m'$. Since $(m', \to)$ is open, $m$ is isolated in $S$.

*If $X$ is scattered.* Let $S \subseteq X$ be nonempty, and suppose it has no greatest element.
Every $x \in S$ has some $y \in S$ with $y > x$, and every neighbourhood of $x$ contains $y$; so
no point of $S$ is isolated in $S$, a contradiction. $\blacksquare$
