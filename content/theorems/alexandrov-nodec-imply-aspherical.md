---
name: Alexandrov nodec spaces are aspherical
kind: implication
hypotheses: [alexandrov, nodec]
conclusion: aspherical
status: lean
lean: TopologyByExample.NodecSpace.aspherical_of_alexandrov
---
## Statement

Every [Alexandrov](../properties/alexandrov.md)
[nodec](../properties/nodec.md) space is
[aspherical](../properties/aspherical.md).

## Proof

The Kolmogorov quotient is
[submaximal](kolmogorov-quotient-alexandrov-nodec-submaximal.md),
so it is
[aspherical](submaximal-implies-aspherical.md).
The quotient projection
[reflects this property](kolmogorov-quotient-aspherical.md). $\blacksquare$
