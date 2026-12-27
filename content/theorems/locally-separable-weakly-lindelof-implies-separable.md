---
name: "Local separability in weakly Lindelöf spaces"
kind: implication
hypotheses: [locally-separable, weakly-lindelof]
conclusion: separable
status: lean
lean: TopologyByExample.LocallySeparableSpace.separable
---
## Statement

If $X$ is [locally separable](../properties/locally-separable.md) and is [weakly Lindelöf](../properties/weakly-lindelof.md), then $X$ is [separable](../properties/separable.md).

## Proof

The weak Lindelöf degree is $\aleph_0$. By the [bound for density](locally-separable-density.md),
$X$ has a countable dense subset. $\blacksquare$
