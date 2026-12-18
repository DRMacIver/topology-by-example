---
name: Lindelöfness for submetacompact spaces of countable extent with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, submetacompact, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.lindelof_of_submetacompact
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
space of [countable extent](../properties/countable-extent.md) with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

For each $x$, the closure of $\{x\}$ is compact. To a cover of this closure
by ambient open sets add its complement and take an open refinement finite
at $x$. The finitely many members containing $x$ cover the closure,
since every open set meeting it contains $x$.

By the [transposition argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md), the
set $E$ of points having a distinct topologically indistinguishable
partner is finite. Each singleton closure either meets $E$ or is a
nonempty compact T₀ subspace and contains a closed point. Thus an open
family covering $E$ and all closed points covers the whole space.

Take a sequence of open refinements witnessing submetacompactness.
The [closed point selection argument](t0-submetacompact-countable-extent-implies-lindelof.md)
covers all closed points with countably many members of the original
cover. Indeed, at each stage choose a maximal set of closed points of
finite multiplicity meeting each member of the refinement at most once.
This set has no accumulation point, so is countable. The members meeting
it cover all closed points of finite multiplicity at that stage. Finally
add finitely many members covering $E$. $\blacksquare$
