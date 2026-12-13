# Compact sets in the coarser topology do not separate

[Research handoff](README.md) · Informal argument

Let X be nontrivial biconnected CDH Polish and Y the coarser Hausdorff
topology of [uniform](uniform.md). Then deleting any Y-compact set K leaves
X connected. In particular this holds for all the Cantor sets in
[borel](borel.md), regardless of the complexity of their subspace topologies
in X. The same holds for arbitrary subsets of K, as shown below.

Suppose X minus K is disconnected. Its two open sides are Y-open by
the first observation of [local](local.md), since the domain is Y-open.
Each has compact Y-boundary contained in K. For the rest of this
argument opens, closures and boundaries refer to Y unless specified.

By strong two-homogeneity and invariance, every pair of distinct points
lies in disjoint opens with compact boundaries. Using Lindelöfness of
the off-diagonal in the X square on these rectangles, take a countable
family B of such opens separating all ordered pairs in this way, closed
under finite intersections. For x outside any compact L some B in this
family contains x with closure disjoint from L, by a finite subcover
of L. For the empty compact set one can use any family member containing x.
Every translate of the family has the same property.

Write Q(O,x) for the Y-quasicomponent in an open O. For any nonempty
proper open O with compact boundary, Q(O,x) is nontrivial at every
x in O. Choose B as above missing the boundary with its closure, and
put V = O intersect B. Its closure is inside O and its boundary is
compact. If the quasicomponent misses that boundary, finitely many
clopens of O give by intersection a clopen of O containing x and
missing the entire boundary. Intersect it with V to get a nonempty
proper clopen in Y, impossible. Thus Q(O,x) meets the boundary of V.

For each nonempty B in the countable family mark pairs (x,y) with x
ranging over an X-dense countable subset of B and y distinct from x
in Q(B,x). For every such B the quasicomponent relation is relatively
closed on the X-open square B times B. Its relative boundary is nowhere
dense in the whole X square. By Baire in the space of sequences take a
countable X-dense set E whose distinct ordered pairs avoid all these
boundaries. By CDH take one homeomorphism h sending all marks into E.

Fix a target B in the family and a nonempty X-open W inside B.
Using the translated family choose h(C) meeting W with closure missing
the boundary of B. Some marked first point for C maps into h(C) intersect
W. Its partner maps into the same quasicomponent of h(C), which stays
in B since h(C) intersect B is relatively clopen in h(C). Thus the
image pair belongs to the quasicomponent relation in B, and lies in
its X-interior by choice of E. Some X-open patch of W is therefore
contained in a single quasicomponent of B.

By Baire there is a point x at which Q(B,x) is an X-neighbourhood
for every family member B containing x. For an arbitrary open O with
compact boundary about x choose B containing x with closure missing
that boundary. As before Q(B,x) lies in Q(O,x). By homogeneity the
neighbourhood property for all such O holds at every point.
Consequently the quasicomponents of O are X-open and relatively
X-clopen, hence relatively Y-clopen. They are X-connected: a relative
X-clopen splitting would itself give relative Y-clopens in O.
Taking O successively to be the two original disjoint sides now gives
disjoint nondegenerate X-connected subsets, a contradiction.

Finally K has empty X-interior. It is zero-dimensional in Y by
[local](local.md). If it contained a nonempty X-open set, countably many
translates of K would cover Y, contradicting connectedness. Explicitly,
start with two differently labelled points and extend the clopen
labelling over one closed translate at a time. On the next compact
zero-dimensional translate the two previously labelled traces are
disjoint closed sets, so can be separated by a clopen. Choose the
translates so that their X-interiors cover X. Then the resulting
nonconstant binary function is X-continuous, impossible. Thus X minus
K is X-dense and every intermediate subspace stays connected.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
