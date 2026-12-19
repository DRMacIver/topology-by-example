---
name: Compactness for locally relatively compact spaces without closed points with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, locally-relatively-compact, ~has-closed-point]
conclusion: compact
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.compact_of_local_no_closed_point
---
## Statement

Suppose a [locally relatively compact](../properties/locally-relatively-compact.md)
space has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md).
If it has no [closed point](../properties/has-closed-point.md), it is
[compact](../properties/compact.md).

## Proof

Each singleton lies in a closed compact neighbourhood, so its closure
is compact as a closed subset of that neighbourhood.

By the [transposition argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md),
only finitely many points have a distinct topologically indistinguishable
partner. Write $E$ for this finite set. If a singleton closure missed
$E$, it would be a nonempty compact T₀ subspace and would contain a point
closed in the whole space.

Thus every singleton closure meets $E$. Given an open cover, choose
finitely many members covering $E$. Their union meets every singleton
closure and hence contains every point. $\blacksquare$
