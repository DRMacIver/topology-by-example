---
name: Continuity of first-point retractions
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.continuous_gateMap
references:
- source: nadler-continuum-theory
  locator: 10.24–10.26, pp. 175–176
---
## Statement

Let $X$ be a [locally path connected](../properties/locally-path-connected.md) Hausdorff [injectively path connected](../properties/injectively-path-connected.md) space containing no [simple closed curve](no-circle-unique-arcs.md), and let $K \subseteq X$ be nonempty, closed, and connected. Write $[x, y]$ for the [unique arc](no-circle-unique-arcs.md) between distinct points $x, y \in X$, and $[x, x] = \{x\}$. For each $x \in X$, there is a unique point $r_K(x) \in K$ satisfying
$$[x, r_K(x)] \cap K = \{r_K(x)\}.$$
The resulting map $r_K : X \to X$ is continuous and takes its values in $K$.

## Proof

*Existence and uniqueness of $r_K(x)$.* If $x \in K$, then $p = x$ satisfies $[x, p] \cap K = \{p\}$. If $x \notin K$, choose $k \in K$ (using nonemptiness of $K$) and let $\gamma : I \to X$ be the unique arc from $x$ to $k$. Because $K$ is closed and $k = \gamma(1) \in K$, the set $\gamma^{-1}(K)$ is a nonempty closed subset of $I$, so it has a least element $t_0 \in (0, 1]$. Put $p = \gamma(t_0) \in K$; then $\gamma([0, t_0]) = [x, p]$ and $[x, p] \cap K = \{p\}$.

To prove uniqueness, suppose $p, q \in K$ satisfy $[x, p] \cap K = \{p\}$ and $[x, q] \cap K = \{q\}$. Because [connected sets contain their joining arcs](no-circle-connected-sets-contain-arcs.md), we have $[p, q] \subseteq K$ (since $K$ is connected) and $[p, q] \subseteq [x, p] \cup [x, q]$ (since $[x, p] \cup [x, q]$ is connected). Intersecting with $K$ gives
$$[p, q] \subseteq ([x, p] \cap K) \cup ([x, q] \cap K) = \{p, q\}.$$
Because $[p, q]$ is connected and $X$ is Hausdorff, $\{p, q\}$ is connected only if $p = q$. Hence $r_K(x)$ is unique. Moreover, for any $y \in K$, applying the existence construction to the arc $[x, y]$ produces a point $p \in [x, y] \cap K$ with $[x, p] \cap K = \{p\}$; by uniqueness $p = r_K(x)$, so $r_K(x) \in [x, y]$. In particular, $r_K(x) = x$ for every $x \in K$.

*Continuity off $K$.* Let $C$ be a connected subset of $X \setminus K$, and let $x, y \in C$. Put $p = r_K(x)$ and $q = r_K(y)$. Because $K$ is connected, $[p, q] \subseteq K$. On the other hand, $[p, x] \cup C \cup [y, q]$ is connected and contains $p$ and $q$, so $[p, q] \subseteq [p, x] \cup C \cup [y, q]$. Intersecting with $K$ yields
$$[p, q] \subseteq ([p, x] \cap K) \cup (C \cap K) \cup ([y, q] \cap K) = \{p, q\},$$
forcing $p = q$. Thus $r_K$ is constant on every connected subset of $X \setminus K$. Since $X$ is locally path connected, it is [locally connected](locally-path-connected-implies-locally-connected.md), so every point of the open set $X \setminus K$ has a connected open neighbourhood contained in $X \setminus K$. Hence $r_K$ is locally constant, and therefore continuous, at every point of $X \setminus K$.

*Continuity on $K$.* Let $x \in K$, and let $U$ be an open neighbourhood of $r_K(x) = x$. By local connectedness, choose a connected open neighbourhood $W$ of $x$ with $W \subseteq U$. For every $y \in W$, connectedness of $W$ gives $[y, x] \subseteq W$, and since $x \in K$ we have $r_K(y) \in [y, x] \subseteq W \subseteq U$. Thus $r_K$ is continuous at every point of $K$ as well. $\blacksquare$
