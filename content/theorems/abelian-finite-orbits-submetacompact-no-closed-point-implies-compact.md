---
name: Compactness for submetacompact spaces without closed points with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, submetacompact, ~has-closed-point]
conclusion: compact
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.compact_of_submetacompact_no_closed_point
---
## Statement

Suppose a [submetacompact](../properties/submetacompact.md)
space has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md).
If it has no [closed point](../properties/has-closed-point.md), it is
[compact](../properties/compact.md).

## Proof

For each $x$, the closure of $\{x\}$ is compact. To a cover of this closure
by ambient open sets add its complement and take an open refinement finite
at $x$. The finitely many members containing $x$ cover the closure,
since every open set meeting it contains $x$.

By the [transposition argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md),
only finitely many points have a distinct topologically indistinguishable
partner. Write $E$ for this finite set. If a singleton closure missed
$E$, it would be a nonempty compact T₀ subspace and would contain a point
closed in the whole space.

Thus every singleton closure meets $E$. Given an open cover, choose
finitely many members covering $E$. Their union meets every singleton
closure and hence contains every point. $\blacksquare$
