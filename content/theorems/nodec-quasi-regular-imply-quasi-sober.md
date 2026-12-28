---
name: Quasi-regular nodec spaces are quasi-sober
kind: implication
hypotheses: [nodec, quasi-regular]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.NodecSpace.quasiSober_of_quasiRegular
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md)
[nodec](../properties/nodec.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Take any point of a nonempty irreducible closed set. It is
[generic for that set](nodec-quasi-regular-irreducible.md). $\blacksquare$
