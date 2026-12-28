---
name: 'Resolvability in the private co-countable extension'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.resolvable, arg2.resolvable]
  - [~arg2.resolvable, result.resolvable]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.resolvable_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateCocountableExtension.resolvable_iff.mp,
  TopologyByExample.PrivateCocountableExtension.resolvable_iff.mpr⟩
---
## Statement

Let $X,N$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is [resolvable](../properties/resolvable.md) if and only if $N$ is.

## Proof

Restrict two disjoint dense sets to a copy of $N$. This gives
disjoint dense sets there because the copy is open. Conversely take
disjoint dense sets $A,B$ of $N$ and unite the copies of $A$ and
the copies of $B$ separately. The two resulting sets are disjoint.
They are dense because every nonempty open set meets some copy of $N$
in a nonempty open set. $\blacksquare$
