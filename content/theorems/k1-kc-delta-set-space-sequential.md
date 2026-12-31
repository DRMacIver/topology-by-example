---
name: 'Sequentiality of KC $k_1$-spaces with the $\Delta$ property'
kind: implication
hypotheses: [k1-space, kc-space, delta-set-space]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRefinements.sequential_delta
lean_proof: >-
  @TopologyByExample.CompactRefinements.sequential_delta X t h1 h2 h3
---
## Statement

If a [KC](../properties/kc-space.md)
[$k_1$-space](../properties/k1-space.md) is [a $\Delta$-space](../properties/delta-set-space.md),
then it is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. For each compact subspace $C$,
the [compact trace theorem](compact-clusters-intersection.md) makes
$A\cap C$ compact. By the KC condition it is closed in the whole space,
and hence in $C$. The $k_1$ condition now makes $A$ closed.
$\blacksquare$
