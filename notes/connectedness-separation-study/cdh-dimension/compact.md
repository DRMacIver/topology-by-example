# Compact sets in the regular topology

[Research handoff](README.md) · Informal argument

This earlier proof is retained because it uses the uniform pair argument
without the full regularity construction. For the shorter proof see
[quasicomponents](local.md).

Write X for a hypothetical nontrivial Polish biconnected CDH space and Y
for the same set with the regular topology from [uniform](uniform.md). We only
use that Y is Hausdorff with a countable network, coarser than X, invariant
under all X-homeomorphisms, and is zero-dimensional off any countable
X-dense set. We also use that any two points can be separated by open
sides in Y with closed countable remainder in any such dense set. The
latter needs only the uniform pair argument, regularizing its two sides,
and not the full regularity proof.

Claim. Every compact subset of Y is zero-dimensional.

Suppose K is a nondegenerate compact connected subspace of Y. It is
metrizable: a countable network gives a countable family of pairs of
network elements with disjoint closures separating all point pairs,
and the corresponding Urysohn functions embed K in a countable cube.
A nondegenerate connected subset of Y has nonempty X-interior since
otherwise a countable X-dense set missing it would give a separation.
In particular a disjoint family of nondegenerate connected subsets of
Y is countable.

## Cut points of compact connected sets have no X-interior

Let C be any nondegenerate compact connected subset of Y and a,b
distinct points in C. Let P consist of the p other than a,b such that
C minus p has a clopen partition U_p,V_p separating a from b in that
order, and choose one such partition for each p.

Put p<q when q is in V_p. This is a linear order. Indeed q in V_p
forces p in U_q, since otherwise U_p intersect U_q is a nonempty
proper clopen of C (its only possible boundary points p,q each miss
a factor closure). Similarly q in U_p forces p in V_q. For p<q,
U_p intersect V_q is clopen in C and misses a, so it is empty, giving
transitivity. The open interval (p,q) is P intersect V_p intersect U_q,
with boundary in P contained in {p,q}. Every connected subset of C containing
p,q contains that interval because each intermediate point separates
them.

In fact P is nowhere dense in X. Suppose W is a nonempty X-open subset
of the X-closure of P, hence contained in C.

First, every nonempty X-open U meets a nondegenerate compact connected
subset of its Y-closure. Cover K by countably many translates of U by
X-homogeneity and Lindelöfness. One translate is dense in a nonempty
relatively open part of K by Baire. Pick a point of that translate there
and a closed neighbourhood of it in K inside the part, not all of K.
The component of the point in this neighbourhood meets the relative
frontier by compactness (components equal quasicomponents), hence is
nondegenerate. Transport it back.

Put one such point for each X-basic open U into a countable dense set.
Transport this set by CDH to a countable dense set missing the X-boundaries
of all nondegenerate components of the Y-closures of all nonempty X-basic
open sets inside W. These closures are compact subsets of C, the components
are closed in X and there are only countably many to consider.
For every nonempty X-open V inside W take a basic open B inside V and
a source basic U mapped inside B. Its chosen point maps to a point
of B on a nondegenerate component of cl_Y B, hence into the X-interior of
that component. This component therefore contains at least three points
of P inside V, by density of P in W. The order argument above shows that
cl_Y V contains a nonempty relatively Y-open set in W, namely the trace
on W of V_p intersect U_q for the outer two points p<q (P is X-dense
in W, and the component is X-closed).

As in the fusion argument of [uniform](uniform.md) (use a complete metric on
the open Polish space W), the interiors in W with its Y-topology of the
Y-closures of disjoint X-opens in W are disjoint. Consequently for every
nonempty X-open V in W,
    int_(Y|W) cl_(Y|W) V ⊂ cl_(X|W) V.
Choose such a V whose X-closure lies in W and is proper in X. Take the
three points above. The trace of V_p intersect U_q on W is a nonempty
X-open subset of W inside this interior, hence its X-closure stays in
W. Its boundary in X is therefore contained in the two endpoints,
contradicting connectedness after finite deletion. Thus P is nowhere
dense in X. All cut points of C are covered by countably many such P
by taking a,b from a countable dense set in C.

## Eliminating a closed countable separator on K

Fix a compatible metric on K and a countable closed neighbourhood base
of closed balls. Consider all nondegenerate components of these balls.
There are countably many, and all their cut point sets together are meagre
in X by the previous section. Choose a countable dense set D in X avoiding
them all. A cut on two points of K with support in D induces a continuous
binary function c on K minus a compact countable set S contained in D,
taking different values on the two points.

We can remove S from the exceptional set by altering c within any prescribed
open neighbourhood of S in K. First take a single isolated exception p,
inside a neighbourhood containing no other exceptions. Choose one of the
closed balls N inside that neighbourhood with p in its interior. The two
colour classes on its relative frontier are disjoint compact sets and
no component of N meets both. Indeed a component missing p is monochrome,
and one containing p is still connected after deleting p unless it is
a singleton, by choice of D. Thus by equality of components and
quasicomponents in compact Hausdorff spaces and a finite subcover, there
is a clopen subset of N separating the two classes. Recolour N accordingly.
The colours agree on its frontier, so pasting is continuous.

For completeness, induct on the Cantor-Bendixson height of the compact
countable exceptional set, allowing the prescribed neighbourhood to be
arbitrary. Its last nonempty derivative is a finite set F. Choose nested
open neighbourhoods of F inside the prescribed neighbourhood, with closures
nested inside the previous neighbourhood, frontiers missing S, and closures
shrinking to F (use distances to F). The initial outside piece of S and
the successive annular pieces are compact and of smaller height. Apply
induction separately in disjoint open annuli and in the outside region,
always inside the prescribed neighbourhood and avoiding the frontiers.
Here the induction is local: each piece is corrected in its neighbourhood
away from all other exceptional points, with the original function left
unchanged outside it. The corrections are locally finite off F. Finally
apply the one-point argument at each member of F. This works also with
other exceptions outside the closure of the prescribed neighbourhood.
Taking the neighbourhood to miss the two original points now contradicts
connectedness of K.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
