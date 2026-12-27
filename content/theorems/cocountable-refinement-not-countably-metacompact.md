---
name: 'Failure of countable metacompactness in cocountable refinements'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.separable, ~arg1.connected, ~result.countably-metacompact]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.CocountableRefinement.not_countablyMetacompactSpace
lean_proof: >-
  fun hb ht hs hx ↦ TopologyByExample.CocountableRefinement.not_countablyMetacompactSpace
---
## Statement

Let $X$ be nontrivial, [Baire](../properties/baire.md),
[$T_1$](../properties/t1.md), [separable](../properties/separable.md)
and [connected](../properties/connected.md). Its
[cocountable refinement](../operators/cocountable-refinement.md)
is not [countably metacompact](../properties/countably-metacompact.md).

## Proof

There are no isolated points since a singleton cannot be clopen.
Take a countable dense set $D$ in $X$. It is infinite, since no
nonempty open set can be finite. Use the countable refined open
cover consisting of $X\setminus (D\setminus\{d\})$ for $d\in D$.

From any open refinement covering the space, choose one member
$V_d$ containing each $d$. These are all distinct since no cover
member contains two points of $D$. Choose basic neighbourhoods
$d\in U_d\setminus C_d\subseteq V_d$. Enumerate $D$ without repetition.
The union of the original open sets $U_d$ over any tail is dense in
$X$, since removing finitely many points from $D$ leaves it dense.

Intersect all these dense open unions and the dense open complements
of the countably many points in the sets $C_d$. By the Baire property
some point belongs to this intersection. It lies in infinitely many
$V_d$, so the refinement is not point-finite. $\blacksquare$
