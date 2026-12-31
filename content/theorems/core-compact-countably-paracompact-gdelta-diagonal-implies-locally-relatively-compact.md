---
name: 'Closed compact neighbourhoods in core-compact countably paracompact spaces with a $G_\delta$-diagonal'
kind: implication
hypotheses: [countably-paracompact, gdelta-diagonal, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.Alpha.relative_diagonal
lean_proof: "(@TopologyByExample.Alpha.relative_diagonal X t h1 h2).1 h3"
---
## Statement

Every [core-compact](../properties/core-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
space with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every subspace $F$ inherits a $G_\delta$-diagonal by restricting the
open sets to $F\times F$. Hence countably compact subspaces are
[compact](countably-compact-gdelta-diagonal-implies-compact.md).
Apply the [closed compact neighbourhood test](countably-paracompact-closed-compact-neighbourhood-test.md).
$\blacksquare$
