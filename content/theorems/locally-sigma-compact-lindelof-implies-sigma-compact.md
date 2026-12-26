---
name: "Local σ-compactness in Lindelöf spaces"
kind: implication
hypotheses: [locally-sigma-compact, lindelof]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.LocallySigmaCompactSpace.sigmaCompact
---
## Statement

If $X$ is [locally σ-compact](../properties/locally-sigma-compact.md) and is [Lindelöf](../properties/lindelof.md), then $X$ is [σ-compact](../properties/sigma-compact.md).

## Proof

The Lindelöf degree is $\aleph_0$. By the [bound for compact covering number](locally-sigma-compact-compact-covering-number.md),
$X$ is covered by countably many compact subsets. $\blacksquare$
