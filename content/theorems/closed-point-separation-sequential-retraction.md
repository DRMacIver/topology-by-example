---
name: 'The retraction to closed points of a sequential Kolmogorov quotient'
kind: general
concerns:
  properties: [countable-closed-point-separation, compact-point-closures, sequential]
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.retraction
---
## Statement

Let $X$ be a [sequential](../properties/sequential.md) space with
[compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
In its Kolmogorov quotient $Q$, the subspace $Y$ of closed points is
Hausdorff. There is a continuous retraction $r:Q\to Y$ with each $q$
specialising to $r(q)$.

## Proof

The quotient [has compact point closures](kolmogorov-quotient-compact-point-closures.md),
so every point of $Q$ [specialises to a closed point](compact-point-closures-closed-specialisations.md).
Distinct closed points have disjoint neighbourhoods in $Q$. Thus
$Y$ is Hausdorff and a point $q$ cannot specialise to two different
closed points, since both neighbourhoods would contain $q$.

Let $r(q)$ be the unique closed specialisation of $q$. Then $r$ fixes
the closed points. As [$Q$ is sequential](kolmogorov-quotient-sequential.md),
the [continuous variation of closed specialisations](closed-specialisations-countable-discrete.md)
applied to the identity map of $Q$ shows that $r$ is continuous. $\blacksquare$
