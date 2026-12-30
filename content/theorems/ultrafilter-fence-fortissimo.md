---
name: The initial points of the fences form a closed Fortissimo subspace with the tip
kind: general
concerns: {properties: [countable-tightness]}
status: lean
lean: TopologyByExample.FenceArms.fortissimo
---
## Statement

In the [space of fences with a common point at infinity](ultrafilter-fence-arms.md)
the subspace consisting of $p$ and the points $(i,0)$ is closed
and is a Fortissimo space on $I$. Thus each $(i,0)$ is isolated
in the subspace and the neighbourhoods of $p$ are exactly the
sets containing $p$ with countable complement.
See also the [example on $\aleph_1$ points](../spaces/fortissimo-aleph-one/index.md).

## Proof

Every small set $B$ is countable. Given a large witness $C$,
each arm meets $C$, so the finite sets $B\cap N_r C$ cover $B$
as $r$ ranges over the natural numbers. Thus every neighbourhood
of $p$ omits only countably many initial points.

Conversely, let $S\subseteq I$ be countable, with injection
$e:S\to\mathbb N$. Take $C$ to contain all unselected arms and
in arm $i\in S$ exactly those points beyond $e(i)$. This is
large. For each $r$, only finitely many of the selected initial
points are within $r$ of $C$, since they must have $e(i)<r$.
Hence those initial points form a small set. They are minimal
in the fence order, so their complement is open.

The complement of the whole subspace is open for the same
order-theoretic reason and misses $p$. Each initial point has
a principal open set meeting no other point of this subspace. $\blacksquare$
