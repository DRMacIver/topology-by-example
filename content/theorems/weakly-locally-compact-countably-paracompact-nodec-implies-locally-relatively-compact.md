---
name: 'Closed compact neighbourhoods in weakly locally compact countably paracompact nodec spaces'
kind: implication
hypotheses: [countably-paracompact, nodec, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.Alpha.relative_nodec
lean_proof: "(@TopologyByExample.Alpha.relative_nodec X t h1 h2).2 h3"
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[nodec](../properties/nodec.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every subspace is nodec since its nowhere dense subsets are
nowhere dense in the ambient space. Thus countably compact
subspaces are [compact](nodec-countably-compact-imply-compact.md).
The [closed compact neighbourhood test](countably-paracompact-closed-compact-neighbourhood-test.md)
applies. $\blacksquare$
