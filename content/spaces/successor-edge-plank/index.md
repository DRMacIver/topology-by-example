---
name: Ordinal plank with a successor edge
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SuccessorEdgePlank.Space
  module: TopologyByExample.Spaces.SuccessorEdgePlank
forms:
  subject: the ordinal plank with a successor edge
---
## Definition

Write $\Omega=\omega_1$ for the
[first uncountable ordinal](../omega-one/index.md).
In the product of the order topologies on $[0,\Omega)$ and
[$[0,\Omega]$](../omega-one-plus-one/index.md), take the subspace
$$
X=\big([0,\Omega)\times[0,\Omega)\big)
  \cup\{(\alpha+1,\Omega):\alpha<\Omega\}.
$$
Thus the top edge consists of the points above successor ordinals.

## Description

The plank is [locally compact](locally-compact.md),
[Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md)
and [scattered](scattered.md). The dense ordinal square
witnesses [countable pracompactness](countably-pracompact.md),
[compact-boundedness](compact-bounded.md) and
[selective sequential pseudocompactness](selectively-sequentially-pseudocompact.md).
The top edge prevents [star-Lindelöfness](star-lindelof.md).
