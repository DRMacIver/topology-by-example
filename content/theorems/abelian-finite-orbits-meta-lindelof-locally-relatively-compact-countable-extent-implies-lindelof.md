---
name: Lindelöfness for meta-Lindelöf locally relatively compact spaces of countable extent with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, meta-lindelof, locally-relatively-compact, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.lindelof_of_meta_local
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md)
[locally relatively compact](../properties/locally-relatively-compact.md)
space of [countable extent](../properties/countable-extent.md) with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

Each singleton lies in a closed compact neighbourhood, so its closure
is compact as a closed subset of that neighbourhood.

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
