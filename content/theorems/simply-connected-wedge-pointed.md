---
name: Simple connectivity of a wedge
kind: general
concerns:
  operators: [wedge]
  properties: [t1, simply-connected, contractible]
status: lean
lean: TopologyByExample.WedgeAt.simplyConnected_of_summands
---
## Statement

Form the wedge $X\vee Y$ of two [simply connected](../properties/simply-connected.md)
[T₁ spaces](../properties/t1.md) at points $x\in X$ and $y\in Y$.
If each of these points has an open neighbourhood that contracts
to it while keeping it fixed, the wedge is simply connected.

## Proof

Let $A,B$ be such neighbourhoods of $x,y$, respectively.
The open sets $X\vee B$ and $A\vee Y$ cover the wedge.
Extending the contractions by the identity gives deformation
retractions onto $X$ and $Y$, respectively. The homotopies are
continuous by pasting on the closed summands, which meet only at
the fixed point. The same pasting contracts the intersection
$A\vee B$. The [Seifert–van Kampen theorem](seifert-van-kampen.md) gives the result. $\blacksquare$
