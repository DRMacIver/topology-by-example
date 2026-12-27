---
name: 'The countable chain condition for a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.countable-chain-condition, arg1.countable]
  - [~arg1.countable, result.countable-chain-condition]
status: lean
lean: TopologyByExample.DiscreteTailExtension.ccc_iff
lean_proof: >-
  ⟨TopologyByExample.DiscreteTailExtension.ccc_iff.mp,
  TopologyByExample.DiscreteTailExtension.ccc_iff.mpr⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ satisfies the [countable chain condition](../properties/countable-chain-condition.md)
if and only if $X$ is [countable](../properties/countable.md).

## Proof

The open singletons in one row give a disjoint family of size $|X|$.
Conversely, if $X$ is countable the
[whole extension is countable](discrete-tail-extension-countable.md),
so a disjoint family of nonempty open sets is countable. $\blacksquare$
