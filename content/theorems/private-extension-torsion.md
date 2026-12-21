---
name: Torsion homeomorphism groups of private extensions
kind: transfer
operator: private-extension
clauses:
  - [~arg1.t0, ~arg1.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.PrivateExtension.torsion
lean_proof: "fun _ _ ↦ TopologyByExample.PrivateExtension.torsion"
---
## Statement

If $X$ is [T₀](../properties/t0.md) with
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md),
the homeomorphism group of its [private extension](../operators/private-extension.md)
is torsion.

## Proof

A homeomorphism $h$ of the extension preserves the original points,
since these are precisely the nonisolated points. Its restriction has
a positive period $n$. Thus $g=h^n$ fixes all original points.

Each leaf over $x$ specialises to $x$. Its image under $g$ is a leaf
over some $y$, and projecting shows that $y$ specialises to $x$.
Applying the same argument to $g^{-1}$ gives the converse, so
$y=x$. Therefore $g$ acts on each pair of leaves by a permutation
and $h^{2n}$ is the identity. $\blacksquare$
