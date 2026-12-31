---
name: 'The one-point compactification of a weakly locally compact hereditarily realcompact space is hereditarily realcompact'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.hereditarily-realcompact, ~arg1.weakly-locally-compact, result.hereditarily-realcompact]
  - [~result.hereditarily-realcompact, arg1.hereditarily-realcompact]
status: lean
lean: TopologyByExample.Alpha.hereditary_realcompact_onePoint
lean_proof: >-
  ⟨fun h k ↦ @TopologyByExample.Alpha.hereditary_realcompact_onePoint X t h k,
  fun _ ↦ TopologyByExample.hereditaryRealcompact_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding⟩
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ of a [weakly locally compact](../properties/weakly-locally-compact.md)
[hereditarily realcompact](../properties/hereditarily-realcompact.md)
space is hereditarily realcompact. Hereditary realcompactness passes
from $X^*$ to $X$ for every space $X$.

## Proof

*If $X$ is hereditarily realcompact and weakly locally compact.*
The space $X$ is [realcompact](hereditarily-realcompact-implies-realcompact.md)
and hence [Hausdorff](realcompact-implies-hausdorff.md), so $X^*$
is [Hausdorff](one-point-compactification-t2.md) and
[compact](one-point-compactification-compact.md). In particular
each $A\subseteq X^*$ is Tychonoff in its subspace topology.
The open subspace $A\cap X$ is realcompact and misses at most
one point of $A$. Thus $A$ is
[realcompact](realcompact-one-extension.md).

*If $X^*$ is hereditarily realcompact.* Its subspace $X$ inherits
hereditary realcompactness by definition.
$\blacksquare$

Weak local compactness is also necessary since hereditary realcompactness
of $X^*$ makes it Hausdorff and therefore makes $X$
[weakly locally compact](one-point-compactification-t2.md).
