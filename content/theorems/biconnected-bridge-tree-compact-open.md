---
name: The compact-open topology and ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
clauses:
  - [~result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.OpenProblems.Solutions.BridgeTreeInversion.not_compactOpenHomeoGroup
lean_proof: "TopologyByExample.OpenProblems.Solutions.BridgeTreeInversion.not_compactOpenHomeoGroup X"
---
## Statement

The homeomorphism group of an [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) is
not a [topological group in the compact-open topology](../properties/compact-open-homeo-group.md).

## Proof

Let $T=T(X)$ be the tree, with apices $a_n$, and let $\mathcal U$ be the free ultrafilter used in
the construction. The bridge $H$ consists of a point $e$ and countably many disjoint open rows
$Z\times\{n\}$, where $Z$ is the [punctured
fan](../spaces/punctured-knaster-kuratowski-fan/index.md). The neighbourhoods of $e=(p,\infty)$ are
given by a neighbourhood of the foot $p$ in $Z$ and a set of rows with index set in $\mathcal U$,
and $r_n=(q,n)$ is the marked point of row $n$, at height $1/4$. The points $e$ and $r_n$ lie on a
single leg of $Z$, over some $c_0>0$. All other points of the bridge at a point $w$ are called
*children* of $w$. We show that inversion is discontinuous at the identity, using homeomorphisms of
the bridge attached at $a_0$. Points of $Z$ are described by the foot of their leg and their height.

*Two rows.* Fix $t=3^{-k}$ and a row index $m\ge 1$. Within the Cantor set consider the clopen parts
$$
I=C\cap[\tfrac29t,\tfrac7{27}t],\qquad I'=C\cap[\tfrac29t,\tfrac{19}{81}t],\qquad I''=C\cap[\tfrac{20}{81}t,\tfrac7{27}t].
$$
Then $I$ is the disjoint union of $I'$ and $I''$, and the contraction by the factor $1/3$ towards
$\tfrac29t$ takes $I$ onto $I'$. It preserves endpoints of deleted intervals. Define a homeomorphism
$\sigma$ of $H$, preserving heights, by contracting the legs of row $0$ over $I$ onto those over
$I'$, moving the legs of row $m$ over $I''$ to the same legs of row $0$, and expanding the legs of
row $m$ over $I'$ onto those of row $m$ over $I$. All other points are fixed. If $t<c_0$, then
$\sigma$ fixes $e$ and all $r_n$. Applying $\sigma$ to the bridge at $a_0$ and carrying along
everything attached later gives a homeomorphism $h$ of $T$. It moves only points $v$ that descend
from, or are, moved children of $a_0$.

*The test.* Fix an irrational $y$ with $0<y<\tfrac12$. The points of $Z$ at height $y$ over $0$ and
over $3^{-j}/4$, for $j\ge 0$, belong to $Z$, because $0$ and $3^{-j}/4$ are points of the Cantor
set that are not endpoints of deleted intervals. Their copies in row $0$ of the bridge at $a_0$ form
a compact set $K_0$. The set $W_0$ of all points that are or descend from children of $a_0$ in row
$0$ is open and contains $K_0$. As $\tfrac14t\in I''$, the inverse of $h$ takes a point of $K_0$
into row $m$. Hence $h^{-1}(K_0)\not\subseteq W_0$. It remains to find such an $h$ in every
neighbourhood of the identity.

*Compact sets.* Let $L\subseteq U$ with $L$ compact and $U$ open in $T$. We make three observations.

* Only finitely many points $w$ have a child in $L$. Otherwise choose one child in $L$ for each of
  infinitely many $w$. Every subset of the chosen set is closed, because its inverse image in each
  bridge has at most two points, neither of them a point $r_n$, and its trace on $X$ is empty. An
  infinite subset of a compact set cannot have this property.
* Fix $0<c<c_0$. The children of $a_0$ on legs over $[0,c]$ form a closed set homeomorphic to the
  corresponding part of $Z\times\mathbb N$. Its intersection with $L$ is compact, so it meets only
  finitely many rows.
* The points of $L$ in row $0$ of that set form a compact set, and so some $\varepsilon>0$ has the
  property that points of $Z$ within $\varepsilon$ of them also give points of $U$.

A neighbourhood of the identity contains all $h$ with $h(L_i)\subseteq U_i$ for some finite list of
pairs $L_i\subseteq U_i$ as above. Choose the row $m$ outside the finitely many rows met by the
$L_i$ in the second observation. Choose $t<c$ smaller than each $\varepsilon_i$. By the first
observation, only finitely many children of $a_0$ have a proper descendant in some $L_i$, so we may
also take $t$ smaller than all the positive leg coordinates of those children. Let $v\in L_i$ be a
point moved by $h$. It cannot be a proper descendant of a child of $a_0$ on a leg over $(0,t)$, so
it is itself such a child. It lies in row $0$ by the choice of $m$. Then $h$ moves it within row $0$
by less than $t<\varepsilon_i$, and $h(v)\in U_i$. Thus $h(L_i)\subseteq U_i$ for every $i$.
$\blacksquare$
