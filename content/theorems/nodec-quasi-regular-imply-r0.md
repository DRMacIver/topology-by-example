---
name: Quasi-regular nodec spaces are R₀
kind: implication
hypotheses: [nodec, quasi-regular]
conclusion: r0
status: lean
lean: TopologyByExample.NodecSpace.r0_of_quasiRegular
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md)
[nodec](../properties/nodec.md) space is
[$R_0$](../properties/r0.md).

## Proof

A singleton closure is irreducible, since any open set meeting it
contains the original point. Thus if $y\in\overline{\{x\}}$,
then $y$ is [generic](nodec-quasi-regular-irreducible.md)
for $\overline{\{x\}}$ too, so $x\in\overline{\{y\}}$. $\blacksquare$
