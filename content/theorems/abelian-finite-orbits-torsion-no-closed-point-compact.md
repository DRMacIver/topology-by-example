---
name: Compactness without closed points under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, torsion-homeomorphism-group, ~has-closed-point]
conclusion: compact
status: lean
lean: TopologyByExample.OrbitMinima.compact_of_no_closed_point
---
## Statement

A space $X$ with an
[abelian](../properties/abelian-homeomorphism-group.md)
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [compact](../properties/compact.md) if it has
[no closed point](../properties/has-closed-point.md).

## Proof

By the [transposition argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md),
the set $E$ of points with a distinct topologically indistinguishable
partner is finite. Each $x\in X$ has a
[minimal specialisation](torsion-finite-orbits-minimal-specialisation.md) $y$.
The points of $\overline{\{y\}}$ are indistinguishable, so either $y$ is
closed or $y\in E$. Thus every singleton closure meets $E$.

From any open cover choose finitely many members covering $E$.
Their union meets every singleton closure and hence contains every
point of $X$. $\blacksquare$
