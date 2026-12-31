---
name: 'A zero-dimensional space is strongly zero-dimensional if every continuous real function has a Menger fibre over some point of $(0,1)$'
kind: general
concerns: {properties: [zero-dimensional, menger, strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.Independence.strong_of_intermediate_menger
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md). Suppose
every continuous function $k:X\to\mathbb R$ has a
[Menger](../properties/menger.md) fibre $k^{-1}(r)$, possibly empty, for some $0<r<1$.
Then $X$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Given disjoint [zero sets](../glossary/zero-and-cozero-sets.md) $A=f^{-1}(0)$ and $B=g^{-1}(0)$, take
$k=|f|/(|f|+|g|)$. This is continuous and takes the values $0$ and $1$
on $A$ and $B$, respectively.

Choose a Menger fibre $k^{-1}(r)$ as in the statement. It is a zero
set, so has a [clopen neighbourhood](menger-zero-set-clopen-neighbourhoods.md)
$V$ contained in $\{k<1\}$. The open set $V\cup\{k<r\}$ contains $A$,
misses $B$, and has open complement $\{k>r\}\setminus V$. $\blacksquare$
