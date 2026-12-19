---
name: Lindelöfness for countably metacompact meta-Lindelöf spaces of countable extent with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, meta-lindelof, countably-metacompact, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.lindelof_of_meta_countablyMetacompact
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md)
space of [countable extent](../properties/countable-extent.md) with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

The [point closure argument](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
shows that singleton closures are compact. Countable metacompactness
makes them countably compact, and a point-countable open refinement
restricts to a countable cover of each singleton closure. Neither step
requires a separation axiom.

By the [transposition argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md), the
set $E$ of points having a distinct topologically indistinguishable
partner is finite. Each singleton closure either meets $E$ or is a
nonempty compact T₀ subspace and contains a closed point. Thus an open
family covering $E$ and all closed points covers the whole space.

Take a point-countable open refinement of the given cover. As in the
[closed point selection argument](t0-meta-lindelof-countably-metacompact-countable-extent-implies-lindelof.md),
choose a maximal set of closed points meeting each member of the refinement
at most once. It has no accumulation point and is therefore countable.
The members meeting it cover all closed points by maximality and are
countably many. Add finitely many members covering $E$ and pass back to
the original cover. $\blacksquare$
