---
name: 'Density of isolated points in the private co-countable extension'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.dense-isolated-points, arg2.dense-isolated-points]
  - [~arg2.dense-isolated-points, result.dense-isolated-points]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.denseIsolated_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateCocountableExtension.denseIsolated_iff.mp,
  TopologyByExample.PrivateCocountableExtension.denseIsolated_iff.mpr⟩
---
## Statement

Let $X,N$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ has a [dense set of isolated points](../properties/dense-isolated-points.md)
if and only if $N$ does.

## Proof

The copies of $N$ are open and their union is dense, since every
neighbourhood of an original point contains a whole copy. A point of
a copy is isolated there exactly when it is isolated in the extension.
Thus the isolated points are dense in the extension if and only if
they are dense in every copy. $\blacksquare$
