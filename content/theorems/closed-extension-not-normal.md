---
name: The closed extension of a T₁ space with at least two points is not normal
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.t1, ~result.normal]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.ClosedExtension.not_normalSpace
lean_proof: "fun _ ↦ TopologyByExample.ClosedExtension.not_normalSpace"
---
## Statement

If $X$ is [T₁](../properties/t1.md) and has at least two points, then $X^+$ is
not [normal](../properties/normal.md).

## Proof

Choose distinct points $x, y \in X$. The sets $\{x\}$ and $\{y\}$ are closed in
$X$, and $X$ is closed in $X^+$, by the theorem that
[a space is a closed subspace of its closed extension](closed-extension-closed-subspace.md),
so they are disjoint closed sets of $X^+$. Every open set containing one of them
is nonempty, so it contains $p$. So they have no disjoint open neighbourhoods.
$\blacksquare$

The condition on the number of points is needed: the closed extension of a
one-point space $\{x\}$ is the space $\{x, p\}$ whose open sets are $\emptyset$,
$\{p\}$ and $\{x, p\}$, and it is normal, since every nonempty closed set of it
contains $x$.
