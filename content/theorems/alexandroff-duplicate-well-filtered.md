---
name: An Alexandroff duplicate is well-filtered iff the space is
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: well-filtered
status: lean
lean: TopologyByExample.AlexandroffDuplicate.wellFilteredSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
is [well-filtered](../properties/well-filtered.md) if and only if $X$ is
well-filtered.

## Proof

Write $i$ for the inner inclusion and $p$ for the projection.
The inner copy has the same specialisation order as $X$, and no outer
point is comparable with any other point since outer singletons are
clopen. Thus a saturated subset of $X$ remains saturated in $D(X)$, and
the inner trace of a saturated set in $D(X)$ is saturated in $X$.

Suppose $D(X)$ is well-filtered. Given a nonempty filtered family of
compact saturated subsets of $X$ with intersection contained in an open
set $U$, take their images under $i$. These form a filtered family of
compact saturated sets with intersection contained in $p^{-1}(U)$.
Some image is contained there, so its original set lies in $U$.

Conversely, suppose $X$ is well-filtered and a nonempty filtered family
of compact saturated sets in $D(X)$ has intersection contained in an
open set $W$. Their inner traces are compact since the inner copy is
closed. The traces form a filtered family with intersection contained
in $i^{-1}(W)$, so some member $K$ of the original family has its inner
trace there.

The compact set $K\setminus W$ consists entirely of isolated points,
so is finite. For each of its points choose a member of the family
omitting it. A common refinement of these finitely many members and
$K$ lies inside $W$. $\blacksquare$
