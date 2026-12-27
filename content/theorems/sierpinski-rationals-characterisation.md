---
name: Sierpiński's characterisation of the rational numbers
kind: characterisation
hypotheses: [countable, metrizable, ~has-isolated-point, ~empty-space-property]
spaces: [rationals]
status: lean
lean: TopologyByExample.Characterisations.sierpinski_rationals
---
## Statement

Every nonempty [countable](../properties/countable.md) [metrizable](../properties/metrizable.md) space with [no isolated points](../properties/has-isolated-point.md) is homeomorphic to the [rational numbers](../spaces/rationals/index.md).

## Proof

Fix a compatible metric on $X$. Every point has arbitrarily small
clopen balls about it, since only countably many distances from that
point occur.

*Partitions.* Given a nonempty clopen set $U$ and $\varepsilon>0$,
enumerate $U$ and successively remove clopen balls of diameter less
than $\varepsilon$ from the remainder. At each finite stage the
remainder is nonempty and clopen. Centre the next ball at the first
point still present, keeping the ball inside the remainder and missing
at least one other point of it. This is possible since no point is
isolated. Every point is eventually removed, giving countably
infinitely many pieces. Index them by $\mathbb Z$.

*An order on $X$.* Starting with $X$, partition each piece at
stage $n$ by this construction with $\varepsilon=2^{-n}$.
Each point has an address in $\mathbb Z^{\mathbb N}$. Diameters
tend to zero, so distinct points have distinct addresses.
Order the points lexicographically by their addresses. There are
no endpoints since the first index can be increased or decreased.
Between two points, keep the address of the smaller one through
the first index of disagreement and then increase its next index.
The specified finite address describes a nonempty piece, and each
point there lies strictly between the two.

*The topology.* Each strict order ray is open, since a strict
comparison is decided by a finite prefix. Conversely the pieces
form a basis and are order open. Around any point in a piece,
choose a point in a lower child and one in a higher child.
The resulting open order interval lies inside the piece.
The two topologies therefore agree.

By Cantor's theorem on countable dense linear orders without
endpoints, this order is isomorphic to $\mathbb Q$. The order
isomorphism is a homeomorphism. $\blacksquare$
