---
name: Doubling preserves pseudoradiality
kind: general
concerns: {properties: [pseudoradial]}
status: lean
lean: TopologyByExample.EvaluationGlue.pseudo
---
## Statement

If $Y$ is [pseudoradial](../properties/pseudoradial.md), then
identifying the two copies of each point of any $S\subseteq Y$ in
$Y\sqcup Y$ gives a pseudoradial space.

## Proof

Let $A$ be radially closed in the quotient. Its inverse image under
either inclusion is radially closed, since a convergent transfinite
sequence maps to a transfinite sequence converging to the image of
its limit. Thus the two inverse images are closed by pseudoradiality
of $Y$. This makes $A$ closed by the quotient topology. $\blacksquare$
