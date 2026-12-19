---
name: Enlarging a finite union of simple paths without cut points
kind: general
concerns: {properties: [path-connected, locally-path-connected, has-cut-point, weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set]}
status: lean
lean: TopologyByExample.GraphRecognition.extend
---
## Statement

Let $X$ be path connected and locally path connected with no
[cut point](../properties/has-cut-point.md). Suppose either that $X$ is
[weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or that it has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

Let $S$ be a proper path connected subset with at least two points.
Suppose that, given any finite set of marks in $S$, one can cover $S$
exactly by finitely many injective paths meeting only at common endpoints,
with every mark an endpoint. Then there is a larger path connected subset
with the same subdivision property containing the image of a continuous
injection $S^1\to X$ that meets $X\setminus S$.

## Proof

Every path has closed inverse image of $S$. Indeed, take the disjoint
union of the parameter intervals of the path and of the finitely many
paths covering $S$. The resulting map to $X$ factors through a compact
Hausdorff space mapping continuously and injectively into $X$. Use the
[image](weak-hausdorff-compact-hausdorff-image.md) in the first case and
the [quotient by equal images](unique-limits-dispersion-factor.md) in
the second. The lifts of the covering paths have closed union there.
The same argument applied to a single path between distinct points
lets us replace it by an injective path in its image, since a Hausdorff
path image contains an arc between its endpoints.

Take $x\notin S$ and follow a path from $x$ to $S$ up to its first
contact $a$. Both hypotheses imply $T_1$, so $X\setminus\{a\}$ is open.
It is connected by hypothesis and hence path connected by local path
connectedness. In it we can follow another path from $x$ to $S$, stopping
at a different first contact $b$.

These two paths together contain an injective path from $a$ to $b$
whose interior misses $S$. Adjoin it to $S$, subdividing the old paths
at $a,b$ and subdividing both old and new paths at any prescribed marks.
The union remains path connected. An injective path from $a$ to $b$
inside $S$ completes the new path to the required circle image.
$\blacksquare$
