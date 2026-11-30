---
name: Nonempty open sets are path connected
status: lean
lean: TopologyByExample.CofiniteTopology.isPathConnected_of_isOpen
when: [continuum]
order: 9
---
## Statement

Let $X$ have at least the cardinality $\mathfrak{c}$ of the continuum. Then every
nonempty open set $U \subseteq X$ is path connected: any two points of $U$ are
joined by a path with values in $U$.

## Proof

Let $x, y \in U$. If $x = y$, the constant path joins them. Otherwise the set
$G = (X \setminus U) \cup \{x, y\}$ is finite and $X$ is infinite, so
$|X \setminus G| = |X| \ge \mathfrak{c} = |[0, 1]|$. Choose an injection
$g : [0, 1] \to X \setminus G$, and let $\gamma(0) = x$, $\gamma(1) = y$ and
$\gamma(t) = g(t)$ for $0 < t < 1$. Then $\gamma$ is injective, so it is
continuous, since
[injective maps from T₁ spaces are continuous](injective-maps-continuous.md), and
it is a path from $x$ to $y$ with values in $U$. $\blacksquare$
