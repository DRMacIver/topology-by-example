---
name: Vanishing of first homology in Alexandrov nodec spaces
kind: implication
hypotheses: [alexandrov, nodec, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.finite_pi_of_alexandrov
---
## Statement

An [Alexandrov](../properties/alexandrov.md)
[nodec](../properties/nodec.md) space with
[trivial first homology](../properties/trivial-first-homology.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

The Kolmogorov quotient is
[submaximal](kolmogorov-quotient-alexandrov-nodec-submaximal.md)
and has
[trivial first homology](kolmogorov-quotient-trivial-first-homology.md).
It therefore has
[finite fundamental groups](submaximal-trivial-first-homology-imply-finite-fundamental-group.md).
This conclusion [passes back to the space](kolmogorov-quotient-finite-fundamental-group.md). $\blacksquare$
