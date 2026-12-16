---
name: An H-space structure from a focal point
kind: implication
hypotheses: [has-focal-point]
conclusion: h-space
status: lean
lean: TopologyByExample.HasFocalPoint.hSpace
---
## Statement

Every space with a [focal point](../properties/has-focal-point.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

With $p$ a focal point, use $p$ as the unit and take the
multiplication to be constantly $p$. The homotopy from either
translation by $p$ to the identity is given by $H(0,x)=p$ and $H(t,x)=x$ for $t>0$.
It fixes $p$ throughout. It is continuous since the preimage of a proper open set $U$ is $(0,1]\times U$. $\blacksquare$
