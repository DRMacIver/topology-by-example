---
name: Every σ-discrete KC space is strongly KC
kind: implication
hypotheses: [sigma-discrete, kc-space]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.stronglyKC
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md) [KC](../properties/kc-space.md)
space is [strongly KC](../properties/strongly-kc.md).

## Proof

Intersect a countable cover by discrete subspaces with a countably
compact subspace $K$. Each intersection is discrete, so $K$ is
σ-discrete. Hence $K$ is
[compact](countably-compact-sigma-discrete-imply-compact.md),
and the KC property makes it closed. $\blacksquare$
