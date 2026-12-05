# Conjecture 5: the impossibility direction

**Status, 5 December 2026.** The separable question remains unresolved. The
owner has requested that the main effort now address a universal impossibility
proof rather than continue excluding individual constructions. The results
below are informal reductions, not a resolution or additional Lean claims.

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
set whose complement is totally disconnected. The countable-core reductions
below assume that X has a closed countable dispersion set; that hypothesis
has not been established for every possible X.

## 2. Removing finite traces on a dispersion set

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

In particular, if D is closed discrete, take finite sets F_n increasing to D.
Then

    U_n = (X∖D) ∪ F_n

are increasing open, co-countable, totally disconnected subspaces with union
X. Openness uses closed discreteness of D; total disconnectedness uses the
infinite-trace property. Thus even the closed-discrete-core case leads to
connectedness appearing only at a countable limit.

## 3. Cantor–Bendixson reduction for a general countable core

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
infinite. Section 2 now puts a further punctured Y into the increasing-open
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

## 4. A continuous height in the discrete-core case

After the reduction of §2, enumerate a closed discrete core as D={d_n:n∈ℕ}.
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

## 5. The separator-transversal route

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

The finite-trace and Cantor–Bendixson proofs received independent mathematical
review. The height argument and separator-transversal reduction have also
been checked independently. These are reductions of the impossibility
problem; none is substituted for its unresolved conclusion.

This note was written by Codex (OpenAI's AI model), working under the
direction of David R. MacIver, who reviews it and is responsible for it.
