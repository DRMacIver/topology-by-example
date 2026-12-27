# Vertical pairs, TBE-OP-2525

The target is RudinG1ErdosTwoPointVerticalLineConnectedPlaneSet in
OpenProblems.PearlTopologyProceedings2, an M in the ordinary real plane
whose fibres have ncard 2, connected, and with no nondegenerate connected
subset having all vertical fibres of size at most one.

Provenance. B. D. Garrett, Connected plane sets which contain no
nondegenerate connected simple graph, Proc. Amer. Math. Soc. 113 (1991)
451–459, DOI 10.1090/S0002-9939-1991-0991696-9, is reported as solving
this problem in greater generality. I checked the Crossref bibliographic
record and the publisher's abstract there. The latter has an apparent sign
typo in the fibre-size hypothesis. The publisher PDF gave HTTP 403. I
checked the much weaker whole-domain example of F. B. Jones (1975), pp.
300–301, DOI 10.21136/CMJ.1975.101321. The argument below is independent.


## A family of curves with countably many marked verticals

Write T = 2^N. Choose a countable pi-base U_n of the line indexed by
natural numbers, with all U_n nonempty and open. Choose distinct real
numbers m_s for each finite binary word s of length n, and a_n,b_n for
each n, all inside U_n. Only finitely many numbers need be avoided at
each stage of this countable choice.

For each infinite branch t and x in R construct nested intervals
[L_n,L_n+D_n] starting with [0,1]. Write s=t|n and let
  D_(n+1) = D_n min(1,|x-m_s|)/3
  L_(n+1) = L_n + (if t(n) then 2D_n/3 else 0).
The branch height h(t,x) belongs to every such interval. It is jointly
continuous because the continuous lower functions converge uniformly,
with error at most (1/3)^n. Two branches first disagreeing at n have
different heights unless their common width D_n is zero. The latter
happens exactly when x is a marker m_s for a common prefix s of length
strictly smaller than n. Conversely such a marker forces agreement because
the width after that common bit becomes zero.

For each word s of length n reserve the two points above m_s of heights
taken by its two child cylinders. These heights are different and no other
branches take either height there. Above a_n reserve two negative heights,
above b_n reserve two heights greater than 1. Call this countable set of
points P. Each graph h_t meets P on a dense set of abscissas, namely
m_(t|n), n natural. All reserved verticals are distinct.

Every subset A of P meeting each vertical at most once misses the entire
graph of some h_t. At each node choose the bit of the child whose height
is not chosen at that marker, then follow the resulting infinite branch.
This diagonal obstruction will survive the completion of P.

## Meeting every potential separation

For any closed set F disjoint from P whose horizontal projection has
nonempty interior, each section E_t = {x : (x,h(t,x)) in F} is closed
nowhere dense because it misses the dense markers along branch t.

There is a closed nonempty subspace K of F for which the horizontal
projection of each nonempty relatively open set is nonmeagre. Remove from
F the union of all open sets with meagre projection. This union is a
countable such union by second countability, hence has meagre projection
itself. The complement works by the Baire theorem on the line. In
particular K is completely metrizable without isolated points.

On K consider the relation R of having the same abscissa or lying on a
common graph h_t. This is closed by compactness of T and joint continuity.
It has empty interior. In a nonempty open rectangle in K², take a point
in the first factor whose abscissa is not reserved. It lies on at most
one graph h_t by construction. In the second factor avoid this abscissa
and the nowhere dense set E_t, if such a graph exists. This is possible by
the nonmeagre projection property. Mycielski's theorem gives continuum
many points of K with pairwise distinct abscissas, no two on a common
graph. There are at most countably many reserved abscissas among them.

Enumerate the required closed sets F in at most continuum many stages.
There are only continuum many closed plane sets because each is the closure
of a countable set. Select at each stage one of the continuum many candidate
points, avoiding reserved verticals and earlier abscissas and graphs h_t
through earlier selected points. Each previous choice excludes at most two
points of this family, so fewer than continuum many choices have been lost.
This works also for singular continuum. Write S for the points chosen.
Each vertical meets S at most once, and every h_t graph meets S at most once.

Keep P unchanged on its verticals. On any other vertical take its point of
S if available and complete to two points by adding negative heights.
Let M be the resulting plane set.

If M were separated by open subsets of the plane, the two projections
of these open sets would be nonempty open sets covering the line. Their
intersection would contain an open interval. Each vertical over this
interval must meet the closed complement F of the two open sets by
connectedness of the vertical line. But F is then disjoint from P while
projecting onto an open interval, so F must meet S, a contradiction.
In this argument the two open sets are already disjoint in the plane.
Indeed M meets every closed set projecting onto an interval, hence is
dense by taking a closed neighbourhood inside any open set.

## The diagonal obstruction to selections

Suppose a connected nontrivial C in M has at most one point on each
vertical. Its projection is a nondegenerate real interval. By diagonalizing
against C intersected with P obtain a branch t whose graph misses those
points. The only possible intersection of C with h_t is a point of S,
hence there is a nonempty open subinterval of the projection where they
do not meet. Choose a negative reserved vertical there and, further right,
an upper reserved vertical there. The continuous function y−h(t,x) has
opposite signs at these two abscissas a and b. Therefore C must contain
a zero between them. Indeed otherwise the two open sets
  {x<a} union ({x<b} intersect {y<h(t,x)})
  {x>b} union ({x>a} intersect {y>h(t,x)})
are disjoint and cover C, meeting it nontrivially at the two abscissas.
This contradiction proves the assertion since each fibre is a subset of
a two-point set.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
