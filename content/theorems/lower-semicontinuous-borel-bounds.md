---
name: 'Testing Borel bounds by lower semicontinuous coordinates'
kind: general
concerns:
  properties: [hurewicz]
status: lean
lean: TopologyByExample.Alpha.Branch.bounded_borel_iff
---
## Statement

Suppose every closed subset of $X$ is a
[$G_\delta$](../glossary/g-delta-and-f-sigma-sets.md). The following
are equivalent.

1. Every Borel map $X\to\mathbb N^{\mathbb N}$ has
   [eventually bounded](bounding-dominating-splitting-numbers.md) range.
2. The same holds for maps $g$ for which
   $\{x:g(x)(n)>m\}$ is open for all $n,m$.

## Proof

*From Borel maps to the second test.* Each coordinate in the
second test is lower semicontinuous and therefore Borel.
Since Baire space has a countable base of cylinders, the map
itself is Borel.

*From the second test to Borel maps.* Assume the second condition.
We first show that every Borel subset of $X$ is both $G_\delta$
and $F_\sigma$. Start with a
$G_\delta$ set $D=\bigcap_n U_n$ where the open sets $U_n$ decrease.
Write $U_n=\bigcup_i K_{n,i}$ with $K_{n,i}$ closed and increasing
in $i$. Let $g(x)(n)$ be the first $i$ with $x\in K_{n,i}$, or
zero if $x\notin U_n$. Then
$$
\{x:g(x)(n)>m\}=U_n\setminus K_{n,m}.
$$
For a common eventual bound $b$ we have
$$
D=\bigcup_j\bigcap_{n\ge j}K_{n,b(n)}.
$$
In fact each point of $D$ is eventually covered, while a point
outside $D$ eventually lies outside even $U_n$. Hence each
$G_\delta$ set is $F_\sigma$. It follows that the $G_\delta$
sets form a $\sigma$-algebra containing all the open sets.

Now let $f:X\to\mathbb N^{\mathbb N}$ be Borel. Cover each
coordinate fibre $\{x:f(x)(n)=k\}$ by countably many closed subsets.
For fixed $n$ enumerate all these closed sets so that a set from
fibre $k$ has index at least $k$, allowing empty sets as padding.
The first index covering $x$ is a lower semicontinuous function
of $x$ and is at least $f(x)(n)$. An eventual bound for these
indices works for $f$. $\blacksquare$

The first test characterises [Borel Hurewicz selection](borel-selection-images.md).
For subspaces of Cantor space the second test can be
[encoded by disjoint rows of binary nodes](alpha-branch-borel.md).
