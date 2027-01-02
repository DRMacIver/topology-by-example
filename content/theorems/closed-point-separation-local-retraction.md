---
name: 'A retraction to closed points from closed compact neighbourhoods'
kind: general
concerns:
  properties: [countable-closed-point-separation, locally-relatively-compact]
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.retraction_of_local
---
## Statement

Let $X$ be a [locally relatively compact](../properties/locally-relatively-compact.md)
space with [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
The subspace $Y$ of closed points of the quotient $Q$ is Hausdorff.
There is a continuous retraction $r:Q\to Y$ with $q$ specialising to
$r(q)$ for all $q\in Q$.

## Proof

The [quotient is locally relatively compact](kolmogorov-quotient-locally-relatively-compact.md).
Every point closure in $Q$ is a closed subset of a compact neighbourhood
closure, hence compact. Each point therefore
[specialises to a closed point](compact-point-closures-closed-specialisations.md).
Since distinct closed points have disjoint open neighbourhoods in $Q$,
the subspace $Y$ is Hausdorff. The closed specialisation $r(q)$ is
unique, as any neighbourhood of it contains $q$.

Let $U$ be open in $Q$ with $p=r(q)\in U$. Take a closed compact
neighbourhood $K$ of $p$. For each $z\in K\setminus U$, the point
$r(z)$ lies outside $U$. Disjoint open neighbourhoods of $p$ and
$r(z)$ also separate $p$ from $z$. By compactness, finitely many
of the neighbourhoods on the $z$ side cover $K\setminus U$.
Intersect the corresponding neighbourhoods of $p$ with the interior
of $K$. The resulting neighbourhood $V$ of $p$ contains $q$, and its
closure lies in $U$ since it lies in $K$ and misses $K\setminus U$.
For $v\in V$ we have $r(v)\in\overline V\subseteq U$. This proves
continuity, and $r$ fixes every closed point. $\blacksquare$
