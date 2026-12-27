---
name: 'Normality with remainder $\omega_1$'
kind: general
concerns:
  properties: [normal, locally-compact, t2]
status: lean
lean: TopologyByExample.CompactTraces.Presentation.normal
---
## Statement

A [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space $Y$ with a countably infinite
dense set of isolated points and remainder homeomorphic to
[$\omega_1$](../spaces/omega-one/index.md) is
[normal](../properties/normal.md).

## Proof

Let $A,B$ be disjoint closed sets.
Their intersections with the remainder cannot both be unbounded.
Otherwise choose a strictly increasing sequence of ordinals
alternating between the two. Its countable supremum is a limit
point of both, contradicting disjointness.

Suppose $A$ meets the remainder only in $[0,\alpha]$.
Take a [compact open lift](integer-trace-reconstruction.md) $K$
of that initial segment. The set $A\setminus K$ is closed and
consists of isolated points, hence is clopen.
The set $A\cap K$ is compact, so regularity gives disjoint open
neighbourhoods of $A\cap K$ and $B$ by a finite subcover.
Adjoin $A\setminus K$ to the first neighbourhood and remove
it from the second. $\blacksquare$
