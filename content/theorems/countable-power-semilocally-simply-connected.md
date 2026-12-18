---
name: Semilocally simply connected countable powers
kind: transfer
operator: countable-power
clauses:
  - [~result.semilocally-simply-connected, arg1.finite-fundamental-group]
  - [~result.semilocally-simply-connected, arg1.torsion-free-fundamental-group]
  - [~arg1.finite-fundamental-group, ~arg1.torsion-free-fundamental-group, result.semilocally-simply-connected]
lean_proof: "⟨fun h ↦ (TopologyByExample.LocalHomotopy.semiSimple_piNat_iff.mp h).1, fun h ↦ (TopologyByExample.LocalHomotopy.semiSimple_piNat_iff.mp h).2, fun h g ↦ TopologyByExample.LocalHomotopy.semiSimple_piNat_iff.mpr ⟨h, g⟩⟩"
status: lean
lean: TopologyByExample.LocalHomotopy.semiSimple_piNat_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[semilocally simply connected](../properties/semilocally-simply-connected.md)
if and only if every fundamental group of $X$ is trivial, equivalently
both [finite](../properties/finite-fundamental-group.md) and
[torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

*Suppose the fundamental groups of $X$ are trivial.* Any loop in the
power contracts coordinate by coordinate, fixing the basepoint.
The resulting homotopy is continuous by the definition of the
product topology. The whole power works as a neighbourhood at each point.

*Suppose the power is semilocally simply connected.* For $x\in X$
take a basic neighbourhood of the constant sequence $(x,x,\ldots)$ in
which every loop based at this sequence contracts in the power fixing
its basepoint. This neighbourhood restricts only finitely many coordinates.
Choose an unrestricted coordinate $n$. For any loop in $X$ based at $x$,
run this loop in coordinate $n$ while keeping all other coordinates
constant at $x$. Project a contraction of the resulting loop back onto
coordinate $n$ to contract the original loop.

Finally, every element of a finite group has finite order, so a finite
torsion-free group is trivial. The converse is immediate. $\blacksquare$
