# Two countable cores and transfinite separation certificates

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

Let X be a hypothetical nontrivial Polish biconnected space without a
dispersion point, and let D_0,D_1 be disjoint countable dispersion sets.
Write Y_i=X minus D_i. Both Y_i are totally disconnected Polish spaces,
and they cover X. This parcel does not exclude such an X. It checks the
exact ambient meaning of the component-separation certificates and isolates
the remaining limit obstruction.

## 1. Countably many chosen certificates can be bounded

For each pair of distinct points of D_(1-i), choose a component-separation
certificate in Y_i as in section 18 of the tracked impossibility note.
There are only countably many chosen certificates, so the supremum of their
countable ordinal lengths is countable. Their closed stages and successor
cuts together form a countable family.

This bound concerns these fixed domains and chosen pairs only. It supplies
no uniform rank for all points of Y_i or for variable restorations obtained
by adjoining subsets of D_i. In particular, adjoining core points can
invalidate the relative clopen cuts in a fixed certificate. The countable
bound alone does not give Borel component incidence for the restoration
family.

## 2. The exact ambient translation

Fix i. If F is relatively closed in Y_i, let L(F)=closure_X(F). Then

    L(F) intersect Y_i = F,
    L(F) minus F is contained in D_i.

Suppose a successor in a certificate splits F into the disjoint relatively
closed sets F' and G. Finite closure commutes with this union, so

    L(F)=L(F') union L(G),
    L(F') intersect L(G) is contained in D_i.

Thus every successor yields a closed cover with countable closed overlap.
This is true even for successors following transfinite limit stages. An
ordinary ambient boundary of a stage need not be countable, but the overlap
in this particular closed cover is still contained in the missing core.
The distinction matters: growth of arbitrary ambient boundaries is not by
itself an obstruction to this closed-cover translation.

At a limit stage put

    K=intersection_beta L(F_beta),
    L=L(intersection_beta F_beta).

Then L is contained in K and K minus L is contained in D_i. Moreover K
minus L is open in the closed Polish space K. Every nondegenerate connected
component C of K is contained in L. Indeed, C is a nondegenerate connected
Polish space and hence crowded. Its relatively open subset C minus L is
countable, so it must be empty by the Baire theorem.

This last observation, supplied by the parent and independently checked
here, removes one possible false obstacle: the countable closure error at
a limit cannot itself carry or delete a nondegenerate component of K.
It does not say that K has a nondegenerate component merely because earlier
closed sets did.

## 3. Finite traces and successor outcomes

Apply finite-trace pruning first to D_0 and then to the residual D_1.
This deletes at most two points; the residual space is still Polish,
biconnected, connected and without a dispersion point. The cores stay
disjoint, and every nondegenerate connected subset now meets each core
infinitely. The second deletion does not destroy the first property.

If F is relatively closed in Y_i and F meets the opposite core D_(1-i)
only finitely, then L(F) is totally disconnected. Its trace on that opposite
core equals the trace of F, because all added closure points lie in D_i.
A nondegenerate connected subset of L(F) would contradict the infinite-trace
property for D_(1-i). This checks the parent's terminal-closure observation.

For clarity, the following elementary closed-cover alternative describes
what is available at a successor. Suppose a closed connected Polish
subspace C without a dispersion point is covered by two relatively closed
sets A,B whose intersection S is countable.

* If both A and B contain a nondegenerate connected subset, S disperses C.
  The two exclusive parts of C minus S form a separated partition, and
  each is totally disconnected because it misses the nondegenerate connected
  subset in the other closed side.
* If neither side contains a nondegenerate connected subset, S again
  disperses C, by the same separated-partition argument.
* If only one side has a nondegenerate component K and K has dispersion
  point p, S union {p} is a countable closed dispersion set of C.
* Otherwise the unique side supporting a nondegenerate component supplies
  a closed connected Polish subspace K without a dispersion point in which
  a descent can continue.

The sets S, or S union {p}, are closed in C and therefore in X. No claim
that K is always a proper subset of C is made: a cut can take place wholly
outside the current connected witness.

## 4. The unresolved limit is genuine, not a coding error

The preceding facts do not yet force a successor at which a closed
countable core appears. A decreasing sequence of chosen closed connected
no-dispersion-point witnesses can reach a totally disconnected intersection.
The ambient closure-error lemma in section 2 is then vacuous: there is no
nondegenerate component of that intersection for it to preserve. If the
intersection instead has a unique nondegenerate component with a dispersion
point, deleting that one point reduces to a totally disconnected
intersection while preserving the no-DP connected predecessors in the
punctured ambient space.

Distinguishing every pair of opposite-core points in the fixed certificate
family does not prevent this outcome. A totally disconnected terminal
intersection can still be uncountable and avoid both countable cores. Nor
does a common countable ordinal bound justify replacing a countable
intersection by a finite stage.

There is a useful caution about a possible countable terminal cover. The
two disjoint cores may be enlarged to disjoint countable dense sets while
remaining dispersion sets. In the resulting crowded Polish Y_i, every
relatively closed set meeting the opposite dense core only finitely is
nowhere dense. A countable family of such terminal sets cannot cover Y_i
by Baire's theorem. Hence countably many pair-separation certificates cannot
simply be read as a countable closed cover by their finite-trace terminal
pieces. Limit branches or other remaining pieces would still have to be
handled.

The actual checked gain is the countable-overlap successor scheme and the
nondegenerate-component preservation across its countable closure errors.
No argument here excludes genuine component death at a decreasing limit,
or produces two disjoint nondegenerate connected subsets of X.

This notebook was written by Codex (OpenAI's AI model), working under the
direction of David R. MacIver, who reviews it and is responsible for it.
