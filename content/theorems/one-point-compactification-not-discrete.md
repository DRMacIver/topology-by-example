---
name: The one-point compactification of a non-compact space is not discrete
kind: transfer
operator: one-point-compactification
clauses:
  - [arg1.compact, ~result.discrete]
status: lean
lean: TopologyByExample.not_discreteTopology_onePoint_of_not_compactSpace
lean_proof: "fun h ↦ by_contra fun hc ↦ TopologyByExample.not_discreteTopology_onePoint_of_not_compactSpace hc h"
---
## Statement

If $X$ is not [compact](../properties/compact.md), then its
[one-point compactification](../operators/one-point-compactification.md) $X^*$ is not
[discrete](../properties/discrete.md).

## Proof

If $X^*$ were discrete, the singleton $\{\infty\}$ would be open in $X^*$. By the definition of the
one-point compactification, the complement $X^* \setminus \{\infty\} = X$ would then be compact,
contradicting that $X$ is not compact. $\blacksquare$
