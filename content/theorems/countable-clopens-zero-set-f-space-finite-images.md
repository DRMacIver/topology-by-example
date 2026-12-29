---
name: Finite images from clopen separation of cozero sets
kind: general
concerns:
  properties: [countably-many-clopen-sets, strongly-zero-dimensional, zero-set-f-space, perfectly-normal, t2, finite]
status: lean
lean: TopologyByExample.CountablyManyClopenSets.finite_image
---
## Statement

Let $X$ be a [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
[F-space in the zero-set sense](../properties/zero-set-f-space.md) with
[countably many clopen sets](../properties/countably-many-clopen-sets.md).
Every continuous map $f\colon X\to Y$ into a
[perfectly normal](../properties/perfectly-normal.md)
[Hausdorff](../properties/t2.md) space has finite image.

## Proof

Suppose $Z=f[X]$ is infinite. Choose
[pairwise disjoint nonempty open sets](infinite-hausdorff-disjoint-open-sequence.md)
$U_0,U_1,\ldots$ in $Z$ and points $x_n\in X$ with $f(x_n)\in U_n$.
For $S\subseteq\mathbb N$ put
$$
V=\bigcup_{n\in S}U_n,\qquad W=\bigcup_{n\notin S}U_n.
$$
The subspace $Z$ is [perfectly normal](subspace-perfectly-normal.md),
so the complements of $V$ and $W$ in $Z$ are zero sets.
Hence $f^{-1}[V]$ and $f^{-1}[W]$ are disjoint cozero sets in $X$.

Enlarge these inverse images to disjoint zero sets, then separate the
zero sets by a clopen set $C$ containing the first and missing the
second. This gives $\{n:x_n\in C\}=S$. As $S$ varies, the clopen
sets must realise uncountably many different subsets of $\mathbb N$,
contrary to the hypothesis. $\blacksquare$
