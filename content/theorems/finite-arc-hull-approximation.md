---
name: Finite arc hulls approximate a dendrite uniformly
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.exists_finiteTreeRetraction_close
references:
- source: nadler-continuum-theory
  locator: 10.27, pp. 176–177
---
## Statement

Let $X$ be a compact metric
[locally path-connected](../properties/locally-path-connected.md)
[injectively path connected](../properties/injectively-path-connected.md) space containing no simple
closed curve, and fix $a \in X$. For distinct $x, y \in X$, write $[x, y]$ for
the [unique arc](no-circle-unique-arcs.md) between $x$ and $y$, and put
$[x, x] = \{x\}$. For a finite subset $F \subseteq X$, define its rooted arc
hull
$$
H(F) = \{a\} \cup \bigcup_{y \in F} [a, y],
$$
and let $r_F : X \to H(F)$ be its
[first-point retraction](dendrite-first-point-map-continuous.md). For every
$\varepsilon > 0$, there is a finite subset $F \subseteq X$ such that every
finite subset $G \subseteq X$ with $F \subseteq G$ satisfies
$$
d(r_G(x), x) < \varepsilon \qquad \text{for all } x \in X.
$$

## Proof

Since $X$ is compact, metric, and locally path-connected,
[compact locally path-connected metric spaces have uniformly small paths](compact-locally-path-connected-small-paths.md):
there exists $\delta > 0$ such that any two points $x, y \in X$ with
$d(x, y) < \delta$ are joined by a path whose image lies in the open ball
$B(x, \varepsilon)$.

By compactness, $X$ admits a finite $\delta$-net $F \subseteq X$ (every point
of $X$ lies at distance less than $\delta$ from some point of $F$). Let
$G \subseteq X$ be any finite set containing $F$. Each arc $[a, y]$ is compact
and connected and contains $a$, so the finite union $H(G)$ is nonempty, closed,
and connected, and its first-point retraction $r_G$ is defined.

Given $x \in X$, choose $y \in F \subseteq G$ with $d(x, y) < \delta$, and let
$p : I \to X$ be a path from $x$ to $y$ lying in $B(x, \varepsilon)$. Since
$y \in H(G)$, the first point $r_G(x)$ lies on $[x, y]$. Because
[connected sets contain their joining arcs](no-circle-connected-sets-contain-arcs.md)
and $p(I)$ is a connected set containing $x$ and $y$, we have
$r_G(x) \in [x, y] \subseteq p(I) \subseteq B(x, \varepsilon)$, whence
$d(r_G(x), x) < \varepsilon$. $\blacksquare$
