---
name: Repeating the vertices of a nonempty ccc complex gives a punctured space that is not feebly compact
kind: general
concerns: {properties: [feebly-compact, corson-compact, countable-chain-condition]}
status: lean
lean: TopologyByExample.Independence.Punctured.not_feeblyCompact
---
## Statement

Given a [ccc complex](punctured-ccc-complex-extent.md) on a nonempty set
$E$, [repeat each vertex](ccc-complex-countable-copies.md) with tags in
$\mathbb N$, using the projection $E\times\mathbb N\to E$. The punctured
space of this new complex is not
[feebly compact](../properties/feebly-compact.md).

## Proof

Call $B\subseteq E$ homogeneous when every finite subset is a face.
Every chain of homogeneous sets has homogeneous union, so take a
maximal homogeneous set $B$ containing a fixed vertex. It is countable
by the third condition on a ccc complex.
Enumerate it as $b_0,b_1,\ldots$, allowing repetitions.

Let $U_n$ be the set of points for which each $(b_i,n)$ with $i\le n$ is present and
each $(b_i,j)$ with $i\le n$ and $j<n$ is absent.
This open set contains the point with support $B\times\{n\}$.

Consider any point and fix a coordinate $(a,m)$ of its support.
The neighbourhood requiring this coordinate to be present meets
only finitely many $U_n$. Otherwise every finite subset of
$B\cup\{a\}$ would be contained in the projection of some support
from such an intersection, hence would be a face. Maximality gives
$a=b_i$ for some $i$. But $U_n$ excludes $(a,m)$ as soon as
$n\ge i$ and $n>m$. Thus every point has a neighbourhood meeting only
finitely many of the nonempty open sets $U_n$. $\blacksquare$
