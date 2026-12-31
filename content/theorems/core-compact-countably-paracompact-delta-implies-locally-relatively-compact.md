---
name: 'Closed compact neighbourhoods in core-compact countably paracompact $\Delta$-spaces'
kind: implication
hypotheses: [countably-paracompact, delta-set-space, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.Alpha.relative_delta
lean_proof: "(@TopologyByExample.Alpha.relative_delta X t h1 h2).1 h3"
---
## Statement

Every [core-compact](../properties/core-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[$\Delta$-space](../properties/delta-set-space.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The $\Delta$ property is inherited by subspaces by restricting
the open expansions. Hence countably compact subsets are
[compact](countably-compact-delta-set-space-imply-compact.md).
Apply the [closed compact neighbourhood test](countably-paracompact-closed-compact-neighbourhood-test.md).
$\blacksquare$
