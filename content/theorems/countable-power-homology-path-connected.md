---
name: Finite generation in degree zero of a countable power forces path connectedness
kind: transfer
operator: countable-power
clauses:
  - [~result.finitely-generated-homology, arg1.path-connected]
  - [~result.euler-characteristic-zero, arg1.path-connected]
lean_proof: "⟨TopologyByExample.CWComplexes.piNat_fgHomology_path, TopologyByExample.CWComplexes.piNat_euler_path⟩"
status: lean
lean: TopologyByExample.CWComplexes.piNat_fgHomology_path
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [finitely generated total homology](../properties/finitely-generated-homology.md)
or [vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
then $X$ is [path connected](../properties/path-connected.md).

## Proof

Either hypothesis makes the degree-zero homology of the power finitely
generated over $\mathbb Z$ or $\mathbb Q$, respectively. This module
is free on the path components, so there are only finitely many of them.

Given $a,b\in X$, take for each $n$ the sequence with value $a$ at $n$
and $b$ everywhere else. Two sequences at different indices must lie
in the same path component. Projecting a path between them to the first
of those indices gives a path from $a$ to $b$. $\blacksquare$
