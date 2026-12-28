---
name: Countably compact nodec spaces are compact
kind: implication
hypotheses: [countably-compact, nodec]
conclusion: compact
status: lean
lean: TopologyByExample.NodecSpace.compact
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[nodec](../properties/nodec.md) space is [compact](../properties/compact.md).

## Proof

The Kolmogorov quotient is [countably compact](kolmogorov-quotient-countably-compact.md)
and [nodec](kolmogorov-quotient-nodec.md). Being $T_0$, it is a
[D-space in the sense of van Douwen](nodec-t0-imply-van-douwen-d-space.md).
It is also [limit point compact](countably-compact-implies-limit-point-compact.md)
and therefore [compact](van-douwen-d-space-limit-point-compact-implies-compact.md).
Compactness [passes back to the original space](kolmogorov-quotient-compact.md).
$\blacksquare$
