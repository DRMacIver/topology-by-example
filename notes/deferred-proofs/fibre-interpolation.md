# A fibrewise approximation argument for Brechner's question

Problem 4044 concerns homeomorphisms of the pseudo-arc preserving
every composant. The positive answer is reported by A. Codenotti and M. Lupini, *Two
generators for the homeomorphism group of the pseudo-arc*, Zenodo preprint
v2 (21 November 2026), DOI 10.5281/zenodo.24425262, Theorem C and
Corollary 1.1. The argument below was developed from the public abstract
and the project's earlier account, not from the preprint's proof. The abstract of the companion treatment
of stable extension and fibre interpolation, DOI 10.5281/zenodo.25150840,
suggested using a single Whitney level. I developed this argument from
those descriptions. No factorisation into stable maps is needed.

Let X be the pseudo-arc and h a homeomorphism. Its subcontinua of
a fixed intermediate Whitney size form a continuous partition into
proper nondegenerate subcontinua. Write q for the map sending each
point to its part in the hyperspace, and B for its compact image.
Take the size nearly maximal. Every part is then close to X in the
Hausdorff metric. Each part admits a homeomorphism of itself whose
graph is contained in any given open neighbourhood of the graph of h,
uniformly over all parts. The point is to select such maps continuously.
This suffices since any map preserving each part sends every point to
its own composant.

## Chain matching

A taut chain is a finite open cover ordered so that consecutive links
intersect and nonconsecutive links have disjoint closures. Require also
that each end link has a nonempty open region disjoint from all other
link closures. On a nondegenerate chainable hereditarily indecomposable
metric continuum, two such chains of the same length can be matched
by a homeomorphism. Its graph lies in the union of products of
corresponding links. In each chain choose marks in the two end regions
in different composants, using meagreness of each composant. Apply the
two-endpoint and prescribed-walk lemmas used for homogeneity. Refine
the source with fine mesh and realise its walk on the target, then
reverse the roles. At each stage the closures refine inside the open
links of the previous stage. Compactness and meshes tending to zero
give the homeomorphism and the matching in the original open links.

Given a homeomorphism on a fibre F, choose a fine target chain D there.
Its pullback C matches the graph within a prescribed open relation.
Lift the finitely many open sets to the ambient X after shrinking the
cover on F. Shrink so their ambient closures on F remain inside the
original links. Retain the exclusive end regions. For all sufficiently
nearby fibres the links still cover, the nonadjacent closures are
disjoint, the end regions are hit and the corresponding rectangles lie
in the relation. These are open conditions by compactness and continuity
of the fibres. The intermediates are hit and consecutive links intersect
by connectedness. Thus chain matching gives a homeomorphism there too.
This proves the neighbourhood claim, including the case F equals X.

## Changing between two choices

Suppose u,v are homeomorphisms on F, with graphs in the open
relations U,V. They agree somewhere. Otherwise their values have
a positive minimum separation. In a sufficiently fine taut target
chain, the indices of links containing the two values differ by at
least two. The two possible orders give disjoint open sets covering
F, both nonempty by surjectivity, a contradiction.

Take a single sufficiently fine target chain D and both pullbacks C,E.
Lift as before, retaining a common index in C,E at an agreement point
a. Near a, in an open set O, that index still works and no two
nonadjacent indices in the two source chains have intersecting closures.
For a nearby fibre G and closed P,Q covering X with G ∩ P ∩ Q contained
in O, use the source links

    (Pᶜ ∪ Cᵢ) ∩ (Qᶜ ∪ Eᵢ).

They cover G. Off the joint part the source locally uses just one
choice. At a joint point, disjointness of closures at distance two
or more follows from the condition on O.

To keep the ends, choose a composant of F missing a. It is dense,
so proper subcontinua through its defining point hit all four source
end regions. They are nested and the largest K hits all four. Shrink O
so its closure misses K. On nearby G there is a subcontinuum K' hitting
the four regions and avoiding O. Indeed at the lower Whitney level
of K, the parts at points near a point of K are close to K and are
contained in their higher-level parts. Each nearby G contains such a
point. Connectedness puts K' entirely on one side of the joint part,
so the source chain retains both ends. Match it to D. This gives one
homeomorphism on G satisfying U above P and V above Q.

## Joining finitely many choices

Given an open relation R admitting a homeomorphism on each part,
choose open neighbourhoods of their graphs with closures in R and
vertical diameters less than a prescribed positive bound. This is
possible by compactness of the graphs and continuity on each fibre.
By the neighbourhood claim choose finitely many of these templates
with closed validity sets in B covering B by their interiors.

For each pair, cover the intersection of their validity sets by
neighbourhoods W with the switching property just proved, one open O
for each neighbourhood. Require that every fibre there meets O.
Take a common Lebesgue number for these finitely many covers and
the cover by interiors. Cover B by an ordered list of compact sets
of smaller diameter, disjoint at index distance at least two.
Indeed take a taut chain on X with links having very small q-images.
Let Pᵢ be the open set of fibres hitting a link of index less than i.
Use the closure of Pᵢ₊₁ minus Pᵢ. These sets cover B. Every fibre in
the ith set hits the closure of a link of index at most i, by
compactness, so at that point it hits link i or i+1. This proves
the disjointness and the diameter bound. Choose a template valid
on each set. Each adjacent intersection fits a single W.

Induct on the list. Keep an open relation of small vertical width,
with closure inside R and valid on the prefix A. Require that it agree
with the last template over a neighbourhood of the next set D.
For the join use the W containing A ∩ D, shrinking it to the agreement
neighbourhood and away from the set E after D. This is possible since
A misses E. In the compact set

    S = q⁻¹(A ∪ D) ∖ (O ∩ q⁻¹(W))

no component meets both q⁻¹(A ∖ W) and q⁻¹(D ∖ W). Its connected image
would have to meet A ∩ D, so the component would meet a fibre there
without being contained in it. By hereditary indecomposability the
component would contain the whole fibre, impossible since it meets O.
Equality of components and quasi-components gives a compact partition
of S separating those two closed sets. Take an open set L containing
the left part with closure missing the right part and q⁻¹(E). Use
P = closure L and Q = Lᶜ. Impose the previous relation on P and
the next template on Q. The result is open, keeps the width and
closure conditions, and agrees with the next template above a
neighbourhood of E. It works over W by switching and is pure on the
other fibres of A ∪ D.

## Passing to the limit

Apply this refinement alternately to the relation and its transpose,
keeping successive closures inside the previous open sets and shrinking
both widths to zero. Intersect all the closures with the closed relation
of belonging to the same part. Compactness gives both projections onto,
since each stage contains a graph on every part. Both widths vanish, so
this is the closed graph of a bijection. Compactness makes it a
homeomorphism. Choosing R to control h and its inverse gives density
in the required group topology.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
