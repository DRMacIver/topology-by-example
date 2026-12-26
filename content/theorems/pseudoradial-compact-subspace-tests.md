---
name: Pseudoradiality from compact subspace tests
kind: general
concerns:
  properties: [k2-space, compact, sequentially-compact, pseudoradial]
status: lean
lean: TopologyByExample.RadialMore.Pseudo.of_compact_iff_seqCompact
---
## Statement

Let $X$ be [compactly generated](../properties/k2-space.md). If
[compactness](../properties/compact.md) and
[sequential compactness](../properties/sequentially-compact.md)
agree on every subspace of $X$, then $X$ is
[pseudoradial](../properties/pseudoradial.md).

## Proof

Let $A$ be radially closed. A compact set $B\subseteq X$ is sequentially
compact by hypothesis, so each sequence in $A\cap B$ has a subsequence
converging to a point of $B$. Its limit belongs to $A$, since $A$ is
radially closed. Thus $A\cap B$ is sequentially compact
and hence compact. Fix a continuous map $f:K\to X$ from a compact
Hausdorff space and put $F=f^{-1}(A)$.

*Decreasing closed sets.* Suppose $(C_i)$ is a decreasing family of
closed subsets of $K$ indexed by a nonempty well-ordered set, each
meeting $F$. Put $B_i=A\cap f(C_i)$. These are nonempty compact sets.
Choose an open set $U\subseteq X$ maximal subject to containing none of
the $B_i$ in full. Zorn's lemma applies because a chain of such open
sets cannot cover any $B_i$ without one member covering it.

Take $y_i\in B_i\setminus U$. Each $y_i$ is the image of a point of
$C_i\setminus f^{-1}(U)$, so these nested closed sets are nonempty and
have a common point $z$ by compactness. Let $V$ be an open neighbourhood
of $f(z)$. Since $f(z)\notin U$, the open set $U\cup V$ is strictly
larger than $U$, and maximality gives an index $i$ with
$B_i\subseteq U\cup V$. For $j\ge i$ we have $y_j\in B_j\subseteq B_i$
and $y_j\notin U$, so $y_j\in V$. Thus the transfinite sequence $(y_i)$
converges to $f(z)$, and $f(z)\in A$. This proves
that $\bigcap_i C_i$ meets $F$.

*Closedness of the preimage.* Fix $q\in\overline F$ and well-order a
family of closed neighbourhoods of $q$ with intersection $\{q\}$. Such
a family exists because each $x\ne q$ has an open neighbourhood disjoint
from a neighbourhood of $q$, and its complement is a closed neighbourhood
of $q$ omitting $x$. By transfinite induction the
intersection of any initial segment meets $F$ inside each closed
neighbourhood $D$ of $q$. The empty segment follows from
$q\in\overline F$. At a successor step intersect $D$ with the next
neighbourhood. At a nonzero limit apply the decreasing family result to
the earlier intersections cut down by $D$. Taking the whole family and
$D=K$ gives $q\in F$. Thus $F$ is closed, and compact generation gives
closedness of $A$. $\blacksquare$
