---
name: 'Homeomorphisms of the ordered pair extension'
kind: general
concerns:
  properties: [homogeneous, finitely-many-orbits, t2, has-isolated-point]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Extension.automorphism_iff
---
## Statement

In the [ordered pair extension](ordered-pair-extension.md) of a
[Hausdorff](../properties/t2.md) space $X$ without isolated points,
a permutation is a homeomorphism exactly when it restricts to a
homeomorphism $g$ of $X$ and sends the two points $p_{ab},p_{ba}$
onto the two points $p_{g(a)g(b)},p_{g(b)g(a)}$ for every $a\ne b$.

## Proof

Associate to an old point $a$ its singleton $\{a\}$ and to $p_{ab}$
the set $\{a,b\}$. Two points lack disjoint neighbourhoods exactly
when their associated sets overlap. A common endpoint gives a common
convergent punctured neighbourhood filter. Conversely, disjoint finite
sets in $X$ have disjoint open neighbourhoods. Enlarge each open
set by all new points whose two endpoints lie in it. The enlarged
sets are open and remain disjoint.

At an old point, all points inseparable from it in this sense are
inseparable from one another, since they all share the same endpoint.
At a new point the two old endpoints witness failure of this condition.
A homeomorphism therefore preserves the old subspace, where it
restricts to some $g$. The old points inseparable from any new point
are its endpoints, which proves the necessary condition.

Conversely the condition preserves the defining open-set criterion
in both directions. The old trace transforms by $g$ and each pair
of required punctured neighbourhoods transforms to the pair at the
corresponding endpoints. Either order of these endpoints gives
the same requirement. $\blacksquare$
