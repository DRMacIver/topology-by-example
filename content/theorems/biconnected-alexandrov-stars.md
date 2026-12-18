---
name: 'The two biconnected Alexandrov topologies'
kind: general
concerns: {properties: [biconnected, alexandrov, at-least-four-points, has-dispersion-point]}
status: lean
lean: TopologyByExample.DoorSpace.star_iff
---
## Statement

A space with [at least four points](../properties/at-least-four-points.md) is [biconnected](../properties/biconnected.md) and [Alexandrov](../properties/alexandrov.md) if and
only if it has the particular point or the excluded point topology.
In the first topology the nonempty open sets are exactly the sets
containing a fixed point $p$. In the second the proper open sets are
exactly the sets omitting $p$.

## Proof

*Sufficiency.* Either topology is closed under arbitrary intersections of
open sets and has no nontrivial clopen set. The complement of $\{p\}$
is discrete in either topology, so $p$ is a dispersion point and the
space is biconnected.

*Necessity.* Such a biconnected Alexandrov space is
[$T_0$](biconnected-at-least-four-points-implies-t0.md) and has a
[dispersion point](biconnected-alexandrov-at-least-four-points-implies-has-dispersion-point.md)
$p$. Write $x\leadsto y$ if $y\in\overline{\{x\}}$. Two comparable
points form a connected set. Hence distinct points outside $\{p\}$ are
incomparable, since the complement of $\{p\}$ is totally disconnected.

An open set in an Alexandrov space is precisely a set that contains
$x$ whenever it contains $y$ and $x\leadsto y$. Indeed the intersection
of all open neighbourhoods of $y$ is open and consists of these $x$.
A point incomparable with $p$ would therefore be a clopen singleton,
contradicting connectedness. The relations between $p$ and the other
points all have the same direction. Otherwise $x\leadsto p\leadsto y$
for some $x,y\ne p$, which forces $x=y$ by transitivity and then $x=p$
by $T_0$. The two possible directions give exactly the two topologies
stated above. $\blacksquare$
