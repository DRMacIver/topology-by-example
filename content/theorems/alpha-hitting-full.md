---
name: 'A full hull characterises the existence of a small hitting subfamily'
kind: general
status: lean
lean: TopologyByExample.Alpha.rowHull.full_iff
---
## Statement

For any family $\mathcal I\subseteq\mathcal P(\mathbb N)$ the
[hull](alpha-hitting-hull.md) is the full power set if and only
if $\mathcal I$ has a [hitting](alpha-hitting-comparison.md)
subfamily of size strictly below the
[bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$.

## Proof

*From fullness.* Since $\mathbb N$ belongs to the hull,
there is a family $\mathcal G\subseteq\mathcal I$ with
$|\mathcal G|<\mathfrak b$ and
$\mathbb N\in\mathcal G^{\perp\perp}$. Thus every set meeting
each member of $\mathcal G$ finitely is itself finite.
Equivalently, $\mathcal G$ is hitting.

*From hitting.* Given such a $\mathcal G$, its
[orthogonal](transversal-single-ideal.md) consists exactly of
the finite sets. Its double orthogonal is therefore the full
power set. Since the hull contains this double orthogonal, it too
is full. $\blacksquare$

This gives a [test for the nonmeagre case](alpha-hitting-closed.md)
using just the families closed below $\mathfrak b$.

For a family of size at most $\mathfrak b$ this determines whether
[the entire array can be amalgamated](alpha-row-forces-all.md)
from the given successful domains alone.
