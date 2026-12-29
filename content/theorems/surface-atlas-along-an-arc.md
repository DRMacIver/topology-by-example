---
name: Extending a surface atlas across an arc
kind: general
concerns: {properties: [t2, compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.Smoothed.arc
---
## Statement

Let $K$ be a [compact](../properties/compact.md) subset of a
[Hausdorff](../properties/t2.md) space $X$. Suppose some
neighbourhood of $K$ has an atlas of plane charts with $C^2$
changes of coordinates. Let $\gamma\colon\mathbb R\to X$ be
continuous and injective on $[a,b]$, where $a\le b$. Suppose
$\gamma([a,b])$ lies in the domain of a single plane chart.

Then some neighbourhood of $K\cup\gamma([a,b])$ has an atlas
of plane charts with $C^2$ changes of coordinates.

## Proof

First suppose another compact set $L$ has a single chart $g$
whose transitions with the atlas near $K$ are $C^2$ at each point
of $K\cap L$, in both directions. At each such point it suffices
to check one old chart, by composition. Compatibility then holds
on an open set $W$ containing $K\cap L$. The disjoint compact sets
$K\setminus W$ and $L\setminus W$ have disjoint open neighbourhoods.
Add $W$ to each of these neighbourhoods and restrict the old charts
and $g$ respectively to them. This gives the required atlas near
$K\cup L$.

In particular we can adjoin individual points of the arc outside
$K$. Do this for its endpoints if needed, and use $K$ for the
enlarged set. Write $V$ for the union of the current chart domains.
The set of times $t\in[a,b]$ with $\gamma(t)\notin K$ is a
union of open intervals whose endpoints map to $K$. Indeed,
take the last preceding time in $K$ and the first following one.
Finitely many such intervals cover all times whose images are
outside $V$, by compactness. The remainder of the arc after
deleting those open intervals is compact and already lies in $V$.
Adjoin it to $K$.

Restore each deleted interval with its two endpoints in turn.
Its closed arc meets the previously covered compact set just at
the endpoints, by injectivity. Use the
[two prescribed coordinate germs](surface-two-coordinate-germs.md)
to find a chart over that arc compatible at both points with
the current atlas. Indeed, the changes in one direction have
invertible derivatives, so the inverse function theorem supplies
the reverse changes. The first part of the proof applies, and
the finite iteration proves the assertion. $\blacksquare$
