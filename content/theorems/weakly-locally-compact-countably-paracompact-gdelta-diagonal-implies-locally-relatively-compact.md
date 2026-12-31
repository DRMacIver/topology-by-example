---
name: 'Closed compact neighbourhoods in weakly locally compact countably paracompact spaces with a $G_\delta$-diagonal'
kind: implication
hypotheses: [countably-paracompact, gdelta-diagonal, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.Alpha.relative_diagonal
lean_proof: "(@TopologyByExample.Alpha.relative_diagonal X t h1 h2).2 h3"
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
space with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

A countably compact subspace $F$ has a $G_\delta$-diagonal by
restriction to $F\times F$, so it is
[compact](countably-compact-gdelta-diagonal-implies-compact.md).
Apply the [closed compact neighbourhood test](countably-paracompact-closed-compact-neighbourhood-test.md).
$\blacksquare$
