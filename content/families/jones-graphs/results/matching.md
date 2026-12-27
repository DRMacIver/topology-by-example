---
name: 'Simultaneous matching and control of cycles'
order: 33
status: lean
lean: TopologyByExample.JonesGraph.Frame.match_all
---
## Statement

Let a countable group $G$ of [skew maps](orbits.md) preserve a
countable partial graph $S$ with the stabilizer condition.
Suppose $D,E\subseteq S$ are countable dense subsets of the plane.
Then $S$ can be enlarged to a countable $G$-invariant partial graph
$T$ retaining that condition, with an [approximation](interpolation.md)
$H$ carrying $T$ onto itself and $D$ onto $E$. For every
[cycle](cycles.md) with distinct inputs and connectors from $G$,
the first input belongs to $\pi[T]$.

## Proof

*Approximations.* Start with the identity. Keep the partial graph and
finite marks as in the [relocation lemma](relocation.md), freezing
the approximation at all marked inputs in each later step.
The space of approximations is completely metrizable. Indeed the
bounded continuous quadruples $(u,v,c-1,d)$ with $u'=v$ form a closed
subspace for uniform convergence, by passage to the limit in the
derivative identity. The bounds defining the approximations specify
an open subset of this complete metric space. Use a compatible complete
metric on that open subset.

*Forward and backward requests.* For a point of the current partial
graph with unmarked first coordinate, seek an image close to its
current image. For a point of $D$ take a point of $E$ using density.
Otherwise take a point over a fresh horizontal coordinate and
[adjoin its orbit](orbits.md). By [interpolation](interpolation.md)
the new image can be attained by an arbitrarily small change. Mark
the input. The reverse request for an output in the graph works in
the same way. If its inverse horizontal coordinate is already marked,
the marked image is the requested point by uniqueness in a partial
graph. Otherwise choose a nearby source in $D$ for an output in $E$,
or adjoin a fresh source and its orbit for an output outside $E$.
Choose the new source away from the finitely many marks and interpolate.

*Cycle requests.* There are countably many signed patterns with
connectors from $G$ and rational interval constraints. For each
one, first [make the roots simple](cycles.md) and eliminate partially
marked cycles, then [protect the constraint](blocking.md). This uses
arbitrarily small changes and only countably many new graph points.

*Passing to the limit.* Schedule all cycle requests. For each stage
$i$ enumerate its partial graph. Schedule both directions of the
matching request for point $j$ of stage $i$ using a pairing function
whose value at $(i,j)$ is at least $i$. After each step take an open
neighbourhood of the new approximation whose closure lies in the
preceding neighbourhood and in the neighbourhood protecting the
current constraint on freezing the marks. Make the diameters tend
to zero. Completeness gives a limit, and continuity of evaluation
retains every marked fibre.

The union $T$ remains countable and $G$-invariant, with the stabilizer
condition. The two-sided schedule gives $H[T]=T$ and $H[D]=E$.
Any finite tuple of distinct inputs lies in one of the rational
interval constraints, by taking a sufficiently small common radius
and sufficiently close rational centres. Thus every cycle on distinct
inputs starts above an assigned coordinate. $\blacksquare$
