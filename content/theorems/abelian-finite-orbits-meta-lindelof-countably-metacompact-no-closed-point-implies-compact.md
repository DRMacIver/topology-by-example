---
name: Compactness for countably metacompact meta-Lindelöf spaces without closed points with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, meta-lindelof, countably-metacompact, ~has-closed-point]
conclusion: compact
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.compact_of_meta_countablyMetacompact_no_closed_point
---
## Statement

Suppose a [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md)
space has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md).
If it has no [closed point](../properties/has-closed-point.md), it is
[compact](../properties/compact.md).

## Proof

The [point closure argument](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
shows that singleton closures are compact. Countable metacompactness
makes them countably compact, and a point-countable open refinement
restricts to a countable cover of each singleton closure. Neither step
requires a separation axiom.

By the [transposition argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md),
only finitely many points have a distinct topologically indistinguishable
partner. Write $E$ for this finite set. If a singleton closure missed
$E$, it would be a nonempty compact T₀ subspace and would contain a point
closed in the whole space.

Thus every singleton closure meets $E$. Given an open cover, choose
finitely many members covering $E$. Their union meets every singleton
closure and hence contains every point. $\blacksquare$
