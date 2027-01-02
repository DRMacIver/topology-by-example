---
name: Arbitrary overlaps over fibres of increasing size
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.FullAt.iff_unrestricted_on
---
## Statement

Suppose $f:X\to Y$ [induces the topology](transversal-row-lift.md)
of $X$ and the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $y=f(x)$. Let $E\subseteq Y$. Suppose the fibre sizes have
a common finite bound on $Y\setminus E$ and satisfy
$$
 \{z\in E:|f^{-1}\{z\}|<m\}\text{ is finite for every }m\in\mathbb N.
$$

Then the full dichotomy holds at $x$ if and only if the
[unrestricted full dichotomy](transversal-overlap.md) at $y$ holds
for all rows contained in $E$. Convergence is taken in $Y$, so
$y$ may lie outside $E$.

## Proof

*From arbitrary overlaps on $E$ to the dichotomy at $x$.* By the
[criterion for exceptional fibres](transversal-full-exceptions.md)
it suffices to test rows in $E$ satisfying the fibre multiplicity
bound. These are among the rows covered by the hypothesis.

*From the dichotomy at $x$ to arbitrary overlaps on $E$.* This
direction uses only the growth assumption on $E$ and the induced
topology. Let $S_n\subseteq E$ be countably infinite rows converging
to $y$. Suppose every thinning admits a set converging to $y$ that
meets every thinned row.

In each row keep only the points with enough preimages to assign
a distinct one to every possible occurrence up to that index. Put
$$
 T_n=\{z\in S_n:|f^{-1}\{z\}|\ge n+1\}.
$$
Each deletion is finite. Hence the $T_n$ are countably infinite
and converge to $y$. A point with $k$ preimages can belong to
$T_n$ only for $n<k$. An infinite fibre suffices for any number
of occurrences among these countably many rows.

Every thinning of the $T_n$ is a thinning of the $S_n$. Thus the
[fibre multiplicity test](transversal-full-fibres.md) at $y$ gives
a set $A$ converging to $y$ with $T_n\setminus A$ finite for
infinitely many $n$. For each such index $S_n\setminus A$ is
finite as well. $\blacksquare$
