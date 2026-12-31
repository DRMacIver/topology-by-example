---
name: 'Closed compact neighbourhoods in core-compact countably paracompact $\sigma$-discrete spaces'
kind: implication
hypotheses: [countably-paracompact, sigma-discrete, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.Alpha.relative_sigma
lean_proof: "(@TopologyByExample.Alpha.relative_sigma X t h1 h2).1 h3"
---
## Statement

Every [core-compact](../properties/core-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every subspace is $\sigma$-discrete by intersecting it with the
discrete layers. Thus countably compact subsets are
[compact](countably-compact-sigma-discrete-imply-compact.md).
Apply the [closed compact neighbourhood test](countably-paracompact-closed-compact-neighbourhood-test.md).
$\blacksquare$
