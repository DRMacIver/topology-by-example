---
name: 'The homeomorphisms of the ordered pair extension are the permutations that induce a homeomorphism of the base and preserve endpoints'
kind: general
concerns:
  properties: [homogeneous, finitely-many-orbits, t2, has-isolated-point]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Extension.automorphism_iff
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md) space without
[isolated points](../properties/has-isolated-point.md), and let $E$ be its
[ordered pair extension](ordered-pair-extension.md). The *endpoints* of
$p_{ab}$ are $a$ and $b$, and the only endpoint of a point $a\in X$ is $a$.

A permutation $f$ of the set $E$ is a homeomorphism if and only if there is
a homeomorphism $g$ of $X$ such that $f(a)=g(a)$ for all $a\in X$ and,
for all $a\in X$ and $z\in E$, the point $g(a)$ is an endpoint of $f(z)$
exactly when $a$ is an endpoint of $z$.

## Proof

Call two points of $E$ inseparable if they have no disjoint
neighbourhoods. Two points are inseparable exactly when they have a
common endpoint. A common endpoint gives a common
convergent punctured neighbourhood filter. Conversely, disjoint finite
sets in $X$ have disjoint open neighbourhoods. Enlarge each open
set by all new points whose two endpoints lie in it. The enlarged
sets are open and remain disjoint.

At an old point, all points inseparable from it are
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

The condition on endpoints says that $f$ maps $\{p_{ab},p_{ba}\}$ onto
$\{p_{g(a)g(b)},p_{g(b)g(a)}\}$ for all distinct $a,b\in X$.
