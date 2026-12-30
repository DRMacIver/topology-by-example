---
name: P-point neighbourhoods characterise countable fan tightness in extremally disconnected Hausdorff spaces
kind: general
concerns: {properties: [t2, extremally-disconnected, countable-fan-tightness]}
status: lean
lean: TopologyByExample.UltrafilterFan.local_iff
---
## Statement

For a [Hausdorff](../properties/t2.md) space $X$ the following are equivalent.

* $X$ is [extremally disconnected](../properties/extremally-disconnected.md)
  and has [countable fan tightness](../properties/countable-fan-tightness.md).
* Each nonisolated point $x$ has an open neighbourhood homeomorphic to
  a [single ultrafilter space](../spaces/single-ultrafilter/index.md) $X_U$
  for a [P-point](../glossary/p-point.md) $U$, with its
  extra point sent to $x$.

## Proof

Suppose the first condition holds, and let $I$ be the isolated points.
[Every subset of the nonisolated points is closed](extremally-disconnected-fan-derivative.md).
Thus $x\in\overline I$, since otherwise deleting all other nonisolated
points from the open complement of $\overline I$ isolates $x$.
[Countable tightness](countable-fan-tightness-implies-countable-tightness.md)
gives a countable subset of $I$ accumulating at $x$.
It is infinite by Hausdorffness. Enumerate it without repetition as $(y_n)$.

The traces $\{n:y_n\in V\}$ of neighbourhoods $V$ of $x$ generate
a proper filter. Extend it to an ultrafilter $U$, necessarily free
since we can avoid any finite set of terms. Mapping $n$ to $y_n$
and the extra point to $x$ gives a continuous injection $X_U\to X$.

To see that the map is open, take any $A\in U$. The open set
$B=\{y_n:n\in A\}$ meets every neighbourhood of $x$, so its
closure is an open neighbourhood of $x$ by extremal disconnectedness.
The only isolated points in $\overline B$ are those of $B$.
Deleting all nonisolated points except $x$ leaves the open set
$B\cup\{x\}$. This proves openness.
[Fan tightness passes to subspaces](fan-tightness-hereditary.md),
so $U$ is a [P-point](single-ultrafilter-fan-tightness.md).

Conversely, every $X_U$ is extremally disconnected. The closure
of an open set can only add the extra point, and if it does, the
trace on the natural numbers is a member of $U$. For a P-point
we also have [countable fan tightness](single-ultrafilter-fan-tightness.md).
Both properties can be checked on open neighbourhoods. Closure
restricts to them, and intersecting every row of a fan with the
neighbourhood preserves adherence at the point in question. $\blacksquare$
