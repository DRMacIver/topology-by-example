---
name: Compactness without closed points for spaces with a countable homeomorphism group
kind: implication
hypotheses: [countable-homeomorphism-group, meta-lindelof, countably-metacompact, ~has-closed-point]
conclusion: compact
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.compact_of_meta_countablyMetacompact_no_closed_point
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
and no [closed point](../properties/has-closed-point.md) is
[compact](../properties/compact.md).

## Proof

For $x\in X$, every open set meeting $K=\overline{\{x\}}$ contains $x$.
Thus $K$ is compact. Indeed, taking a point-countable refinement after
adjoining $X\setminus K$ reduces any open cover of $K$ to a countable one,
and after adjoining $X\setminus K$ again a point-finite refinement uses only finitely many
members meeting $K$.

The [set of points with indistinguishable partners](countable-homeomorphism-group-finite-inseparable-points.md)
is finite. Call it $E$. Every singleton closure disjoint from $E$ is
compact and $T_0$, so contains a closed point. As the closure is closed
in $X$, such a point is closed in $X$ too.

Since there is no closed point, every singleton closure meets $E$.
From an arbitrary open cover take finitely many members covering $E$.
They meet every singleton closure and therefore cover $X$. $\blacksquare$
