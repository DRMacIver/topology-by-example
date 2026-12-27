---
name: 'Six cardinal functions of the group'
order: 4
status: lean
lean: TopologyByExample.OrdinalFunction.invariants
---
## Statement

The weight, character, [$\pi$-character](../../../properties/countable-pi-character.md),
density, [extent](../../../properties/countable-extent.md) and
Lindelöf degree of $H_\alpha(G)$ all equal $\aleph_\alpha$.
Here the Lindelöf degree is the least infinite cardinal bounding
the size of a subcover for every open cover.

## Proof

*Upper bounds.* A countable base of $G$ gives a base of size at
most $\aleph_\alpha$ by taking finite cylinders. A base bounds the
size of a local base and hence of a local $\pi$-base. Choosing a
point in every nonempty basic open set gives a dense set. For an
open cover, choose one covering set for each basic open set
contained in some member of the cover. This gives a subcover.
Every closed discrete set has size at most the Lindelöf degree,
using its complement and one isolating open set per point.

*Local lower bound.* Fix $f$. In each member of a local $\pi$-base
at $f$, choose a nonempty basic open subset. The finite coordinate
sets of these subsets cover $K$. Otherwise there is a point $x$
where every one of these subsets permits every possible value by
[interpolation](interpolation.md). None is then contained in the
neighbourhood $\{g:g(x)\ne y\}$ for a fixed $y\ne f(x)$.
Thus the local $\pi$-base has at least $\aleph_\alpha$ members.

*Density and extent.* Choose distinct $y,z\in G$ and fix
$0<\varepsilon<d(y,z)$ in a compatible metric. The open sets
$$
J_i=\{f:d(f(i),f(i+1))>\varepsilon\}\qquad(i<\kappa)
$$
are nonempty by [interpolation](interpolation.md). A dense set
meets them all and each of its points belongs to only
[finitely many](jumps.md). Its size is therefore at least
$\aleph_\alpha$. The [initial-segment indicators](indicators.md)
give a closed discrete set of that size, which bounds both extent
and Lindelöf degree from below. $\blacksquare$
