---
name: First-countable scattered paracompact Hausdorff spaces are metrizable
kind: implication
hypotheses: [first-countable, scattered, paracompact, t2]
conclusion: metrizable
status: lean
lean: TopologyByExample.metrizableSpace_of_firstCountable_scattered_paracompact
---
## Statement

Every [first-countable](../properties/first-countable.md),
[scattered](../properties/scattered.md), [paracompact](../properties/paracompact.md)
[Hausdorff](../properties/t2.md) space is [metrizable](../properties/metrizable.md).

## Proof

Suppose the set of points without a metrizable neighbourhood is nonempty.
By scatteredness it has a relatively isolated point $x$. By regularity there
is a closed neighbourhood $K$ of $x$ containing no other point of this set.

Take a countable open neighbourhood base $(U_n)$ at $x$ in $K$. Each
$F_n = K \setminus U_n$ is a closed paracompact Hausdorff subspace and
is locally metrizable, hence [metrizable](locally-pseudometrizable-r1-paracompact-implies-pseudometrizable.md).
The interiors of the $F_n$ in $K$ cover $K \setminus \{x\}$, since each point
distinct from $x$ has a neighbourhood disjoint from some $U_n$.

Give each $F_n$ a [σ-locally finite base](metrizable-implies-sigma-locally-finite-base.md).
Intersect its members with the interior of $F_n$. These intersections are
open in $K$, and every locally finite family remains locally finite in $K$
because $F_n$ is closed. Together with the $U_n$, each in its own family,
they form a σ-locally finite base for $K$. Thus $K$ is
[metrizable](regular-t0-sigma-locally-finite-base-implies-metrizable.md),
contradicting the choice of $x$.

The whole space is therefore locally metrizable. A second application of
the [local metrization theorem](locally-pseudometrizable-r1-paracompact-implies-pseudometrizable.md)
finishes the proof.
