---
name: Invariance of countable separation at closed points of the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.quotient_iff
---
## Statement

A space has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The Kolmogorov quotient is $T_0$, so its own Kolmogorov quotient is
canonically homeomorphic to it. Thus the two separation conditions
concern the same closed points and closed discrete sets. $\blacksquare$
