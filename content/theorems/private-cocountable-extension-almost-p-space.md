---
name: 'The almost P property in the private co-countable extension'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.almost-p-space, arg2.almost-p-space]
  - [~arg2.almost-p-space, result.almost-p-space]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.almostP_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateCocountableExtension.almostP_iff.mp,
  TopologyByExample.PrivateCocountableExtension.almostP_iff.mpr⟩
---
## Statement

Let $X,N$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is an [almost P-space](../properties/almost-p-space.md)
if and only if $N$ is.

## Proof

Each copy of $N$ is an [open subspace](open-subspace-almost-p-space.md),
so it inherits the almost P property. Conversely, suppose $N$ is an
almost P-space. Every nonempty $G_\delta$ set in the extension meets
some copy. Indeed, a countable intersection of neighbourhoods of
$x\in X$ contains all but countably many copies belonging to $x$.
The trace on a copy it meets is a nonempty $G_\delta$, so contains
a nonempty open set of that copy and hence of the extension. $\blacksquare$
