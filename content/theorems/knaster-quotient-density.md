---
name: 'Separability and cellularity of quotient fans'
kind: transfer
operator: knaster-quotient
clauses:
  - [~arg1.separable, result.separable]
  - [~result.separable, arg1.separable]
  - [~arg1.countable-chain-condition, result.countable-chain-condition]
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
status: lean
lean: TopologyByExample.KnasterQuotient.chains
lean_proof: "⟨TopologyByExample.KnasterQuotient.separable.mp, TopologyByExample.KnasterQuotient.separable.mpr, TopologyByExample.KnasterQuotient.chains.mp, TopologyByExample.KnasterQuotient.chains.mpr⟩"
---
## Statement

The [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md) is separable exactly when $X$ is separable.
It satisfies the countable chain condition exactly when $X$ does.

## Proof

The product with the separable fan preserves both properties. For the
chain condition, each nonempty open set meets a slice at one of countably
many points of a dense subset of the fan, and each slice meets only
countably many members of any disjoint family of open sets.
Both properties pass to continuous images, hence to the quotient.
For the converse they pass to the open punctured product, which projects
continuously onto $X$. $\blacksquare$
