---
name: 'Closed compact neighbourhoods in weakly locally compact countably paracompact $\Delta$-spaces'
kind: implication
hypotheses: [countably-paracompact, delta-set-space, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.Alpha.relative_delta
lean_proof: "(@TopologyByExample.Alpha.relative_delta X t h1 h2).2 h3"
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[$\Delta$-space](../properties/delta-set-space.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Restricting the open expansions shows that every countably
compact subspace is a $\Delta$-space and therefore
[compact](countably-compact-delta-set-space-imply-compact.md).
The [closed compact neighbourhood test](countably-paracompact-closed-compact-neighbourhood-test.md)
applies. $\blacksquare$
