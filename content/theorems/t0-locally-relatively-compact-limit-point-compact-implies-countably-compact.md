---
name: Limit point compact locally relatively compact T₀ spaces are countably compact
kind: implication
hypotheses: [t0, locally-relatively-compact, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompact_of_limitPointCompact_t0_locallyRelativelyCompact
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md)
[locally relatively compact](../properties/locally-relatively-compact.md)
[T₀](../properties/t0.md) space is [countably compact](../properties/countably-compact.md).

## Proof

The closure of a point is a closed subset of a compact neighbourhood closure,
so is compact. As the space is T₀, every point therefore
[specialises to a closed point](locally-relatively-compact-t0-not-empty-space-property-implies-has-closed-point.md).

If a countable open cover $(U_n)$ had no finite subcover, we could choose a closed
point $y_n$ outside each initial union $\bigcup_{i<n}U_i$. Every cover member meets
only finitely many terms, so the range is infinite. At any point $x$ choose a cover
member containing $x$ and remove the finitely many range points in it distinct from
$x$. The result is open since the removed points are closed. Hence the range has no
accumulation point, contrary to limit point compactness. $\blacksquare$
