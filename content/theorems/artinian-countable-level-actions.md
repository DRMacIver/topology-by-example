---
name: Countable locally finite spaces with prescribed symmetry groups
kind: general
concerns:
  properties: [artinian, t0, countable, finite, ultraconnected, locally-finite,
    finite-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.Levels.realize
---
## Statement

Each of the four combinations of [commutativity](../properties/abelian-homeomorphism-group.md)
and [torsion](../properties/torsion-homeomorphism-group.md) occurs for the
infinite homeomorphism group of a countably infinite, [locally finite](../properties/locally-finite.md),
[ultraconnected](../properties/ultraconnected.md) Artinian T₀ space.
In the order $x\le y$ given by $y\in\overline{\{x\}}$, we may prescribe an
initial chain of any finite length, lying below all the remaining points.

## Proof

Use the lower set topology of an ordered sum of nonempty finite partial
orders, one for each natural number. Put the desired finite chain first.
Each principal lower set is finite. This gives local finiteness, and
the space is countably infinite and T₀. Every two points have a common
upper bound in a later level, giving ultraconnectedness.

Every proper open subset is finite, since a missing point excludes
all later levels. Thus a strictly descending sequence of open sets
cannot be infinite. Two comparable points in a
[homeomorphism orbit](artinian-ordinal-sum-actions.md) must coincide.
Homeomorphisms therefore preserve each level, and any choice of
order automorphism on each level gives a homeomorphism.

For a level of parameter $m\ge 3$, start with disjoint three-element
chains $a_i<b_i<c_i$ indexed by the residues modulo $m$.
For a nonabelian group keep just these relations. All permutations
of the indices act, and reflection and rotation do not commute.
For an abelian group also impose $a_{i+1}<c_i$ for each $i$.
The only chains of length three are still the original ones, so
every automorphism acts on all three layers by the same permutation.
The extra relations force it to commute with successor, hence to
be a translation. Rotations supported on individual levels already
give infinitely many homeomorphisms.

For torsion take $m=3$ throughout. The order of each level action
divides the order of the same finite permutation group, so this
order is a common exponent. For failure of torsion take successively
$m=3,4,5,\ldots$. Rotating each level by one step gives an element
of infinite order. $\blacksquare$
