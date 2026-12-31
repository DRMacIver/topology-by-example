---
name: 'Sequentiality of $\sigma$-discrete KC $k_1$-spaces'
kind: implication
hypotheses: [k1-space, kc-space, sigma-discrete]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRefinements.sequential_layers
lean_proof: >-
  @TopologyByExample.CompactRefinements.sequential_layers X t h1 h2 h3
---
## Statement

If a [KC](../properties/kc-space.md)
[$k_1$-space](../properties/k1-space.md) is [$\sigma$-discrete](../properties/sigma-discrete.md),
then it is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. For each compact subspace $C$,
the [compact trace theorem](compact-clusters-intersection.md) makes
$A\cap C$ compact. By the KC condition it is closed in the whole space,
and hence in $C$. The $k_1$ condition now makes $A$ closed.
$\blacksquare$
