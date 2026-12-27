---
name: 'Countable extent of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.countable-extent, arg1.countable]
  - [~arg1.countable, result.countable-extent]
status: lean
lean: TopologyByExample.DiscreteTailExtension.countableExtent_iff
lean_proof: >-
  ⟨TopologyByExample.DiscreteTailExtension.countableExtent_iff.mp,
  TopologyByExample.DiscreteTailExtension.countableExtent_iff.mpr⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ has [countable extent](../properties/countable-extent.md)
if and only if $X$ is [countable](../properties/countable.md).

## Proof

A single row is a closed discrete subspace with the cardinality of $X$,
so it [must be countable](uncountable-closed-discrete-obstructs-countable-extent.md)
under the stated bound on extent. Conversely, when $X$ is countable
the [whole extension is countable](discrete-tail-extension-countable.md). $\blacksquare$
