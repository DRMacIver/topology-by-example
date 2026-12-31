---
name: 'Closed compact neighbourhoods in core-compact countably paracompact nodec spaces'
kind: implication
hypotheses: [countably-paracompact, nodec, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.Alpha.relative_nodec
lean_proof: "(@TopologyByExample.Alpha.relative_nodec X t h1 h2).1 h3"
---
## Statement

Every [core-compact](../properties/core-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[nodec](../properties/nodec.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

A nowhere dense subset of any subspace is nowhere dense in the
whole space. Thus countably compact subspaces are nodec, hence
[compact](nodec-countably-compact-imply-compact.md).
Apply the [closed compact neighbourhood test](countably-paracompact-closed-compact-neighbourhood-test.md).
$\blacksquare$
