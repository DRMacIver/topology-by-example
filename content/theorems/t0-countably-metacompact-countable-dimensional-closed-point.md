---
name: Closed points in countably metacompact T₀ spaces of countable dimension
kind: implication
hypotheses: [t0, countably-metacompact, countable-dimensional, ~empty-space-property]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_of_countablyMetacompact_countableDimensional
---
## Statement

Every nonempty [$T_0$](../properties/t0.md)
[countably metacompact](../properties/countably-metacompact.md) space
of [countable dimension](../properties/countable-dimensional.md)
has a [closed point](../properties/has-closed-point.md). In fact each
point specialises to a closed point.

## Proof

In a countably metacompact space each singleton closure is countably
compact. Indeed, extend a countable open cover of $\overline{\{x\}}$
by its open complement, using ambient open sets. Take a point-finite
open refinement. Every member meeting $\overline{\{x\}}$ contains $x$,
so finitely many original sets suffice.

In a $T_0$ space of countable dimension every chain in the specialisation
order is countable. Each zero-dimensional layer has a clopen base and is
$T_0$, hence $T_1$. It can meet the chain in at most one point.

Inside $\overline{\{x\}}$, the singleton closures of points of any
nonempty chain are nested closed sets. Countable compactness gives a
point lying in all of them, a common specialisation. Zorn's lemma gives
a point with no proper specialisation in $\overline{\{x\}}$. Since this
set is closed, the point is closed in the whole space. $\blacksquare$
