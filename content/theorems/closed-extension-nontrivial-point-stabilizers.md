---
name: Point stabilizers of closed extensions
kind: transfer
operator: closed-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.nontrivial-point-stabilizers, result.nontrivial-point-stabilizers]
  - [~result.nontrivial-point-stabilizers, arg1.nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.HomeoGroups.closedExtension_stabilizers_iff
lean_proof: >-
  ⟨TopologyByExample.HomeoGroups.closedExtension_stabilizers_iff.2,
  TopologyByExample.HomeoGroups.closedExtension_stabilizers_iff.1⟩
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ of a nonempty space $X$ has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md) if and only if $X$ does.

## Proof

The added point $p$ is the only point whose singleton is open and dense, so every homeomorphism of $X^+$ fixes $p$.
Restriction to $X$ is a bijection from the homeomorphisms of $X^+$ to those of $X$, and only the identity
restricts to the identity.

*If $X$ has nontrivial point stabilizers.* For $x\in X$ a homeomorphism of $X$ other than the
identity fixing $x$ extends to $X^+$ and still fixes $x$. Since $X$ is nonempty it has some homeomorphism
other than the identity, and its extension fixes $p$.

*If $X^+$ has nontrivial point stabilizers.* Given $x\in X$, restrict to $X$ a homeomorphism of $X^+$ other than the identity
which fixes $x$. $\blacksquare$
