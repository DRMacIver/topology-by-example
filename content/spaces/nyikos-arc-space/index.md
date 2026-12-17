---
name: Complete arc space over Nyikos’s diamond Dowker space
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
  type: TopologyByExample.NyikosArcSpace required_pos_diamond
  module: TopologyByExample.Spaces.NyikosPart03
forms:
  subject: the complete arc space over Nyikos’s diamond Dowker space
references:
- source: nyikos-1999-dowker
  locator: Section 1, pp. 264–271
  note: source for the vertex space; the complete arc space is an additional construction
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md), let $X$ be
[Nyikos’s diamond Dowker space](../nyikos-diamond-dowker/index.md), and let
$E(X) = \{(x, y) \in X \times X : x \ne y\}$ be the set of ordered pairs of distinct points of $X$.
The underlying set of the **complete arc space over Nyikos’s diamond Dowker space** is
$$
A(X) = X \sqcup \bigl(E(X) \times (0, 1)\bigr).
$$
Write $v(x)$ for the vertex $x \in X$ inside $A(X)$ and $e(x, y; t)$ for the interior point
$((x, y), t) \in E(X) \times (0, 1)$ on the directed edge $(x, y) \in E(X)$.

A subset $W \subseteq A(X)$ is open if and only if it satisfies four conditions:

1. $v^{-1}(W)$ is open in $X$;
2. for every $(x, y) \in E(X)$, the trace $\{t \in (0, 1) : e(x, y; t) \in W\}$ is open in $(0, 1)$
   with the Euclidean topology;
3. for every $x \in X$ with $v(x) \in W$ and every $y \in X \setminus \{x\}$, there exist
   $\varepsilon_1, \varepsilon_2 > 0$ such that $e(x, y; t) \in W$ for all $t \in (0, 1)$ with
   $t < \varepsilon_1$, and $e(y, x; t) \in W$ for all $t \in (0, 1)$ with $1 - \varepsilon_2 < t$;
4. for every $x \in X$ with $v(x) \in W$, there exists an open neighbourhood $U \subseteq X$ of $x$
   with $U \subseteq v^{-1}(W)$ such that $e(u, v'; t) \in W$ for all distinct $u, v' \in U$ and
   all $t \in (0, 1)$.

These conditions define a topology on $A(X)$: the empty set and $A(X)$ satisfy them immediately,
arbitrary unions inherit each condition from a member containing the given vertex, and finite
intersections inherit conditions (1)–(4) by intersecting the traces on $X$ and each edge, taking
the minimum of the collar widths $\varepsilon_1, \varepsilon_2$, and intersecting the open
neighbourhoods $U$.

For any open set $U \subseteq X$ and real number $r > 0$, the *collar lift* $L(U, r) \subseteq A(X)$
consists of all vertices $v(x)$ ($x \in U$) together with all edge points $e(u, w; t)$ such that
either $u, w \in U$, or $u \in U$ and $t < r$, or $w \in U$ and $1 - r < t$. Each set $L(U, r)$ is
open in $A(X)$ with $v^{-1}(L(U, r)) = U$. Combined with condition (1) and the fact that
$A(X) \setminus v(X)$ satisfies (1)–(4) vacuously, this shows that $v : X \to A(X)$ is a closed
embedding. Likewise, for each $(x, y) \in E(X)$, the map $t \mapsto e(x, y; t)$ is an open
embedding of $(0, 1)$ into $A(X)$.

## Description

Under [the diamond principle](../../axioms/diamond.md), the complete arc space over Nyikos’s
diamond Dowker space is [Hausdorff](t2.md), [completely normal](completely-normal.md),
[connected](connected.md), and [locally path connected](locally-path-connected.md). It is therefore
path connected (since [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md)),
injectively path connected (since [Hausdorff path connected spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md)),
and locally injectively path connected (since [Hausdorff locally path connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md)).
Because Nyikos’s diamond Dowker space embeds as a closed subspace, $A(X)$ is
[not countably metacompact](countably-metacompact.md), hence neither countably paracompact (since
[countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md))
nor perfectly normal (since [perfectly normal spaces are countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md)).
