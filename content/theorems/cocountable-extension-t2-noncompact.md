---
name: Co-countable extensions of noncompact spaces are not Hausdorff
kind: transfer
operator: cocountable-extension
conditions: [arg2.nonempty]
clauses:
  - [~result.t2, arg1.compact]
status: lean
lean: TopologyByExample.CocountableExtension.compactSpace_of_t2Space
---
## Statement

If $N$ is nonempty and the [co-countable extension](../operators/cocountable-extension.md) $C(X,N)$ is
[Hausdorff](../properties/t2.md), then $X$ is [compact](../properties/compact.md).

## Proof

If $X$ is not compact, then it has two points, and the extension [is not Hausdorff](cocountable-extension-t2.md).
$\blacksquare$
