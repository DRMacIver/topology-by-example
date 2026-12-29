---
name: Countably compact images from clopen separation of zero sets
kind: general
concerns:
  properties: [countably-many-clopen-sets, strongly-zero-dimensional, perfectly-normal, t1, countably-compact]
status: lean
lean: TopologyByExample.CountablyManyClopenSets.countablyCompact_image
---
## Statement

Let $X$ be [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
with [countably many clopen sets](../properties/countably-many-clopen-sets.md).
If $Y$ is a [perfectly normal](../properties/perfectly-normal.md)
[$T_1$](../properties/t1.md) space, then every continuous map
$f\colon X\to Y$ has [countably compact](../properties/countably-compact.md) image.

## Proof

Give $Z=f[X]$ the subspace topology. It is
[perfectly normal](subspace-perfectly-normal.md). If $Z$ failed countable
compactness, it would contain a
[closed discrete copy of the naturals](non-countably-compact-t1-closed-discrete-naturals.md).
Write its points as $z_n$ without repetition and choose $x_n\in X$ with
$f(x_n)=z_n$.

For each $S\subseteq\mathbb N$, the sets $\{z_n:n\in S\}$ and
$\{z_n:n\notin S\}$ are closed in $Z$. In a
[perfectly normal space](../properties/perfectly-normal.md) they are
zero sets. Their inverse images are disjoint zero sets in $X$, so
some clopen set $C$ contains the first inverse image and misses the second.
Thus $\{n:x_n\in C\}=S$. Only countably many clopen sets are available,
while $\mathbb N$ has uncountably many subsets. $\blacksquare$
