---
name: Shrinking covers of finite-range function spaces
kind: general
concerns:
  properties: [shrinking, metrizable]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.shrinking
---
## Statement

The [finite-range function space](../spaces/finite-range-evaluations/index.md)
$X_A$ is shrinking for every set $A$.

## Proof

*Shrinking about the evaluations.* Suppose $U$ is open and
$e_a\in U$ for $a\in S\subseteq A$. For each such $a$ choose a
tube about $e_a$ of radius $\varepsilon_a$ inside $U$. Take the
union of the tubes with half those radii and intersect it with
$\{x:x(S)>1/2\}$, obtaining an open set $V$ containing the
specified evaluations. Every evaluation in $\overline V$ is
among them.

Let $y\notin D_A$ lie in $\overline V$. The nonzero distances
between the finitely many values of $y$ and $0,1$ have a positive
minimum $\eta$. Choose $x\in V$ at uniform distance less than
$\eta/2$ from $y$. If $x$ lies in the half tube at $e_a$, then
$y$ lies in the original tube. Indeed, at a violating coordinate
the distance from the prescribed value would be at least both
$\varepsilon_a$ and $\eta$, leaving $x$ at distance greater than
$\varepsilon_a/2$. Thus $\overline V\subseteq U$.

*Finishing the cover.* Shrink each member $U$ about all evaluations
it contains. The closed remainder $F$ lies in $M=X_A\setminus D_A$.
Shrink $X_A\setminus F$ about $D_A$ as above. The complement of
the closure of this shrinking is an open neighbourhood $W$ of
$F$ with $\overline W\subseteq M$. The metrizable open subspace
$M$ is [shrinking](perfectly-normal-implies-shrinking.md).
Shrink the original cover there and intersect the resulting sets
with $W$. Their closures in $X_A$ still lie in the original
members since they stay inside $M$. Unite each with the corresponding
first shrinking. $\blacksquare$
