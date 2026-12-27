# Conjecture 5: the impossibility direction

**Status, 5 December 2026.** The separable question remains unresolved. The
owner has requested that the main effort now address a universal impossibility
proof rather than continue excluding individual constructions. The countable
dispersion theorem in §2 and intersection theorem in §16 are Lean-verified.
The [formal proof index](working-notes/formal-proof-index.md#connected-quotients-cut-algebras-and-closed-cores)
also covers the component certificates and upper bounds in §18, the
restoration alternative and the closed-core reductions in §22. The separable
question remains open.

## 1. The universal target

The following statement is equivalent to the nonexistence of a nontrivial
Polish biconnected space without a dispersion point:

> If a nontrivial connected Polish space remains connected after deleting
> any finite set, it contains two disjoint nondegenerate connected subsets.

Indeed, a biconnected space without a dispersion point has the stated
finite-deletion property. Conversely, a counterexample to the displayed
statement is biconnected. It has no dispersion point: deleting such a point
would leave a connected totally disconnected space with more than one point.

For the rest of this note, X denotes a hypothetical nontrivial Polish
biconnected space without a dispersion point. A dispersion set D means a
set whose complement is totally disconnected. A countable dispersion set
always exists, by the argument below. Its closedness is not established;
the later closed-core and discrete-core arguments retain those additional
hypotheses explicitly.

## 2. Every Polish biconnected space has a countable dispersion set

Suppose no countable set disperses X. For every countable A⊂X, the Polish
subspace X∖A then has a nondegenerate connected component C_A. It is unique
by biconnectedness, closed in X∖A, and hence Polish. Put K_A=closure_X(C_A).
If A⊂B, the connected set C_B lies in C_A, so K_B⊂K_A.

Second countability supplies countably many A_n such that

    ⋂_{A countable} K_A = ⋂_n K_(A_n).

Indeed, the open union of the complements X∖K_A is second countable and
therefore Lindelöf. Take a countable subcover and then complements. Set
A*=⋃_n A_n. Monotonicity gives

    K_(A*) ⊂ ⋂_n K_(A_n) = ⋂_{A countable} K_A ⊂ K_(A*).

Thus K_(A*) is the least member of this family of closed sets.

Choose a countable closed separator S in the nontrivial Polish biconnected
space C_(A*). Let B=A*∪S. The nondegenerate connected component C_B lies
in C_(A*)∖S, and therefore lies on one side of its separation. The other
side is nonempty and relatively open in C_(A*). It is the intersection of
C_(A*) with an ambient open set O. This O misses C_B and hence its ambient
closure K_B, but meets C_(A*)⊂K_(A*). Consequently K_B is a proper subset
of K_(A*), contradicting leastness.

This proves the assertion without requiring the components to lack
dispersion points. The separator S need only be relatively closed in
C_(A*); its countability is what permits the enlargement of A*.

The theorem is formalized in
[`Conj5CountableDispersion.lean`](../../lean/TopologyByExample/Theorems/PolishBiconnectedDispersion.lean)
as `exists_countable_dispersion_set_of_polishSpace_biconnected`. Its hypotheses
are precisely `PolishSpace X` and `BiconnectedSpace X`. Its targeted build,
endpoint lint and independent signature check pass, and its axioms are only
`propext`, `Classical.choice` and `Quot.sound`.

No closedness of D follows. Nevertheless, for every A⊂D,

    X_A = (X∖D) ∪ A

is Gδ Polish, because its complement D∖A is countable. Uniformly, the set
{(A,x):x∈X_A} is Gδ in 2^D×X: its complement is the countable union of the
closed rectangles {A:d∉A}×{d}. This supplies Polish parameterized subspaces
without a closedness assumption on D.

## 3. Removing finite traces on a dispersion set

Let D be any dispersion set. If there are nondegenerate connected subsets
C of X with C∩D finite, all such subsets have the same dispersion point
p∈D.

For each C, its finite set C∩D is a dispersion set in the biconnected space
C. The finite-dispersion theorem therefore gives its unique dispersion point
p_C in C∩D. Any two such subsets C and C′ meet, by biconnectedness, so
C∪C′ is connected and still has finite intersection with D. Its dispersion
point belongs to both C and C′ and is a dispersion point of both. Thus
p_C=p_C′.

Delete this common p, if the family is nonempty. The finite-removal theorem
leaves a nontrivial Polish biconnected space without a dispersion point.
Its residual dispersion set has the stronger property

    every nondegenerate connected subset meets D infinitely.

Closedness, countability and discreteness of D, when present, are preserved
in the punctured space. No assertion that the traces are cofinite is needed.

Take finite sets F_n increasing to the residual countable D after this
possible puncture. Then

    U_n = (X∖D) ∪ F_n

are increasing Gδ Polish totally disconnected subspaces with countable
complements and union X. Total disconnectedness follows from the
infinite-trace property. Thus this limit form is available for every
hypothetical counterexample, after deleting at most one point.

If D is additionally closed discrete, these spaces are open as well.
This stronger open-exhaustion conclusion uses closed
discreteness; it is not being inferred for the universal countable core.

## 4. Cantor–Bendixson reduction for a closed countable core

Suppose D is closed and countable. Let D^(α) denote its Cantor–Bendixson
derivatives and put U_α=X∖D^(α). The sets U_α are increasing open Polish
subspaces, U_0 is totally disconnected, and U_θ=X for some countable ordinal θ.

Each U_α has at most one nondegenerate connected component C_α, because two
such components would contradict biconnectedness. When it exists, C_α is
closed in U_α, hence Polish. The existing components are nested.

Let λ be the first stage whose nondegenerate component has no dispersion
point. Such a stage exists at θ. All earlier nondegenerate components have
one common dispersion point p, if there are any: for nested nondegenerate
connected subsets A⊂B, a dispersion point of B belongs to A and is a
dispersion point of A.

Work in Y=C_λ∖{p}, deleting nothing if there was no earlier component.
Then Y is again nontrivial, Polish, biconnected and without a dispersion
point. Every earlier U_α becomes totally disconnected after the same deletion.

If λ=β+1, the layer D^(β)∖D^(β+1) is closed discrete in U_λ. Its
intersection with Y is a closed countable discrete dispersion set, necessarily
infinite. Section 3 now puts a further punctured Y into the increasing-open
form displayed there.

If λ is a limit, choose β_n increasing cofinally to λ. Then

    Y∩U_(β_n)

are increasing open co-countable totally disconnected subspaces covering Y.
Equivalently, Y has decreasing closed countable dispersion sets

    K_n = Y∩D^(β_n),       ⋂_n K_n = ∅.

Consequently every counterexample with a closed countable dispersion set
would yield another such counterexample in this limit form. Only one earlier
dispersion point is removed in the ordinal argument; there is no need to
delete a sequence of changing dispersion points.

The remaining assertion is substantial: a Polish biconnected space arising
as such an increasing union should have a dispersion point. It is not a
general continuity property of connected components. Complete Polish
biconnected spaces with a dispersion point can have exactly this limit form,
even while locally totally disconnected at every point.

## 5. A continuous height in the discrete-core case

After the reduction of §3, enumerate a closed discrete core as D={d_n:n∈ℕ}.
There is a continuous h:X→[0,∞) with h(d_n)=n. For example, choose locally
finite disjoint neighborhoods of the d_n and continuous bump functions on
them, and take their locally finite weighted sum.

Every nondegenerate connected subset C meets D infinitely, so h(C) is an
unbounded interval. Therefore every sublevel {h≤t} is totally disconnected.
The image of X is [0,∞), and every positive level {h=t} is a closed separator.
Such a level meets D in at most one point; its cardinality outside D is not
controlled by this argument.

There is a further dichotomy. Write T_t={h>t}. Its nondegenerate component,
if present, is unique, and these components are nested as t increases.
If T_t has such a component with dispersion point p, every T_s with
s>h(p) must be totally disconnected: any later nondegenerate component
would be contained in the earlier one and would have to contain p.

Thus either all sufficiently high tails are totally disconnected, or every
tail has a nondegenerate component without a dispersion point. In the first
case every sufficiently high level is a closed dispersion set. In the second,
the closures of the components of T_n form nested nondegenerate closed Polish
biconnected subspaces without dispersion points and with empty intersection.
They lie in {h≥n}. A dispersion point of one of these closures would restrict
to a dispersion point of its dense connected component, which is impossible.

Neither alternative is excluded here. In particular, the first does not
supply a second countable core without a separate countability argument.

## 6. The separator-transversal route

The established separator theorem offers another universal route. Two
disjoint countable nondegenerate sets meeting every countable closed
separator can be extended, by the paired Bernstein construction, to two
disjoint connected subsets. The uncountable closed separators have cardinality
continuum and are handled in that extension.

One elementary reduction is useful but insufficient. If there is no countable
set meeting all countable closed separators, recursion of length ω₁ gives
pairwise disjoint countable closed separators: at each stage the union of
the earlier separators is countable, so a new separator can avoid it.
Conversely, if every disjoint family of such separators is countable, the
union of a maximal disjoint family is a countable transversal. An uncountable
disjoint family can be thinned to one whose members separate the same pair
of nonempty basic open sets.

It remains unproved that a punctiform Polish space with the finite-deletion
property cannot have such an uncountable disjoint family. Even proving that
would produce only one countable transversal; obtaining a second disjoint
one is a separate requirement. No regularity or splitting property of the
separator family is being assumed.

## 7. A finite-change invariant for the core traces

There is a useful distinction between connectedness and the existence of a
nondegenerate connected subspace without a dispersion point. In any T1 biconnected ambient
space, the latter property is unchanged by finite symmetric differences.

To prove this, let Y contain no nondegenerate connected subspace without a
dispersion point. It has at most one nondegenerate connected component. If
that component exists, it has a dispersion point p, and Y∖{p} is totally
disconnected; otherwise Y is totally disconnected already. Adjoining a finite
set F leaves a finite dispersion set, contained in F∪{p}. Every nondegenerate
connected component of the enlarged subspace consequently has a dispersion
point, by the finite-dispersion theorem. In the other direction, finite
deletion from a connected subspace without a dispersion point preserves its
connectedness and absence of a dispersion point.

For any countable core D, put T=X∖D and define

    P = {A⊂D : T∪A contains a nondegenerate connected subspace
                 without a dispersion point}.

This family is upward closed and unchanged by finite symmetric differences.
It contains every cofinite subset of D and no finite subset. By §2 the
parameterized family {(A,x):x∈T∪A} is Gδ in 2^D×X, so every T∪A is Polish.
If D is closed discrete, the parameterized family is open as well: near a
point d∈D use a neighborhood meeting D only at d and fix the coordinate A(d).

If P has the Baire property, the category zero-one law makes it meager or
comeager. These alternatives give the following conditional reductions.

If P is meager, choose A so that neither A nor D∖A belongs to P. Each of
T∪A and T∪(D∖A) becomes totally disconnected after at most one point
deletion. Remove both possible points from X. In the resulting Polish
biconnected space without a dispersion point, the residual A and D∖A are
two disjoint countable dispersion sets. They are closed if D was closed
discrete; no such closedness conclusion follows for an arbitrary countable D.

If P is comeager, there is a countable partition D=⋃_i A_i with every A_i
in P. Indeed, in ℕ^D the map sending a coloring to its i-th color class is
continuous, open and onto 2^D. The preimages of P are comeager, and their
countable intersection is nonempty. The resulting nondegenerate connected
components have disjoint traces on D. They need not be disjoint themselves:
their intersections can lie in the shared totally disconnected subspace T.

Neither branch is excluded here. Moreover, the Baire property of P has not
been proved. Openness of the parameterized domains is insufficient. Coding
binary continuous functions on a fixed dense sequence in T requires a
coanalytic extension condition at every point of T. This yields a Σ¹₂ upper
bound for disconnectedness of T∪A, and a safe Σ¹₃ upper bound for P.
Section 18 improves the latter bound to Π¹₂ by coding component separation
directly; neither bound supplies the Baire property in ZFC. The finite-change
invariance itself is unconditional and does not depend on these coding claims.

## 8. A minimal closed counterexample would reduce to a widely connected one

Let Y be a nontrivial T1 biconnected space without a dispersion point. If it
contains no proper closed nondegenerate connected subspace without a dispersion point,
then deleting at most one point makes it widely connected.

Every proper closed nondegenerate connected subset of Y has a dispersion
point by the hypothesis. All these dispersion points must agree. Suppose
instead that two such subsets A,B have distinct dispersion points p,q.
Their union is closed and connected, since biconnectedness makes them meet.
It has no dispersion point: such a point would belong to and disperse both
A and B, and hence equal both p and q. Therefore A∪B=Y.

There is a point a∈A∖B different from p. Otherwise A⊂B, which would force
p=q, or A∖B={p}, which would make p isolated in the nontrivial connected
space A. The totally disconnected puncture A∖{p} has a nonempty clopen
subset H avoiding a. Adjoining p makes H∪{p} closed, connected and
nondegenerate, with dispersion point p. It meets B by biconnectedness.
Consequently (H∪{p})∪B is another closed connected subspace without a
dispersion point, but it misses a. This contradicts the assumed minimality.

If there are no proper closed nondegenerate connected subsets at all, Y is
already widely connected. Otherwise let p be their common dispersion point.
The puncture Y∖{p} is connected and has no dispersion point. Every
nondegenerate connected subset C of that puncture is dense in Y: a proper
closure in Y would have dispersion point p and could not contain the
nondegenerate connected set C avoiding p. Thus Y∖{p} is widely connected.

Equivalently, any hypothetical Polish counterexample either has a proper
closed Polish counterexample inside it, or becomes widely connected after
at most one puncture. This does not establish the existence of an
inclusion-minimal closed counterexample. Intersections of decreasing closed
connected subspaces cannot be assumed to retain the required connectedness
or absence of a dispersion point.

## 9. The widely connected branch

Suppose a candidate X is widely connected. Every subspace Y of X is then
either totally disconnected or connected: if Y contains a nondegenerate
connected subset C, wideness makes C dense in X and hence dense in Y.
Every nondegenerate connected subspace is itself widely connected and has
no dispersion point. Indeed, a dispersion point would give a proper closed
nondegenerate connected subspace by adjoining the point to a nontrivial
clopen part of its puncture.

Every closed separator S of X is a dispersion set. The open sides of a
separation of X∖S are nondense, hence totally disconnected; a connected
subset of their disjoint union lies in one side. In particular the existing
countable-closed-separator theorem gives a closed countable dispersion set D
in this branch, without a minimality assumption.

Put T=X∖D. For A⊂D, the space T∪A is connected precisely when A meets every
closed separator of X contained in D. For the forward implication, a missed
separator separates this dense subspace. Conversely, a clopen partition of
T∪A has two ambient closures whose intersection is a closed separator
contained in D∖A. When T∪A is not connected, it is totally disconnected by
the preceding dichotomy.

This isolates a splitting problem for the actual separators of an arbitrary
widely connected candidate. It does not establish the needed splitting.
Moreover, two connected spaces T∪A and T∪B can still share all of T even
when A and B are disjoint. Their existence would not contradict
biconnectedness.

There is also a compact-trace restriction. For every nondegenerate connected
C⊂X, the closure of C∩D is noncompact. Otherwise let K be that compact
closure. Since D is closed and countable, so is K. The subspace Y=C∪K is
connected and widely connected, and K disperses it. A nontrivial clopen
partition of Y∖K has two closures covering Y; both are proper closed
subspaces and hence totally disconnected. Their intersection is compact
and countable. This contradicts the established obstruction to a nontrivial connected
metrizable space being the union of two closed totally disconnected sets
with compact countable intersection. Density of Y∖K here follows because
a countable set has empty interior in a nontrivial connected metric space.

Consequently, for every compact K⊂X, the space (X∖D)∪K is totally
disconnected, and D∖K remains a dispersion set. This statement uses wideness;
it is not asserted for arbitrary biconnected spaces without a dispersion
point. The residual D∖K need not be closed.

## 10. Removing countable sets with compact closure

Apply the verified puncture reduction so that X has no compact countable
closed separator. If A⊂X is countable and its ambient closure is compact,
then X∖A remains Polish, biconnected and without a dispersion point.

Here is the additional removal argument. Since X is a nontrivial connected
Polish space, X∖A is dense. If P,Q formed a nonempty clopen partition of
X∖A, their ambient closures would cover X, and

    S = closure(P) ∩ closure(Q)

would be a closed separator contained in A. It would be compact, as a
closed subset of the compact set closure(A), and countable. This contradicts
the reduction. The same argument applies to A∪F for every finite F. Thus
every finite puncture of X∖A is connected. This space is uncountable, so a
dispersion point would give a nontrivial connected totally disconnected
puncture, which is impossible. Polishness follows because A is countable,
and biconnectedness is inherited by connected subspaces.

The compact closure of A need not be countable. In particular, for a
countable dispersion set D and any compact K⊂X, deleting D∩K preserves a
candidate and leaves the residual dispersion set D∖K. This does not justify
a countable succession of such deletions: their union can contain a closed
noncompact separator. For a closed discrete D, every relatively compact
subset of D is finite, so this argument gives no extra reduction in that
case.

## 11. Compact-trace pruning for a closed countable core

The compact-trace conclusion of §9 can be obtained without wideness after
at most one puncture. Let D be a closed countable dispersion set in a
metrizable biconnected space X without a dispersion point. There is a set
F⊂D with at most one point such that, in X'=X∖F and D'=D∖F, every
nondegenerate connected C⊂X' has noncompact closure of C∩D' in X'.

For each nondegenerate connected C⊂X whose trace has compact closure, write
K_C=closure_X(C∩D). These compact sets have the finite intersection property.
To see this, take a nonempty finite family C_i and put

    K = ⋃_i K_{C_i},       Y = (⋃_i C_i) ∪ K.

Biconnectedness makes the C_i meet pairwise. Their union is connected, and
adjoining K preserves connectedness because K lies in its closure. Thus Y
is a nontrivial metrizable biconnected space. The set K is compact and
countable, since D is closed and countable, and Y∖K⊂X∖D is totally
disconnected.

Every finite clopen partition of K has a cell which disperses Y. If Y has
no dispersion point, iterate the established compact countable partition
lemma. Otherwise its dispersion point belongs to K: the compact countable
dispersion sets consisting of that point and K cannot be disjoint. Its
partition cell then disperses Y.

If ⋂_i K_{C_i} were empty, zero-dimensionality and compactness of K would
give a finite clopen partition subordinate to the cover {K∖K_{C_i}}_i.
A dispersion cell L would miss some K_{C_i}. Since
C_i∩K⊂C_i∩D⊂K_{C_i}, it would miss the nondegenerate connected set C_i,
a contradiction. This proves the finite intersection property.

If the family is nonempty, compactness of one member therefore gives a
point p belonging to every K_C. Delete p. A compact trace closure in the
punctured space would embed as a compact, hence closed, subset of X missing
p. It would equal the original ambient trace closure and contradict the
choice of p. If the family was empty, no puncture is needed. The finite
removal theorem preserves connectedness and absence of a dispersion point;
Polishness is preserved when X is Polish.

Consequently, for every compact K⊂X', the space (X'∖D')∪K is totally
disconnected, and D'∖K remains a dispersion set. Compactness here is in the
punctured space. When X is Polish, equip X' with a compatible complete metric.
Every nondegenerate connected subspace has an infinite uniformly separated subset of its trace
on D': otherwise that trace would be totally bounded and have compact
closure. The separation scale may depend on the connected subspace.

## 12. A controlled descent and its exact failure case

After at most one puncture, a hypothetical candidate is locally totally
disconnected. Indeed, there is at most one point every neighborhood of which
contains a nondegenerate connected subset: disjoint neighborhoods of two
such points would contradict biconnectedness. Delete that point if necessary,
and use X for the resulting space.

In any compatible complete metric on the resulting space, there is a
positive lower bound on the diameters of all nondegenerate connected
subsets. Otherwise take such sets C_n with diameters tending to zero and
points x_n∈C_n. Pairwise intersections give
d(x_n,x_m)≤diam(C_n)+diam(C_m), so x_n converges to some p. The sets C_n
eventually lie in every neighborhood of p, contradicting a totally
disconnected neighborhood there. Thus shrinking diameters cannot supply a
connected limit in this problem.

The uniform-scale argument is formalized as
[`exists_uniform_connected_scale`](../../lean/TopologyByExample/Wip/Conj5UniformConnectedScale.lean).
It uses pairwise distances below a positive threshold, together with the
previously formalized at-most-one-puncture local normalization. The controlled
descent below remains a separate informal argument.

There is nevertheless a useful basis-guided closed descent. Enumerate a
countable base B_n, start with C_0=X, and at stage n choose a closed
nondegenerate connected subspace of C_n without a dispersion point which
misses B_n whenever one exists. Otherwise retain C_n. Let K=⋂_n C_n.

If K contains a nondegenerate connected subspace E without a dispersion
point, its ambient closure must equal K. Otherwise some B_n meets K and
misses closure(E); that closure was an admissible choice at stage n,
contradicting the survival of K∩B_n. The same argument rules out every
proper closed nondegenerate connected no-dispersion-point subspace of K. Hence K is an
inclusion-minimal closed candidate, and §8 gives the widely connected
reduction.

Otherwise K is totally disconnected, or its unique possible nondegenerate
component has a dispersion point p. In the latter case, delete p from the
ambient space and every C_n. The finite removal theorem keeps the C_n
connected and without dispersion points, and their intersection becomes
totally disconnected. They remain closed in the punctured ambient space
and Polish. This can be one additional puncture after the local reduction.

Thus the closed-descent obstruction can be stated precisely as a decreasing
sequence of closed nondegenerate connected Polish subspaces without dispersion points
whose intersection is totally disconnected, possibly empty. This argument
does not rule out such a sequence or produce two disjoint connected subsets.

## 13. A closed core from a countable-to-one real map

There is a stronger core theorem under an additional hypothesis:

> If a biconnected metrizable space admits a continuous countable-to-one
> real-valued map, it has a closed countable dispersion set.

Neither completeness nor separability is needed for this implication. It
does not establish that a hypothetical Polish counterexample admits such a
map, or that its closed countable dispersion set is compact.

Compose the map with a homeomorphism from the real line onto (-1,1), and
write g for the resulting map. Every nondegenerate connected subset C has
a nondegenerate interval image g(C): otherwise C would lie in a countable
fiber, and countable metrizable spaces are totally disconnected. By
biconnectedness, any two such subsets intersect, so their image intervals
intersect as well.

The closures of these intervals in [-1,1] are compact intervals. Pairwise
intersection implies finite intersection for intervals, and compactness
therefore gives a point c common to all these closures. Put

    L = {c} ∪ {c + 1/n : n ≥ 1} ∪ {c - 1/n : n ≥ 1}.

This is a closed countable subset of the real line. Every nondegenerate
interval whose closure contains c meets L. If the interval contains c this
is immediate; otherwise c is an endpoint, and sufficiently late terms of
the appropriate one-sided sequence lie in the interval. This also covers
c=1 or c=-1, when c itself is outside the range of g.

Consequently D=g⁻¹(L) is closed and countable, and every nondegenerate
connected subset meets D. Thus D is a dispersion set. Compactness of L
does not imply compactness of its preimage D. If there are no nondegenerate
connected subsets, the empty dispersion set suffices instead.

This proof has received two independent mathematical checks and is now
formalized in
[`Conj5ClosedCoreMap`](../../lean/TopologyByExample/Wip/Conj5ClosedCoreMap.lean).
The endpoint is `exists_closed_countable_dispersion_of_metrizable_countable_to_one_real_map`;
the formal proof also establishes the implication for completely regular
$T_1$ spaces. The general countable-to-one-map question and the existence
of such a map on an arbitrary Polish candidate remain unresolved.

## 14. A universal closed perfect dispersion set

The extra real-map hypothesis can be removed if the closed dispersion set
is allowed to be uncountable. More precisely, after deleting at most two
points, every hypothetical Polish counterexample has a dense countable
dispersion set D and a disjoint closed, nowhere dense, perfect, totally
disconnected dispersion set P. Every nondegenerate connected subset meets
P uncountably. The resulting space remains Polish, biconnected and without
a dispersion point.

Start with the countable dispersion set from §2 and enlarge it by a
countable dense subset. Apply §3, deleting at most one point, so that every
nondegenerate connected subset meets the residual D infinitely. The residual
D is still dense and countable.

There is a bounded continuous real function f injective on D. Indeed,
C_b(X,ℝ), with the supremum norm, is a Banach space. For each distinct pair
d,e in D, the condition f(d)≠f(e) defines an open dense subset: bounded
continuous functions separate metric points, and an arbitrarily small
multiple of a separating function breaks equality. There are only countably
many pairs, so the Baire theorem supplies f. Compose with a bounded strictly
increasing function to arrange f(X)⊂(-1,1).

Every fiber of f is totally disconnected. A nondegenerate connected subset
of a fiber would meet D infinitely, whereas injectivity on D allows at most
one such point. Thus every nondegenerate connected subset C has a
nondegenerate interval image f(C). As in §13, biconnectedness and compactness
give c∈[-1,1] lying in the closure of every one of these intervals.

Choose pairwise disjoint small intervals on each side of c, approaching c,
and place a nonempty Cantor set in each interval, avoiding the countable
set f(D). Such Cantor sets can be chosen by the usual nested-interval
construction avoiding an enumeration of f(D). Let L be their union together
with c. Arrange that c is the only possible accumulation point of the
collection of intervals. Then L is compact, perfect and totally disconnected,
and L∩f(D)⊂{c}. For example, total disconnectedness follows because the
countably many nowhere dense Cantor blocks and the singleton c contain no
interval. Blocks outside (-1,1) cause no problem when c is an endpoint.

Every nondegenerate interval whose closure contains c contains an entire
Cantor block on at least one side. Therefore K=f⁻¹(L) is closed, and every
nondegenerate connected C meets K uncountably: f(C∩K) contains such a block.
Also K is totally disconnected, since any connected subset of K has constant
image in L and then lies in a totally disconnected fiber. Finally K∩D has
at most one point.

Delete that possible common point from the ambient space, and write X'
for the result and K',D' for the residual sets. This is the second possible
puncture. The finite-removal theorem preserves all the candidate hypotheses.
The set K' is closed and totally disconnected, D' is dense and countable,
and they are disjoint dispersion sets. Every nondegenerate connected subset
of X' still meets K' uncountably.

Let P be the set of condensation points of K': those points of K' whose
every neighborhood meets K' uncountably. This set is closed in X', because
K' is closed. Its complement in K' is countable: a countable base supplies
countably many countable intersections covering all non-condensation points.
It has no isolated points, since an isolated point of P would have a
neighborhood meeting K' only in that point and the countable remainder.
Thus P is perfect and totally disconnected. Removing the countable remainder
from K' leaves the trace of every nondegenerate connected subset uncountable,
so P is still a dispersion set. Disjointness from the dense set D' makes P
nowhere dense.

In particular, X'∖P is an open dense totally disconnected Polish subspace
containing the countable dense dispersion set D'. Passing from K' to P
changes only the chosen dispersion set; it requires no further ambient
puncture. This does not make D' closed or P countable, compact or
zero-dimensional. Those distinctions remain obstacles to an impossibility
proof. The argument has received two independent mathematical checks and is
now formalized in
[`Conj5PerfectCore`](../../lean/TopologyByExample/Wip/Conj5PerfectCore.lean),
with endpoint `exists_perfect_core_after_two_punctures`. Its five modules
construct the separating bounded continuous function, normalize the finite
traces, choose the real compact blocks, and extract the perfect kernel.
The endpoint includes the bound of two deletions, the residual candidate
hypotheses, and the uncountable-trace conclusion.

## 15. Localizing the countable core: a precise alternative

Fix X,D,P in the form supplied by §14. The next localization question is
whether a countable subset of P can be a dispersion set. There is the
following alternative, allowing at most one further puncture in its first
branch:

* X, or X with one point outside P deleted, has a countable dispersion set
  contained in P; or
* X has a nondegenerate Polish biconnected subspace Y such that every
  countable deletion from P∩Y leaves Y connected and without a dispersion
  point.

To prove this, first suppose no countable A⊂P disperses X. For each such A,
let C_A be the unique nondegenerate component of X∖A. If C_A has dispersion
point q, then A∪{q} disperses X: every nondegenerate connected subset of X∖A
lies in that component. When q∈P this gives the first branch in X itself.
When q∉P, puncture q instead. The resulting ambient space remains Polish,
biconnected and without a dispersion point, and A⊂P disperses it.

Otherwise all the C_A lack dispersion points. Set K_A=closure_X(C_A).
These closed sets decrease when A increases. The same Lindelöf argument as
in §2 supplies a countable A*⊂P for which K*=K_(A*) is the least K_A. For
every countable A⊂P one has

    C_A = K_A ∖ A,

because C_A is closed in X∖A. Hence, with Y=C_(A*), any countable B⊂P∩Y
satisfies

    Y ∖ B = K* ∖ (A*∪B) = C_(A*∪B).

This is connected and has no dispersion point, proving the second branch.
The subspace Y is Polish because it is a component of the Polish space
X∖A*. Its inherited countable core D∩Y need not be dense in Y. The set P∩Y
is closed and totally disconnected and remains a dispersion set, but its
relative perfectness and empty interior are not being inferred.

In this second branch, every countable closed separator S of Y meets Y∖P
infinitely. Delete the countable set S∩P first; the result remains connected
and without a dispersion point. If S∖P were finite, deleting it would
disconnect that space, contrary to finite-removal connectedness. This gives
infinite traces in the open totally disconnected part, not a splitting or
transversal theorem for those traces.

There is also an exact limit to what a partition of P alone achieves here.
Partition P∩Y into two Bernstein sets P_0,P_1, each meeting every nonempty
compact perfect subset of P∩Y. This is possible since P∩Y is an uncountable
Polish space: if it were countable, deleting it would leave a connected
nondegenerate totally disconnected space. Put

    Y_i = (Y∖P) ∪ P_i.

Both Y_i are connected and lack dispersion points. Each is dense in Y:
an open set missing Y∖P is an uncountable open Polish subspace of the
connected space Y, and contains a compact perfect subset of P∩Y. A
separation of Y_i would have a closed interface in Y disjoint from Y_i.
That interface lies in P∩Y and must be countable, since an uncountable
closed Polish set contains a compact perfect subset. The interface would
then contradict connectedness after countable P-deletion. The same argument
for Y_i∖{q}, inside Y∖{q}, uses connectedness after a countable P-deletion
followed by one puncture, and proves the no-dispersion-point assertion.

This does not contradict biconnectedness: the two sets share all of Y∖P.
They are also not Polish, since their traces on the closed set P∩Y are
non-Borel Bernstein sets. A proof must still control the common open totally
disconnected part. Neither this localization alternative nor the Bernstein
extension supplies the missing countable closed core or two disjoint
connected subsets. The alternative and the extension have received
independent mathematical checks and remain informal.

## 16. A countable dispersion set inside a Polish intersection

The interaction of two connected subspaces satisfies a stronger universal
restriction:

> If C₀ and C₁ are nondegenerate connected Polish subspaces of a
> biconnected space, then C₀∩C₁ contains a countable dispersion set for at
> least one of C₀ and C₁.

The ambient space need not be Polish, and neither closedness of the two
subspaces nor absence of dispersion points is required. All closures below
are taken within the indicated Polish subspace.

Write I=C₀∩C₁. Suppose neither subspace has a countable dispersion set
contained in I. For each i and countable A⊂I, let Nᵢ(A) be the unique
nondegenerate component of Cᵢ∖A, and put

    Fᵢ(A) = closure_(Cᵢ)(Nᵢ(A)).

Existence follows from the assumed failure of a countable dispersion set;
uniqueness follows from biconnectedness. These components are Polish, and
the closed sets Fᵢ(A) decrease as A increases. The Lindelöf argument from
§2 gives a countable Aᵢ*⊂I for which Fᵢ(Aᵢ*) is the least member of this
family. Relative closedness of components gives the exact identity

    Nᵢ(A) = Fᵢ(A) ∖ A.

Consequently, Yᵢ=Nᵢ(Aᵢ*) is a nondegenerate connected Polish space such that,
for every countable B⊂I∩Yᵢ,

    Yᵢ ∖ B = Nᵢ(Aᵢ*∪B)

is connected and nondegenerate. Unlike the partition in §15, the next step
will allocate the entire overlap between two different spaces.

Retain every point of Yᵢ∖Y₁₋ᵢ on side i, and partition Y₀∩Y₁ between the
two sides. This can be done so that each resulting Zᵢ⊂Yᵢ meets every
nonempty compact perfect subset of Yᵢ. Indeed, there are at most continuum
many such requirements. A compact perfect set meeting the exclusive part
of its side is already met. Every remaining requirement lies wholly in
the overlap and has continuum cardinality. Enumerate these requirements
and assign a fresh point to the requested side at each stage. Fewer than
continuum points have been assigned at each stage, regardless of whether
the continuum is regular. Allocate the remaining overlap arbitrarily.

The resulting Z₀ and Z₁ are disjoint. Each is dense in Yᵢ, since every
nonempty open subset of a nondegenerate connected Polish space contains
a nonempty compact perfect subset. In particular, each Zᵢ is nondegenerate.

If Zᵢ had a nontrivial separation U,V, its density would make their
closures in Yᵢ cover Yᵢ. The interface

    S = closure_(Yᵢ)(U) ∩ closure_(Yᵢ)(V)

would be closed in Yᵢ, disjoint from Zᵢ, and contained in the deleted
overlap, hence in I∩Yᵢ. It must be countable: otherwise the perfect-set
theorem would supply a nonempty compact perfect subset of S that Zᵢ was
required to meet. The two closure complements then separate Yᵢ∖S,
contradicting its connectedness after countable I-deletion. Thus both Zᵢ
are connected. Their disjointness contradicts biconnectedness and proves
the stated restriction.

In particular, if two nondegenerate connected Polish subspaces have
disjoint traces on a proposed countable dispersion set D, their common
part outside D contains a countable dispersion set for at least one of
them. This holds even when their intersection is uncountable. It does
not say that this new set disperses both subspaces or the ambient space,
and does not make it closed or finite. The proof therefore strengthens
the universal intersection restriction without yet producing a dispersion
point or settling the conjecture.

The theorem is now formalized in
[`Conj5IntersectionDispersion.lean`](../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5IntersectionDispersion.lean)
as `exists_countable_dispersion_subset_inter_of_polish_biconnected`.
The Lean statement also covers degenerate connected subspaces, where the
empty dispersion set suffices. It assumes only biconnectedness of the
ambient space and Polishness and preconnectedness of the two subspaces.
Its targeted warning-free build, endpoint lint and independent signature
check pass; its axioms are exactly `propext`, `Classical.choice` and
`Quot.sound`. The
[formalization record](conjecture-5-formalization.md#verification-of-the-intersection-dispersion-theorem)
gives the validation scope and input fingerprint.

## 17. Two disjoint countable cores or a free ultrafilter

The intersection theorem gives a further alternative. Either some
nondegenerate connected Polish subspace of X without a dispersion point
has two disjoint countable dispersion sets, or, after deleting at most one
point, there is a countable dispersion set D and a free ultrafilter U on D
with the following exact property:

    (X∖D) ∪ A is totally disconnected  ⇔  A∉U,       for A⊂D.

When A∈U, the restoration has a nondegenerate component without a dispersion
point. In this alternative, the subsets of D which disperse X are exactly
the members of U. Neither alternative is presently excluded.

Start with any countable dispersion set D supplied by §2, put T=X∖D, and
define

    Y_A = T ∪ A,
    P = {A⊂D : Y_A has a nondegenerate component without a dispersion point}.

Every Y_A is Polish and has at most one nondegenerate component. The family
P is upward closed and invariant under finite changes, as in §7. It contains
all cofinite subsets of D and no finite subset. If A∉P, deleting at most
one point makes Y_A totally disconnected: either it already is, or its
unique nondegenerate component has a dispersion point.

Suppose A,B∈P but I=A∩B∉P. Choose a set F of at most one point for which
Y_I∖F is totally disconnected. Let C_A,C_B be the indicated components.
Their finite punctures remain nondegenerate connected Polish spaces without
dispersion points. Apply §16 to C_A∖F and C_B∖F. It supplies a countable set
E in their intersection which disperses one of these punctured components;
call that component C.
There is a second countable dispersion set in C,

    Q = C ∩ (D∖I).

Indeed, C∖Q⊂Y_I∖F is totally disconnected. Also E⊂Y_I∖F, so E and Q are
disjoint. This produces the first alternative.

If neither A nor D∖A belongs to P, delete the at most two dispersion points
of their possible nondegenerate components. The residual ambient space
remains a Polish counterexample, and the residual parts of A and D∖A are
two disjoint countable dispersion sets. Thus, unless the first alternative
already holds, P is closed under finite intersections and contains at least
one side of every complementary pair. Since it does not contain the empty
set, it contains exactly one side. It is therefore a free ultrafilter.

There is one remaining normalization in this ultrafilter case. All
nondegenerate components arising from P-small restorations have the same
dispersion point p, if any exist. For two such components, their connected
union lies in the restoration for the union of their two small supports.
That union of supports is still small. Its nondegenerate component has a
dispersion point, which must also be the unique dispersion point of both
smaller connected subspaces. Hence the point is common to the entire
family.

Delete this p if necessary. Small restorations now become totally
disconnected, while large restorations retain nondegenerate components
without dispersion points by finite-removal connectedness. Restrict the
ultrafilter to the residual D and rename the resulting space and core X,D.
This proves the displayed equivalence. Finally,

    X∖A = (X∖D) ∪ (D∖A)

shows that A⊂D disperses X exactly when A belongs to the ultrafilter.

This normal form also controls arbitrary connected subsets, not just
Polish ones. If C⊂X is nondegenerate and connected, then C∩D∈U: otherwise
the restoration with support C∩D would be totally disconnected while
containing C. Thus C contains a countable dispersion set for the entire
ambient space. Every finite family of nondegenerate connected subsets has
an ultrafilter-large, hence infinite, common trace on D.

In particular, the normalized space contains no nondegenerate connected
subspace with a dispersion point. If such a subspace C had dispersion
point p, partition C∖{p} into two nonempty clopen parts H,K. Connectedness
of C implies that H∪{p} and K∪{p} are both connected: a clopen part of
either one missing p would be clopen in C. These two nondegenerate
connected subsets intersect only at p, contradicting the infinite common
trace just proved.

This alternative does not justify choosing a minimal countable dispersion
set. At a decreasing limit of dispersion sets, all earlier complements
can be totally disconnected, leaving no nondegenerate connected subspaces
to which §16 could be applied before the limit. Nor has the ultrafilter
been shown to have the Baire property. The argument is a universal
restriction on a hypothetical counterexample, not an impossibility proof.
The complete alternative and the consequences above are formalized in
[`Conj5Restoration`](../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5Restoration.lean),
with endpoint `two_cores_or_free_ultrafilter`. The definitions and normalization
are split into the accompanying `Basic`, `Filter`, `Normalization`, and
`Splitting` modules. The proof uses only the standard logical axioms;
neither branch of the alternative has been ruled out.

## 18. Countable transfinite certificates for component separation

There is a better descriptive bound for the restoration family in §17:
P is Π¹₂, with the Polish space and countable core allowed as parameters.
Consequently, if P is an ultrafilter, it is Δ¹₂. This does not establish
the Baire property in ZFC.

First consider two points x,y of a Borel subspace Y of a fixed Polish
space. They belong to different components exactly when there is a
countable well-ordered sequence of relatively closed subsets of Y with
the following properties:

* the first set is Y and every set contains x;
* at a successor stage, the new set is clopen in the preceding set;
* at a limit stage, the set is the intersection of its predecessors;
* the last set excludes y.

Such a sequence cannot separate points of one connected component: that
component remains in the chosen side at each successor and survives every
intersection. Conversely, iterate the operation of taking the
quasicomponent of x inside the current closed set, using intersections
at limits. This stabilizes at a countable stage. A strict decrease removes
a basic open set meeting the old closed set but missing the new one, and
the same basic open set cannot witness two decreases. A countable base
therefore rules out strict decreases through all countable ordinals.
At stabilization the surviving set has no nontrivial clopen partition,
so it is the connected component of x.

Each quasicomponent in this process is an intersection of countably many
clopen sets: apply Lindelöfness to the union of their complements in the
current second-countable space. Replace that step by the successive finite
intersections of these clopen sets, followed by their limit. The resulting
sequence is still indexed by a countable ordinal and has precisely the
certificate form above. No uniform bound on the ordinals for different
pairs or domains is being asserted.

The certificate has a coanalytic validity condition. Code its countable
well-order, the ambient closed sets whose traces give the successive
relatively closed sets, and the closed opposite sides of successor
partitions. Well-foundedness is coanalytic. The successor partition
equalities and limit intersection equalities are universal conditions on
points of the fixed Polish ambient space, with Borel membership tests.
All the remaining requirements are Borel or of the same universal form.
Existence of a certificate is therefore Σ¹₂, and being in the same
component is Π¹₂. This construction is uniform in the Borel family of
restorations Y_A=T∪A and their single-point punctures.

Fix an enumeration of the countable dispersion set D. Let Q(Y) mean that
two distinct points of D∩Y lie in the same connected component of Y.
This is a countable union of Π¹₂ conditions and hence Π¹₂. For the
restorations one has the exact equivalence

    A∈P  ⇔  Q(Y_A) and, for every x∈X, Q(Y_A∖{x}).

For the forward implication, the nondegenerate component without a
dispersion point remains connected and without a dispersion point after
any puncture. It meets D infinitely: a finite D-trace would be a finite
dispersion set for that component, forcing it to have a dispersion point.
Thus the required two points of D exist after every puncture.

Conversely, Q(Y_A) supplies a nondegenerate component, unique by
biconnectedness. If that component had dispersion point p, then Y_A∖{p}
would be totally disconnected and Q would fail there. The component must
therefore have no dispersion point. Quantifying universally over x in
the displayed formula preserves Π¹₂, proving the claimed bound for P.
This argument does not require finite-trace pruning of the original core.

In the ultrafilter case, complementation on D takes P to its complement.
Since complementation is continuous, the complement of P is also Π¹₂;
thus P is both Σ¹₂ and Π¹₂. This is a definability restriction, not a
regularity conclusion. A free ultrafilter cannot have the Baire property:
finite-change invariance would make it meager or comeager, whereas
complementation exchanges it with its set-theoretic complement. Either
possibility contradicts the Baire theorem for 2^D. Accordingly, whenever
the restoration family has the Baire property, §17 yields a Polish
subcandidate with two disjoint countable dispersion sets. That case
remains unresolved.

The [certificate](../../lean/TopologyByExample/Theorems/ConnectedCuts/ComponentCertificate.lean)
and the [upper bound](../../lean/TopologyByExample/Theorems/ConnectedCuts/ConnectedFibers.lean)
are formalised. Neither component incidence nor the assignment of a maximal
component has been shown Borel.

The general Π¹₂ bound is sharp. Debs and Saint Raymond, *The descriptive
complexity of connectedness in Polish spaces*, Fundamenta Mathematicae
249 (2020), 261–286, prove Π¹₂-completeness for connected closed subspaces
in Theorem 4.2 of the
[author's paper](https://webusers.imj-prg.fr/~jean.saint-raymond/preprints/Connect.pdf).
Their marked-pair construction also gives the following deduction about
ordinary component membership, rather than arc or continuum membership.

In that construction the parameter space B is compact and zero-dimensional,
the joint membership set

    Z = {(K,u) : K∈B and u∈Φ(K)}

is Gδ in a compact metric product, and two fixed points v₀,v₁ belong to
every fiber. Their membership in one component is equivalent to a
Π¹₂-complete condition on K: positive fibers are connected, while a clopen
partition of a negative fiber separates the marked points. See Lemma 3.6
and Lemmas 4.5–4.6, on pages 6 and 8–9 of the author PDF. Every connected
subset of Z lies in one parameter fiber. Hence
K↦((K,v₀),(K,v₁)) continuously reduces that complete condition to component
membership in the fixed Polish space Z. Together with the preceding upper
bound, this makes the latter relation Π¹₂-complete. This fixed-space
conclusion is a deduction from the explicit construction.

Thus uniform Polishness alone cannot make component incidence analytic.
The example does not decide our special family: every fiber contains two
disjoint arcs, and some pairs of fibers have uncountable symmetric
difference. Biconnectedness and the countable-deletion form remain essential
possible sources of a stronger bound. This targeted source check and the
fixed-space deduction are informal; no sharper complexity assertion about
totally disconnected closed subspaces is inferred from them.

## 19. A pseudointersection controls one component limit

There is a conditional way to make the closed-hull argument survive a
countable limit in the ultrafilter alternative of §17. Recall that a free
ultrafilter U on a countable set is a **P-point** if every sequence
A_n∈U has a pseudointersection B∈U: the difference B∖A_n is finite for
every n. This property has not been established for the ultrafilter arising
from a hypothetical counterexample.

> If the normalized ultrafilter in §17 is a P-point, some nondegenerate
> connected Polish subspace without a dispersion point, followed by at
> most one puncture, has a closed discrete countable dispersion set.

The reduction also gives an exact restoration property. In the resulting
space Z with closed discrete core E and the restricted ultrafilter V,

    (Z∖E) ∪ A is connected without a dispersion point if A∈V,
    (Z∖E) ∪ A is totally disconnected if A∉V.

The positive restorations here are the whole indicated subspaces, rather
than merely subspaces with a nondegenerate component. The closed-discrete
case itself remains unresolved.

Start with the normalized X,D,U of §17. For A∈U let C_A be the unique
nondegenerate component of (X∖D)∪A, and put F_A=closure_X(C_A). If
A∖B is finite, then C_A∖(A∖B) is connected, nondegenerate and dense in
C_A. It lies in the restoration supported on B, so lies in C_B. Therefore

    A ⊂* B  ⇒  F_A ⊂ F_B,       for A,B∈U.

Second countability supplies A_n∈U such that

    ⋂_{A∈U} F_A = ⋂_n F_(A_n).

Choose a U-large pseudointersection B of the A_n. The displayed monotonicity
makes F_B the least member of the family. In particular, F_A=F_B whenever
A∈U and A⊂B. The component is closed in its restoration, so

    C_A = F_A ∖ (D∖A).

Set Z=C_B and D'=D∩Z. Section 17 gives D'∈U. For every U-large A⊂D',
the two preceding identities now give the exact equality

    C_A = (Z∖D') ∪ A.

This proves the positive restoration assertion in Z. Small restorations
are totally disconnected because they lie in the corresponding small
restorations of X. Thus the restriction of U to D' has the asserted exact
property, before any closedness of the core is obtained.

Every countable dispersion set in a nontrivial connected Polish space
contains a countable closed separator. Indeed, its complement is a dense,
nontrivial totally disconnected subspace. Choose a nontrivial clopen
partition of that complement. The intersection of the two ambient
closures is a closed separator contained in the dispersion set.

Apply this to D' in Z, obtaining S⊂D' closed and countable. Since Z∖S is
disconnected, exact restoration implies D'∖S∉U, hence S∈U. It follows
that S disperses Z. Restricting the ultrafilter to S retains exact
restoration: for A⊂S the corresponding support on D' is
(D'∖S)∪A, and D'∖S is U-small. Restriction to a large subset also
preserves the P-point property.

It remains to make this closed countable core discrete. The ultrafilter
on S has at most one limit in the Hausdorff space Z, and any limit belongs
to S because S is closed. If it has a limit p, delete p. This preserves
Polishness, biconnectedness and absence of dispersion points. It also
preserves exact restoration: positive restorations remain connected
without dispersion points after the puncture, and negative ones remain
totally disconnected. The residual ultrafilter has no limit in the
punctured space. If there was no limit, no puncture is needed.

Use Z,S,U for the resulting objects. For every s∈S choose a relative
neighborhood N_s in S which is U-small; such a neighborhood exists since
U does not converge to s. Apply the P-point property to the countable
family S∖N_s. It gives E∈U with E∩N_s finite for every s. Consequently E
is locally finite in S and hence closed discrete there. Since S is closed
in Z, E is closed discrete in Z as well. Being U-large, it is a dispersion
set. Restriction once more gives the exact restoration property stated
above.

This argument has received an independent mathematical check and remains
informal. It does not prove that the ultrafilter is a P-point, rule out
the resulting closed discrete core, or settle the alternative of two
disjoint countable cores. Its use of a pseudointersection is what justifies
the least-hull step; mere pointwise countability of component-separation
ranks supplies no replacement for that hypothesis.

## 20. Clopen subsets give closed connected subspaces in the exact form

Assume the exact restoration property from §19: Z is Polish and
biconnected, E is a closed countable dispersion set, V is a free
ultrafilter on E, and, with T=Z∖E,

    T∪A is connected without a dispersion point when A∈V,
    T∪A is totally disconnected when A∉V.

The conclusions below require neither discreteness of E nor that V be a
P-point. Closedness of E makes T open; countability makes T dense in the
crowded Polish space Z.

> For every nonempty proper clopen H⊂T, its closure in Z is a proper
> closed nondegenerate connected Polish subspace without a dispersion
> point. It retains the exact restoration rule on E∩closure_Z(H).

First, every nondegenerate connected subset C⊂Z has V-large E-trace:
otherwise it lies in the totally disconnected restoration T∪(C∩E).
Hence every finite family of nondegenerate connected subsets has an
infinite common trace on E. As in §17, this excludes every nondegenerate
connected subspace with a dispersion point: its two connected arms would
intersect only at that point.

For a nonempty proper clopen H⊂T put

    S_H = closure_Z(H) ∩ closure_Z(T∖H),
    E_H = E ∩ closure_Z(H).

The closed separator S_H lies in E. Its complement is disconnected, so
exact restoration implies S_H∈V. Thus E_H∈V as well. Since H is closed in
T, its ambient closure is exactly H∪E_H.

Let A⊂E_H be V-large. The subspace P=H∪A is closed in the connected
restoration Y_A=T∪A, and H is dense in P. Suppose P had a nontrivial
clopen partition P_0,P_1. Relabel the two parts so that B=P_0∩A is
V-large. Both parts meet H because H is dense in P. In the connected
restoration Y_B, the set

    P_1∩Y_B = P_1∩H

is nonempty and proper. It is closed because P_1 is closed in P and P
is closed in Y_A. It is open because P_1 is relatively open in P and H
is open in Y_A. This contradiction proves that H∪A is connected. It has
no dispersion point by the preceding trace argument. For V-small A,
the subspace H∪A is totally disconnected because it lies in Y_A.

Taking A=E_H proves the claim. The closure is proper because it misses
the nonempty ambient-open set T∖H. It is Polish because it is closed
in Z, and E_H remains closed countable. If E was discrete, E_H remains
discrete as well. The restricted ultrafilter retains
exact restoration; if V was a P-point, its restriction still is one.

There is also a precise obstruction to a countable refinement of clopen
sets. The supports S_H form a cofinal base for V under inclusion. Indeed,
if B∈V, the small restoration Z∖B is nontrivial and totally disconnected.
A nontrivial clopen partition of it restricts nontrivially to the dense
T, and the resulting boundary support S_H is contained in B.

Consequently Clop(T) cannot have a countable algebraic π-base: a countable
family of nonempty clopens H_n such that every nonempty clopen contains
one of them. Discard T itself from such a proposed family. For each
nontrivial clopen H, choose H_n⊂H and H_m⊂T∖H. Then

    S_(H_n) ∩ S_(H_m) ⊂ S_H.

All these pairwise intersections are V-large. Cofinality of the S_H would
therefore give V a countable base, impossible for a free ultrafilter on
a countable set. One can see the last fact by choosing distinct points
from successive finite intersections of a proposed base and splitting
that sequence into two colors; every base member meets both colors,
so neither color can contain a base member.

Polishness alone does not provide the missing algebraic π-base. The
[tree construction in §11 of the cut-algebra note](conjecture-5-separable-cut-algebras.md#11-a-polish-dispersion-point-puncture-without-a-countable-clopen-π-base)
gives a totally disconnected Polish space without one, even as the
puncture of a Polish dispersion-point space. That construction has been
rechecked against this exact definition.

The closed-subspace and boundary-support arguments have received
independent mathematical checks and remain informal. They give proper
closed connected subspaces on both sides of every clopen partition of T,
but not connectedness of a countable intersection of such subspaces.
A pseudointersection of their E-traces does not supply that conclusion:
the subspaces also have different totally disconnected parts H, so the
least-hull argument of §19 does not apply to them. The exact form and
the main separable question remain unresolved.

## 21. The widely connected case has two closed countable cores

The closed-cell argument eliminates the ultrafilter alternative in a
widely connected space, without the P-point hypothesis of §19.

> Every nontrivial Polish widely connected biconnected space without a
> dispersion point has a co-countable connected Polish subspace with two
> disjoint closed countable dispersion sets. This subspace remains widely
> connected and has no dispersion point.

Start with a countable dispersion set, supplied by §2. As in §19 it
contains a closed countable separator D. In a widely connected space
every closed separator is a dispersion set: any connected subset of its
complement lies on one side of the separation and therefore misses the
other nonempty ambient-open side. Such a subset cannot be nondegenerate,
since every nondegenerate connected subset is dense. Thus D is a closed
countable core.

Apply §17 using D. Every nondegenerate component C_A of a restoration
Y_A=(X∖D)∪A is dense in X by wideness. It is also closed in Y_A, so
C_A=Y_A. Consequently, in either construction of two disjoint countable
cores in §17, the resulting candidate is co-countable in X: it is a
finite puncture either of an entire restoration or of X itself. Wideness
passes to this connected subspace. Replace each of its two countable
cores by a closed separator contained in it. Those separators still
disperse the subspace by wideness, and they remain disjoint.

It remains to exclude the ultrafilter branch. After its possible
one-point normalization puncture, D remains closed in the residual
space Z. Wideness again makes every positive restoration connected in
its entirety. Thus Z,D and the ultrafilter satisfy §20, with no need
for §19. The complement T=Z∖D is nontrivial and totally disconnected,
so it has a nonempty proper clopen subset H. Section 20 makes the
closure of H a proper closed nondegenerate connected subset of Z.
This contradicts wideness and excludes that branch.

This reduction and the weakening of §20 to a closed countable core
have received an independent mathematical check. They remain informal.
Two disjoint closed countable cores have not been ruled out, and no
widely connected subcandidate has been obtained in the general case:
the possible totally disconnected limit in §12 remains an obstruction.

## 22. What failure of closed countable cores would force

There is a further universal alternative for the closed-countable-core
question. Assume that no nondegenerate connected Polish subspace of X
without a dispersion point has a closed countable dispersion set. For
every closed countable S⊂X, let Q_S be the unique nondegenerate component
of X∖S and put

    F_S = closure_X(Q_S),       K_X = ⋂_{S closed countable} F_S.

These components exist and have no dispersion point. Otherwise S, or S
together with the dispersion point of the unique possible nondegenerate
component, would be a closed countable dispersion set of X.

> Under the stated failure hypothesis, K_X is a proper closed uncountable
> subset of X. After deleting at most one point outside K_X, it is a
> dispersion set. In the residual space every closed countable deletion
> S retains a nondegenerate component without a dispersion point containing
> K_X∖S, and the canonical intersection defining K_X is unchanged.

Moreover, for every nondegenerate connected Polish subspace Y⊂X without
a dispersion point, its own canonical intersection K_Y is uncountable and

    K_Y ⊂ Y ∩ K_X.

Neither connectedness nor total disconnectedness of K_X is asserted.

The key observation concerns a descent obtained by deleting closed
countable sets. Suppose C_0=X and C_n are decreasing closed nondegenerate
connected subspaces. Let R_n⊂C_n be closed and countable, and suppose
C_(n+1) is the ambient closure of the unique nondegenerate component of
C_n∖R_n. Put L=⋂_n C_n and R=⋃_n R_n. Then

    R ∩ (X∖L) is closed in X∖L and disperses X∖L.

Indeed, outside L some open neighborhood misses C_n and therefore misses
every R_m with m≥n. Only a finite union of closed sets remains there,
which proves relative closedness. If a nondegenerate connected set avoids
R, induction puts it in every C_n: inside C_n∖R_n it must meet the
specified nondegenerate component by biconnectedness, and therefore lie
in that component. It is consequently contained in L. This proves the
dispersion assertion. In particular, an empty-intersection descent of
this form gives a closed countable dispersion set of X.

Apply this observation to the family F_S. It is decreasing as S grows.
Lindelöfness of the union of its open complements supplies a sequence of
closed countable sets S_n such that K_X=⋂_n F_(S_n). Set

    T_n = ⋃_{j≤n} S_j,       C_0=X,
    C_(n+1)=F_(T_n),         R_n=T_n∩C_n.

The sets C_n decrease, their intersection is exactly K_X, and Q_(T_n)
is the unique nondegenerate component of C_n∖R_n. To check the last
assertion, Q_(T_n) is contained in C_n, while C_n∖R_n is contained in
X∖T_n; the components therefore agree. Each C_n has no dispersion point:
a dispersion point of the closure of Q_(T_n) would also be a dispersion
point of its dense connected subset Q_(T_n).

Thus the open Polish space X∖K_X has a closed countable dispersion set.
If it had a nondegenerate component Y without a dispersion point,
restricting that set to Y would give the forbidden closed countable
dispersion set in a connected Polish subspace. Otherwise its unique
possible nondegenerate component has a dispersion point p. Delete p if
necessary. Since p lies outside K_X, the set K_X is unchanged and now
disperses the residual candidate. It cannot be countable, by the standing
failure hypothesis. In particular it is nonempty.

It is proper as well. Choose a countable closed separator S of X. The
component Q_S lies on one side of a separation of X∖S, and F_S misses
the nonempty ambient-open opposite side. Since K_X⊂F_S, K_X≠X.

Relative closedness of components gives Q_S=F_S∖S, so the defining
intersection already implies K_X∖S⊂Q_S. This conclusion persists under
the possible puncture: if S is closed and countable in X∖{p}, then
S∪{p} is closed and countable in X, and the two punctured spaces are
identical. Taking relative closures proves one inclusion between their
canonical intersections. For the reverse inclusion, restrict each
original closed countable S to X∖{p} and use
F_(S∪{p})⊂F_S. The canonical intersection is therefore still K_X.

Finally, the failure hypothesis passes to every Y in the statement.
For any ambient closed countable S, the component surviving deletion of
S∩Y from Y is contained in Q_S. Its closure in Y is consequently
contained in F_S∩Y. Intersecting over the relative closed countable sets
defining K_Y proves K_Y⊂K_X∩Y. Applying the preceding argument to Y
proves that K_Y is uncountable.

The [formal descent argument](../../lean/TopologyByExample/Theorems/ConnectedCuts/ClosedDescent.lean)
controls descents obtained from closed countable deletions, and
it does not realize the arbitrary closed choices in §12 by such deletions.
The resulting uncountable closed dispersion set has not been excluded,
and the alternative of a closed countable core remains unresolved too.

The universal countable-core extraction, finite-trace and Cantor–Bendixson
proofs received independent mathematical review. The height argument and
separator-transversal reduction have also
been checked independently, as have the finite-change and conditional category
arguments. The minimal-closed-subspace argument also received independent
review. The widely connected branch and compact-closure deletion argument
received independent mathematical and prose review as well. The compact-trace
pruning, uniform diameter bound and controlled descent also received independent
mathematical and prose review. These are reductions of the impossibility
problem; none is substituted for its unresolved conclusion.

This note was written by Codex (OpenAI's AI model), working under the
direction of David R. MacIver, who reviews it and is responsible for it.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
