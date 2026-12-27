# Rigidity by counting fibres in composants

Rogers's second Oxford question, TBE-OP-2522, asks for a rigid
hereditarily indecomposable metric continuum of finite dimension
greater than one. The construction gives dimension two. It also
embeds any pure hereditarily indecomposable metric continuum as
a closed subset of a rigid one with exactly the same finite upper
bounds on its covering dimension.

## Sources

M. Reńska, *Rigid hereditarily indecomposable continua*, Topology Appl.
126 (2002), 145–152, proved that rigid examples exist in every dimension,
as recorded in the solution note at F44 in E. Pearl (ed.),
[Problems from Topology Proceedings](https://arxiv.org/abs/math/0312456).
Reńska's paper was unavailable. J. Krzempek and E. Pol, [The non-existence
of common models for some classes of higher-dimensional hereditarily
indecomposable continua](https://arxiv.org/abs/1704.06782), was checked for
the condensation method (Theorem 2.5) and for strongly rigid examples
(Theorem 3.1, based on E. Pol's paper of 2005). The argument here uses
one type of exceptional fibre, distinguishing groups of fibres by their
sizes.

## A rigid extension

Take the pseudo-arc as base. Enumerate a basis of nonempty open sets
Uₙ. In Uₙ select n + 1 distinct points belonging to one composant
and use different composants for different indices. Each composant
is dense and countably many cannot cover a nonempty open set.
Apply the [condensation construction](condensation.md) at these
points, using a pure hereditarily indecomposable metric continuum C.
Purity means that each closed subset of covering dimension at most
one has empty interior. The projection is irreducible, the exceptional
fibres are terminal copies of C, and the dimension bounds follow
from those of C and the one-dimensional base.

Every proper subcontinuum projects to a proper subcontinuum, so it
meets at most one finite group of exceptional fibres. If it is pure,
it must lie inside one fibre. Otherwise a closed neighbourhood in it
away from these finitely many fibres would embed in the base, or
the connected subcontinuum would meet several disjoint closed fibres
whose union contains it. The first possibility contradicts purity
and the second contradicts connectedness.

A homeomorphism therefore takes each exceptional fibre into another
one. Applying the same reasoning to its inverse gives equality.
Two such fibres lie in a proper subcontinuum together precisely when
their base points belong to the same composant. Project for one
direction and take a full inverse image for the other. Hence the
permutation of the fibres preserves each group by its size.

If a homeomorphism moves a point, some nonempty open set misses
its image. Irreducibility puts a whole inverse image of a basic
open set Uₙ inside this open set. It contains all the fibres of
group n, contradicting invariance of that group.

Finally take C to be the [two-dimensional continuum](pure-continuum.md).
This gives the exact example required by Rogers's question.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
