---
name: 'The $T_{1/2}$ axiom in the private co-countable extension'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.t-half, arg1.t1]
  - [~result.t-half, arg2.t-half]
  - [~arg1.t1, ~arg2.t-half, result.t-half]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.tHalf_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.PrivateCocountableExtension.tHalf_iff.mp h).1,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.tHalf_iff.mp h).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.tHalf_iff.mpr ⟨h, k⟩⟩
---
## Statement

Let $X,N$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is [$T_{1/2}$](../properties/t-half.md) if and only if
$X$ is [$T_1$](../properties/t1.md) and $N$ is $T_{1/2}$.

## Proof

No original point is isolated, since each of its neighbourhoods
contains a whole copy of $N$. Its singleton is closed in the extension
exactly when it is closed in $X$, since $X$ is a closed subspace.
In each copy of $N$ both openness and closedness of singletons agree
with those in the extension, since the copy is clopen. $\blacksquare$
