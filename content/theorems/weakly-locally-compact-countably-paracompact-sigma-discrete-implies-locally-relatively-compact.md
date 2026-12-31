---
name: 'Closed compact neighbourhoods in weakly locally compact countably paracompact $\sigma$-discrete spaces'
kind: implication
hypotheses: [countably-paracompact, sigma-discrete, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.Alpha.relative_sigma
lean_proof: "(@TopologyByExample.Alpha.relative_sigma X t h1 h2).2 h3"
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Intersect the discrete layers with a countably compact subspace.
This subspace is again $\sigma$-discrete, hence
[compact](countably-compact-sigma-discrete-imply-compact.md).
Apply the [closed compact neighbourhood test](countably-paracompact-closed-compact-neighbourhood-test.md).
$\blacksquare$
