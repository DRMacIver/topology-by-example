---
name: Complete Bernstein space over Nyikos’s diamond Dowker space
aliases: []
construction: base
requires: [diamond]
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.NyikosBernsteinSpace required_pos_diamond
  module: TopologyByExample.Spaces.NyikosBernsteinSpace
forms:
  subject: the complete Bernstein space over Nyikos’s diamond Dowker space
references:
- source: nyikos-1999-dowker
  locator: Section 1, pp. 264–271
  note: source for the vertex space; the complete Bernstein space is an additional construction
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md), let $X$ be
[Nyikos’s diamond Dowker space](../nyikos-diamond-dowker/index.md), and let
$A \subseteq \mathbb{R}^2$ be [Bernstein’s connected set](../bernstein-connected-set/index.md),
equipped with the metric $d((x_1, y_1), (x_2, y_2)) = \max(|x_1 - x_2|, |y_1 - y_2|)$ inherited from
$\mathbb{R}^2$, which induces the Euclidean subspace topology on $A$. Because every vertical line
in $\mathbb{R}^2$ is a nondegenerate closed connected set, it
[meets $A$](../bernstein-connected-set/results/meets-continua.md); fix points
$p_0 \in A \cap (\{0\} \times \mathbb{R})$ and $p_1 \in A \cap (\{1\} \times \mathbb{R})$, so that
$p_0 \ne p_1$ and $d_0 = d(p_0, p_1) > 0$. Set $A^\circ = A \setminus \{p_0, p_1\}$ with the
subspace topology from $A$, and let $E(X) = \{(x, y) \in X \times X : x \ne y\}$ be the set of
ordered pairs of distinct points of $X$.

The underlying set of the **complete Bernstein space over Nyikos’s diamond Dowker space** is
$$
B(X) = X \sqcup \bigl(E(X) \times A^\circ\bigr).
$$
Write $v(x)$ for the vertex $x \in X$ inside $B(X)$ and $e(x, y; s)$ for the interior point
$((x, y), s) \in E(X) \times A^\circ$ on the directed edge $(x, y) \in E(X)$.

A subset $W \subseteq B(X)$ is open if and only if it satisfies four conditions:

1. $v^{-1}(W)$ is open in $X$;
2. for every $(x, y) \in E(X)$, the trace $\{s \in A^\circ : e(x, y; s) \in W\}$ is open in $A^\circ$;
3. for every $x \in X$ with $v(x) \in W$ and every $y \in X \setminus \{x\}$, there exist
   $\varepsilon_1, \varepsilon_2 > 0$ such that $e(x, y; s) \in W$ for all $s \in A^\circ$ with
   $d(s, p_0) < \varepsilon_1$, and $e(y, x; s) \in W$ for all $s \in A^\circ$ with
   $d(s, p_1) < \varepsilon_2$;
4. for every $x \in X$ with $v(x) \in W$, there exists an open neighbourhood $U \subseteq X$ of $x$
   with $U \subseteq v^{-1}(W)$ such that $e(u, w; s) \in W$ for all distinct $u, w \in U$ and
   all $s \in A^\circ$.

These conditions define a topology on $B(X)$: the empty set and $B(X)$ satisfy them immediately,
arbitrary unions inherit each condition from a member containing the given vertex, and finite
intersections inherit conditions (1)–(4) by intersecting the traces on $X$ and each edge, taking
the minimum of the collar radii $\varepsilon_1, \varepsilon_2$, and intersecting the open
neighbourhoods $U$.

For any open set $U \subseteq X$ and real number $r > 0$, the *collar lift* $L(U, r) \subseteq B(X)$
consists of all vertices $v(x)$ ($x \in U$) together with all edge points $e(u, w; s)$ such that
either $u, w \in U$, or $u \in U$ and $d(s, p_0) < r$, or $w \in U$ and $d(s, p_1) < r$. Each set
$L(U, r)$ is open in $B(X)$ with $v^{-1}(L(U, r)) = U$. Combined with condition (1) and the fact
that $B(X) \setminus v(X)$ satisfies (1)–(4) vacuously, this shows that $v : X \to B(X)$ is a
closed embedding. Likewise, for each $(x, y) \in E(X)$, the map $s \mapsto e(x, y; s)$ is an open
embedding of $A^\circ$ into $B(X)$.

## Description

Under [the diamond principle](../../axioms/diamond.md), the complete Bernstein space over Nyikos’s
diamond Dowker space is [Hausdorff](t2.md), [completely normal](completely-normal.md),
[connected](connected.md), [locally connected](locally-connected.md), and
[totally path disconnected](totally-path-disconnected.md). Because it has at least two points, it
is therefore neither path connected (since
[totally path disconnected path connected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)),
nor locally path connected (since
[totally path disconnected locally path connected spaces are discrete](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md)
and [connected discrete spaces have at most one point](../../theorems/connected-totally-disconnected-implies-subsingleton.md)),
nor strongly connected (since
[strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)),
nor biconnected (since
[locally connected biconnected spaces are strongly connected](../../theorems/biconnected-locally-connected-implies-strongly-connected.md)).
Because Nyikos’s diamond Dowker space embeds as a closed subspace, $B(X)$ is
[not countably metacompact](countably-metacompact.md), hence neither countably paracompact (since
[countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md))
nor perfectly normal (since
[perfectly normal spaces are countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md)).
