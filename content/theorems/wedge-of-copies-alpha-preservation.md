---
name: 'Preserving $\alpha_1,\alpha_2,\alpha_3$ and $\alpha_4$ in wedges of copies'
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.alpha-1, ~arg2.alpha-1, result.alpha-1]
  - [~arg1.t1, ~arg1.alpha-2, ~arg2.alpha-2, result.alpha-2]
  - [~arg1.t1, ~arg1.alpha-3, ~arg2.alpha-3, result.alpha-3]
  - [~arg1.t1, ~arg1.alpha-3, ~arg2.alpha-4, result.alpha-4]
  - [~arg1.t1, ~arg1.alpha-4, ~arg2.alpha-3, result.alpha-4]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Alpha.copies_same
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.Alpha.copies_same (k := .one) (.inl rfl),
   fun h ↦ TopologyByExample.Alpha.copies_same (k := .two) (.inr (.inl rfl)),
   fun h ↦ TopologyByExample.Alpha.copies_same (k := .three) (.inr (.inr rfl)),
   fun h ↦ TopologyByExample.Alpha.copies_three_four,
   fun h ↦ TopologyByExample.Alpha.copies_four_three⟩
---
## Statement

Suppose $X$ is nonempty and [$T_1$](../properties/t1.md).
If both $X$ and $L$ have [$\alpha_1$](../properties/alpha-1.md),
then so does the [wedge of copies](../operators/wedge-of-copies.md)
$X\bowtie L$. The same holds for [$\alpha_2$](../properties/alpha-2.md)
and for [$\alpha_3$](../properties/alpha-3.md).
If one of $X$ and $L$ has $\alpha_3$ and the other has
[$\alpha_4$](../properties/alpha-4.md), the wedge has $\alpha_4$.

## Proof

If $L$ is empty, so is the wedge and the assertions hold vacuously.
Suppose $L$ is nonempty. For the property in question, both $X\times L$ and $X\times L_0$
have that property, where $L_0$ is the underlying set of $L$ with
the indiscrete topology. Indeed, $L_0$ is first countable. Apply the
product theorems for [$\alpha_1$](product-alpha-1.md),
[$\alpha_2$](product-alpha-2.md), [$\alpha_3$](product-alpha-3.md)
and the [mixed case](product-alpha-3-alpha-4.md).

Write $x_0$ for the base point. Off the vertex the wedge is the open
subspace $(X\setminus\{x_0\})\times L$ of $X\times L$. Thus it
inherits the property there. A converging set at any such point
contains only finitely many points outside this subspace, which can
be discarded before amalgamation.

At the vertex choose one representative $(x,l)$ of each point
$[x,l]$ and regard it as a point of $X\times L_0$. A set converges
to the vertex precisely when its representatives converge to the
representative of the vertex. Both tests ask for all but finitely
many first coordinates, counted with their repetitions, to lie in each
neighbourhood of $x_0$. Apply the property in $X\times L_0$ and
pull the amalgamation back along this injective choice of
representatives. $\blacksquare$
