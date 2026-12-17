---
name: Complete arc space over Bing’s Example H
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.BingHArcSpace
  module: TopologyByExample.Spaces.BingPart02
forms:
  subject: the complete arc space over Bing’s Example H
references:
- source: bing-1951-metrization
  locator: Example H, pp. 185–186
  note: source for the vertex space; the complete arc space is an additional construction
---
## Definition

Let $X$ be [Bing’s Example H](../bing-example-h/index.md), and let
$E(X) = \{(x, y) \in X \times X : x \ne y\}$ be the set of ordered pairs of distinct points of $X$.
The underlying set of the **complete arc space over Bing’s Example H** is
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

For any open set $U \subseteq X$, family of open sets $N(x) \subseteq U$ with $x \in N(x)$
($x \in U$), and positive radii $\varepsilon(u, w) > 0$, the *collar neighbourhood*
$H(U, N, \varepsilon) \subseteq A(X)$ consists of all vertices $v(x)$ ($x \in U$) together with
all edge points $e(u, w; t)$ such that either $u, w \in N(x)$ for some $x \in U$, or $u \in U$ and
$t < \varepsilon(u, w)$, or $w \in U$ and $1 - \varepsilon(w, u) < t$. Each set
$H(U, N, \varepsilon)$ is open in $A(X)$ with $v^{-1}(H(U, N, \varepsilon)) = U$. Combined with
condition (1) and the fact that $A(X) \setminus v(X)$ satisfies (1)–(4) vacuously, this shows that
$v : X \to A(X)$ is a closed embedding. Likewise, for each $(x, y) \in E(X)$, the map
$t \mapsto e(x, y; t)$ is an open embedding of $(0, 1)$ into $A(X)$.

## Description

The complete arc space over Bing’s Example H is [Hausdorff](t2.md),
[perfectly normal](perfectly-normal.md), [connected](connected.md), and
[locally path connected](locally-path-connected.md), but [not paracompact](paracompact.md). It is
therefore path connected (since
[connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md)),
injectively path connected (since
[Hausdorff path connected spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md)),
and locally injectively path connected (since
[Hausdorff locally path connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md)).
Being perfectly normal, it is countably paracompact (by
[perfectly normal spaces are countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md))
and hence countably metacompact (by
[countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md)),
while failing compactness (since
[compact spaces are paracompact](../../theorems/compact-implies-paracompact.md)) and metrizability.
