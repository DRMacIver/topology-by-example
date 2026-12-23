---
name: The Kolmogorov quotient of a strongly 2-homogeneous space is strongly 2-homogeneous
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.strongly-2-homogeneous, result.strongly-2-homogeneous]
status: lean
lean: TopologyByExample.QuotientHomogeneity.strongly_two
---
## Statement

If $X$ is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md),
then its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is strongly 2-homogeneous.

## Proof

Lift two ordered pairs of distinct classes to ordered pairs of
representatives. The representatives within each pair are distinct.
A homeomorphism carrying the first pair to the second
[descends](kolmogorov-quotient-homogeneous.md) to a homeomorphism
carrying the first ordered pair of classes to the second. $\blacksquare$
