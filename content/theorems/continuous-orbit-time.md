---
name: Continuous time near a compact set containing no forward orbit
kind: general
concerns: {properties: [normal, t1, compact, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.OrbitTime.time_iff
---
## Statement

Let $f$ be a homeomorphism of a [normal](../properties/normal.md)
[$T_1$](../properties/t1.md) space $X$ and let $K\subseteq X$ be
[compact](../properties/compact.md). The following are equivalent.

* Every forward orbit has at least one term outside $K$.
* There are an open neighbourhood $U$ of $K$ and a continuous
  $r:X\to\mathbb R$ such that
  $$
   r(f(x))=r(x)+1\qquad(x\in U).
  $$

## Proof

The equation would make $r$ unbounded on an orbit contained
in $K$, contrary to compactness.

Conversely, the open sets $f^{-i}(X\setminus K)$ for $i\ge0$
cover $K$. Choose a finite subcover and take $n$ at least as
large as all its indices. The sets for $0\le i\le n$ cover $X$,
since the first contains $X\setminus K$.

Shrink this finite open cover to a closed cover $F_0,\ldots,F_n$
with $F_i\subseteq f^{-i}(X\setminus K)$. At each step use
normality to fit a closed neighbourhood of the part missed by
the other open sets inside the current open set, and replace
that open set by the interior of the neighbourhood. The finite
union of the closed sets $f^i(F_i)$ misses $K$. Choose a continuous
$b:X\to[0,1]$ vanishing on their union and equal to one on a
neighbourhood $U$ of $K$, by normality and Urysohn's lemma.
Every $n+1$ consecutive terms of an orbit include a zero of $b$.

Put
$$
 r(x)=\sum_{j=1}^n\prod_{i=1}^j b(f^{-i}(x)).
$$
This is continuous with values in $[0,n]$. Adding the next
summand has no effect since one of its factors vanishes.
Factoring out the first weight gives
$r(f(x))=b(x)(1+r(x))$, as required. $\blacksquare$
