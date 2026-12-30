---
name: A locally finite family of cylinders in the tagged complex
kind: general
concerns: {properties: [feebly-compact, corson-compact, countable-chain-condition]}
status: lean
lean: TopologyByExample.Independence.Punctured.not_feeblyCompact
---
## Statement

Start with a [ccc complex](punctured-ccc-complex-extent.md) on a
nonempty set $E$. [Give each vertex countably many
tags](ccc-complex-countable-copies.md), then delete the empty support
from the resulting compactum. The space is not
[feebly compact](../properties/feebly-compact.md).

## Proof

Call $B\subseteq E$ homogeneous when every finite subset is a face.
Every chain of homogeneous sets has homogeneous union, so take a
maximal homogeneous set $B$ containing a fixed vertex. It is countable.
Enumerate it as $b_0,b_1,\ldots$, allowing repetitions.

In $U_n$ require each $(b_i,n)$ with $i\le n$ to be present and
each $(b_i,j)$ with $i\le n$ and $j<n$ to be absent.
This open set contains the point with support $B\times\{n\}$.

Consider any point and fix a coordinate $(a,m)$ of its support.
The neighbourhood requiring this coordinate to be present meets
only finitely many $U_n$. Otherwise every finite subset of
$B\cup\{a\}$ would be contained in the projection of some support
from such an intersection, hence would be a face. Maximality gives
$a=b_i$ for some $i$. But $U_n$ excludes $(a,m)$ as soon as
$n\ge i$ and $n>m$. $\blacksquare$
