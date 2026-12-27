---
name: The fundamental group of an arbitrary product
kind: general
concerns: {properties: [simply-connected, abelian-fundamental-group, torsion-free-fundamental-group]}
status: lean
lean: TopologyByExample.fundamentalGroupPi
---
## Statement

Let $(X_i)_{i\in I}$ be any family of spaces, and choose a point
$x=(x_i)$ of their product. The projections induce an isomorphism
$$
\pi_1\Bigl(\prod_{i\in I}X_i,x\Bigr)
\longrightarrow \prod_{i\in I}\pi_1(X_i,x_i).
$$

## Proof

Coordinatewise projection preserves concatenation and constant loops.
Conversely, represent each class in a tuple by a loop $\gamma_i$
at $x_i$ and take $t\mapsto(\gamma_i(t))_{i\in I}$. This loop is
continuous by the product topology. Changing the representatives
gives a family of based homotopies, which combine into a based
homotopy in the same way. These constructions are inverse on loops
and therefore also inverse on classes. $\blacksquare$
