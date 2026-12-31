---
name: 'Testing the $\alpha$-properties on closed separable subspaces'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, separable]
status: lean
lean: TopologyByExample.Alpha.closed_separable_iff
---
## Statement

For each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md), a space has the property
if and only if every closed [separable](../properties/separable.md)
subspace has it.

## Proof

*From subspaces to the whole space.* For a sequence of countably
infinite sets $S_n$ converging to $p$, take
$C=\overline{\{p\}\cup\bigcup_n S_n}$. This closed subspace has a
countable dense set. The $S_n$ converge to $p$ in $C$, with
disjointness preserved when required. The selection in $C$ also
converges in the ambient space.

*From the whole space to subspaces.* The property passes to any
subspace. Given inputs there, take a selection in the ambient
space. It lies in the union of the inputs, so it belongs to the
subspace and converges there to the same point. $\blacksquare$
