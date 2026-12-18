---
name: Paths in a shared extension
kind: transfer
operator: shared-extension
clauses:
  - [result.path-connected]
conditions: [arg1.nonempty]
status: lean
lean: instance
---
## Statement

The [shared extension](../operators/shared-extension.md) of a nonempty
space is path connected.

## Proof

For any nonempty $A\subseteq X$ the set $E(A)$ is path connected.
Each $x\in A$ is joined to its leaf and to each shared point by a path
taking value $x$ at time zero and the added point at every positive
time. Continuity follows because every neighbourhood of $x$ contains
the added point. All the original points can thus be joined through
$h_0$. Take $A=X$. $\blacksquare$
