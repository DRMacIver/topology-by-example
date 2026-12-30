---
name: The initial points of the fences and the common point form a closed Fortissimo subspace
kind: general
concerns: {properties: [countable-tightness]}
status: lean
lean: TopologyByExample.FenceArms.fortissimo
---
## Statement

For every index set $I$ and every free ultrafilter on $\mathbb N$, in the
[space of fences with a common point at infinity](ultrafilter-fence-arms.md)
the subspace consisting of $p$ and the points $(i,0)$ is closed
and is a [Fortissimo space](../families/fortissimo-spaces/index.md) on $I$,
with $(i,0)$ corresponding to $i$. Thus each $(i,0)$ is isolated
in the subspace and the open neighbourhoods of $p$ are exactly the
sets containing $p$ with countable complement.

## Proof

Every [small set](ultrafilter-fence-arms.md) $B$ is countable. Let $C$ be
large with every $B\cap N_r C$ finite. Each arm meets $C$, so the finite sets $B\cap N_r C$ cover $B$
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

If $I$ is uncountable, the whole space does not have
[countable tightness](../properties/countable-tightness.md). The point $p$
lies in the closure of the set of initial points, but every countable
set of initial points is closed.
