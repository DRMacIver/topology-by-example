---
name: 'Failure of pointwise countable type in private co-countable extensions'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.pointwise-countable-type]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.not_pointwiseCountableType
---
## Statement

For nonempty spaces $X$ and $N$, the [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ fails to have [pointwise countable type](../properties/pointwise-countable-type.md).

## Proof

Choose $x\in X$. Every compact set containing $x$
[has uncountable character](private-cocountable-extension-compact-character-base.md). $\blacksquare$
