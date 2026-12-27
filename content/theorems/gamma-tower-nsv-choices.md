---
name: 'Two least towers with different initial separation properties'
kind: general
concerns:
  properties: [completely-normal]
axioms: [martins-axiom-aleph-one, nsv-tower]
status: lean
lean: TopologyByExample.GammaTowers.tower_choices
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md)
and the [NSV ccc tower principle](../axioms/nsv-tower.md).
For one tower of least length the
[initial Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-initial/index.md)
is completely normal. For another tower of least length
it fails complete normality.

## Proof

By [Martin’s axiom](martins-axiom-aleph-one-implies-not-tower-number-aleph-one.md)
we have $\mathfrak t>\aleph_1$. Thus
[every chain is realisable](../families/gamma-towers/results/realisable.md)
as the shifted complements of a tower of least length.

*The completely normal choice.* Use the chain $A$ in the
[Nyikos–Soukup–Veličković compactification](../spaces/nsv-gamma-n-compact/index.md).
Removing the compactifying point gives precisely $X(A)$.
Indeed the initial segments have compact open lifts
$[0,i]\cup A_i$, so [reconstruction](gamma-tower-reconstruction.md)
preserves these traces. The compactification is
[completely normal](../spaces/nsv-gamma-n-compact/completely-normal.md),
and [complete normality passes to subspaces](subspace-completely-normal.md).
The [separator criterion](../families/gamma-towers/results/separation.md)
therefore holds for $A$.

*The other choice.* Use the
[sparse coloured chain](gamma-tower-sparse-construction.md).
It has a nonnormal successor subspace, which
[rules out complete normality](../families/gamma-towers/results/successor-test.md).
In both cases the [initial part](gamma-tower-initial.md)
has exactly the specified traces. $\blacksquare$
