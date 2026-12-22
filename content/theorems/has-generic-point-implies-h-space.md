---
name: An H-space structure from a generic point
kind: implication
hypotheses: [has-generic-point]
conclusion: h-space
status: lean
lean: TopologyByExample.HasGenericPoint.hSpace
---
## Statement

Every space with a [generic point](../properties/has-generic-point.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

With $p$ a generic point, use $p$ as the unit and take the
multiplication to be constantly $p$. The homotopy from either
translation by $p$ to the identity is given by $H(1,x)=x$ and $H(t,x)=p$ for $t<1$.
It fixes $p$ throughout. It is continuous since the preimage of a nonempty open set $U$ is $([0,1)\times X)\cup([0,1]\times U)$. $\blacksquare$
