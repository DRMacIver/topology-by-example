---
name: 'Local cardinal invariants'
status: lean
lean: TopologyByExample.SplitPower.SplitSet.local_cardinals
order: 21
---
## Statement

The character, [$\pi$-character](../../../properties/countable-pi-character.md),
pseudocharacter and [tightness](../../../properties/countable-tightness.md)
of $X^I$ all equal $\kappa=\max(\aleph_0,|I|)$. Here cardinal
invariants are taken to be at least $\aleph_0$. The
pseudocharacter bounds the size of a family of open
neighbourhoods with intersection just the given point.

## Proof

*Upper bounds.* Each factor has a
[countable neighbourhood base](../values/first-countable.md)
at each point. Choosing finitely many coordinates and a base
element at each gives a neighbourhood base of size at most
$\kappa$. This also suffices for a local $\pi$-base and for
isolating the point by intersection. To witness membership
in a closure take one point of the set in each neighbourhood
of the base.

*Lower bounds.* It suffices to consider uncountable $I$.
A family of fewer than $|I|$ nonempty open boxes leaves some
coordinate unrestricted in every member. Thus it cannot refine
every neighbourhood of a given point. This rules out a smaller
local $\pi$-base since any nonempty open set can be shrunk to a
nonempty open box. If the boxes are taken about the given point,
varying that coordinate also rules out a smaller pseudocharacter.

For tightness take two distinct points $a,b$ of the factor.
The constant $b$ tuple lies in the closure of the tuples that
are $a$ outside a finite set. Any collection of fewer than
$|I|$ of these tuples is constantly $a$ at some coordinate,
so its closure misses the constant $b$ tuple. $\blacksquare$
