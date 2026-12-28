---
name: 'Shared extensions that are $\Delta$-spaces'
kind: transfer
operator: shared-extension
clauses:
  - [~result.delta-set-space, arg1.finite]
  - [~arg1.finite, result.delta-set-space]
status: lean
lean: TopologyByExample.SharedExtension.deltaSet_iff
lean_proof: >-
  ⟨TopologyByExample.SharedExtension.deltaSet_iff.mp,
   TopologyByExample.SharedExtension.deltaSet_iff.mpr⟩
---
## Statement

The [shared extension](../operators/shared-extension.md) of $X$ is a
[$\Delta$-space](../properties/delta-set-space.md) if and only if
$X$ is [finite](../properties/finite.md).

## Proof

Every neighbourhood of each original point contains the shared
point $h_0$. Hence $X$ lies in the closure of $\{h_0\}$, which is
[finite in a $\Delta$-space](delta-set-space-finite-closures.md).

For the converse, let $X$ be finite. Any decreasing sequence of sets
with empty intersection eventually misses $X$. Its remaining terms are
open as unions of isolated singletons. Enlarge the finitely many earlier
terms to the whole space. The intersection is still empty.
$\blacksquare$
