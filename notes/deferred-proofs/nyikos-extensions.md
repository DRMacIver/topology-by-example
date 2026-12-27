# Extension theorems and cardinal characteristics

The targets are Theorems 3.1–3.5 and the corollary 3.6 of Bardyla, Nyikos
and Zdomskyy, *Countably compact extensions and cardinal characteristics
of the continuum*. All spaces below are Hausdorff and first countable.
Regularity and normality include the separation axiom.
An ℝ-rigid space is one on which every continuous real-valued function
is constant. A Nyikos space is regular, separable and countably compact,
in addition to being first countable.

* CH is equivalent to embeddability of every Tychonoff space of weight
  below the continuum into a compact space. It is also equivalent to
  embeddability of every separable locally compact normal space of
  cardinality below the continuum into such a space.
* 𝔟 = 𝔠 is equivalent to dense embeddability of every locally compact
  space of weight below the continuum into a locally compact countably
  compact space. Equivalently every locally compact space of cardinality
  below the continuum admits a dense embedding into a countably compact
  space.
* 𝔟 = 𝔰 = 𝔠 is equivalent to each of the following assertions, separately
  with the size bound on weight and with the size bound on cardinality.
  Every regular space below the bound embeds densely into a regular
  countably compact space. Every zero-dimensional space below the bound
  embeds densely into a zero-dimensional countably compact space. Every
  regular separable nonnormal space below the bound embeds into an
  ℝ-rigid Nyikos space. In all cases the bound is the continuum.
* If ℵ₁ < 𝔟 = 𝔰 = 𝔠, there exists a nontrivial ℝ-rigid Nyikos space.

## The compact target

Choosing countably many open neighbourhoods forming a local basis at
each point gives weight at most max(ℵ₀, |X|). This proves all implications
from a weight bound to a cardinality bound on the input, since normal
spaces are Tychonoff. Under CH a basis of size below the continuum is
countable. A second countable Tychonoff space is separable metrizable,
hence embeds in the Hilbert cube. Conversely, suppose ℵ₁ < 𝔠. The initial
Franklin–Rajagopalan space is separable, locally compact, normal and of
cardinality at most ℵ₁. It contains the ordinal space ω₁. This space is
sequentially compact and noncompact. Its image in a first countable
Hausdorff space is closed, since every sequence in the image converging
in the ambient space has a subsequence converging in the image and
limits are unique. Such an image cannot lie in a compact ambient space.

## Obstructions for countably compact targets

The existing Mrówka construction from an unbounded family yields a
zero-dimensional locally compact separable space of cardinality at most
𝔟 admitting no embedding into a first countable countably compact
Hausdorff space. Its isolated layer is countable and its other layer
is discrete, so a basis of size at most 𝔟 suffices to bound its cardinality.

For splitting, take a splitting family S of size 𝔰. Adjoin to S the
isolated triples (j,F,n) where j,n are natural numbers and F is a
finite subset of the naturals. At A in S take as the kth neighbourhood
all B agreeing with A below k and all triples with j ≥ k and F agreeing
with A below k, excluding triples for which F agrees with A below j
and n belongs to A. Each of these sets is clopen. If B differs from
A but agrees below k, pass beyond their first disagreement to obtain
a smaller neighbourhood included in the given one. A disagreement
below k instead ensures disjointness. The isolated triples are dense
since one can choose j = k + 1 and make F disagree at k. This gives
a separable zero-dimensional space of cardinality at most 𝔰.

An embedding into a regular countably compact first countable Z would
give a common increasing sequence of indices f(m) along which the
images of all rows (j,F,f(m)) converge, by sequential compactness of
a countable power. Choose A splitting the range of f. Around the
image of A choose an open set W tracing out the zeroth neighbourhood
and a closed neighbourhood V contained in W. Some kth neighbourhood
maps into V. For j = k and F = A restricted to k the limit of the row
lies in V by the infinitely many indices outside A. By the infinitely
many indices in A it also lies outside W, which is impossible.

## A common framework for the positive extensions

As an ambient space take the nontrivial countably generated filters
on X having a basis of open sets. Give this space basic open sets
O(U) = {p | U belongs to p}. Finite intersections are automatic. It
is first countable and T₀. The map x ↦ 𝓝 x is an embedding with dense
image in every intermediate space containing that image. Conversely
every regular first countable dense extension has a canonical realization
here by sending z to the trace on X of its neighbourhood filter. Indeed
a neighbourhood determines its open trace and a smaller neighbourhood
with closure inside the original has trace belonging only to filters
of points of that original neighbourhood, by density. This gives the
subspace topology. It fixes the old points, since the open traces of
their basic neighbourhoods constitute bases for their filters.

In the regular and zero-dimensional cases maintain a collection P of
pairs of open sets (U,V) of X with U ⊆ V. For every current point p
and every member W of p some pair has U in p and V ⊆ W. Also for each
pair and every current p, either V or the complement of U belongs to p.
Thus O(U) has relative closure inside O(V). The space is regular and
will be zero-dimensional when all pairs are diagonal. These conditions
are preserved by unions of chains. Initially use pairs from a basis of
size below the continuum with closure of U contained in V. In the
zero-dimensional case use a clopen basis, obtained by selecting one
intermediate clopen set whenever possible for each nested pair from
the original basis.

At every point p take a sequence (B(p,k), C(p,k)) from P with the
inner sets in p and the outer sets refining a countable base of p.
Require C(p,k+1) ⊆ B(p,k) by intersecting the next requirement with
the current inner set.

Given a sequence with no cluster point, pass to a subsequence q(n)
on which membership of each V from P is eventually decided, using
|P| < 𝔰. For each (U,V), eventually either V belongs to q(n) or
the complement of U does. Choose thresholds in the countable bases
ensuring inclusion in the corresponding set. Use |P| < 𝔟 to choose
one function f eventually dominating all threshold functions.
Adjoin the filter with decreasing base
A(i) = ⋃ {C(q(n), f(n)+i) | n ≥ i}. It is a limit of the subsequence
and satisfies the condition on every old pair.

Adjoin the pairs (D(i), A(i)), where D(i) uses the corresponding
inner sets B. Since A(i+1) ⊆ D(i), the inner sets give a base at the
new point too. Diagonal pairs remain diagonal. To see these work
at an old r, choose a pair (U,V) with U in r and such that eventually
V is absent from q(n), using absence of a cluster point at r. Thus
C(q(n), f(n)) eventually misses U. If A(i) does not belong to r, none
of its summands does. The complements of the corresponding smaller
summands of D(i) belong to r. Intersect finitely many of them with U
to cover the exceptional indices. This proves that the complement
of D(i) belongs to r.

For locally compact spaces maintain single sets as a cofinal
basis of traces. Hausdorffness at a union follows because disjoint
neighbourhoods in an earlier stage have disjoint traces. Each earlier
locally compact stage is dense and therefore open in the Hausdorff
union. This also gives local compactness there.

Given an escaping sequence q(n), choose relatively compact open
neighbourhoods U(n) forming a locally finite family. Indeed every
compact set is eventually missed. For each relatively compact basic
open set choose thresholds at which the local bases of q(n) miss
its closure whenever possible. Dominate these functions by one
function using the bound on the size of the basis and 𝔟 = 𝔠. Take
continuous functions to [0,1] which take value 1 at q(n) and vanish
off U(n). Their sum is continuous by local finiteness. Let f be its
minimum with 1. In the product of the one-point compactification
with ℝ take the closure of the graph of f and delete (∞,0). This is
locally compact Hausdorff, contains the original space as a dense
open subspace and has (∞,1)
as a limit of the sequence. At infinity there is a common countable
base of neighbourhoods in the sense of a countable family refining
every neighbourhood at every such point. Use a countable interval
basis avoiding 0 and remove finite unions of the compact closures of
the U(n), since only finitely many meet a prescribed compact set.
Its traces supply the countably many additional markers required for
the realization in the common ambient space.

Iterate either operation for 𝔠 stages in its initial well-order. Before
stage i the marker set has size at most the maximum of the initial
size, ℵ₀ and the cardinality of i. The space has cardinality at most
𝔠 by first countability and coding a point by a sequence of markers.
Every stage admits an enumeration of its sequences indexed by 𝔠,
since 𝔠 to the power ℵ₀ is 𝔠. An enumeration of triples of indices
has each initial pair occurring unboundedly often, by the size of
its fibres. At stage i with initial pair (j,k) and j < i, handle the
kth sequence of stage j. At the end every sequence lies in an earlier
stage by the uncountable cofinality of the continuum. Thus each gets
a convergent subsequence and the resulting space is countably compact.

## The real-rigid case

Construct a Luzin almost disjoint family of size ℵ₁. Include a fixed
countable collection of mutually disjoint infinite sets as auxiliary
sets. At stage α enumerate these and the earlier members without
repetition. At step n pick one point above n from the nth set, avoiding
the finitely many earlier sets in the enumeration. The points chosen
form the next member. It is almost disjoint from the earlier members,
but for each k all but finitely many of them meet it above k.

Choose two disjoint uncountable subfamilies. No set C can almost contain
each member of the first and almost miss every member of the second.
Otherwise a uniform bound on the exceptions would work for a countably
infinite subfamily on the first side. Choose a member of the second side
above all their indices and increase the bound to cover its exceptions.
The crossing property now gives a contradiction. In the resulting
Mrówka space N the two subfamilies
are disjoint closed sets with no disjoint open neighbourhoods. The
space is regular separable first countable and has size at most ℵ₁.

Use N in a two-ended Jones construction J gluing consecutive levels
alternately along these closed sets H,K. Every continuous real function
on J has the same value at both ends. For its simultaneous evaluation
on all integer levels the closures of the images of H,K in ℝ^ℤ
must intersect, by normality of the product. Every point of this
intersection is a constant sequence by the imposed identifications.
Both end values are that constant, by convergence to each end along
levels with arbitrary choices of points. J is first countable regular
separable of size at most ℵ₁.

Given regular separable nonnormal X of weight below the continuum,
ℵ₁ < 𝔠 since second countable regular spaces are normal. In Z = X ⊕ J
let a,b be the two ends. Use the existing space of sequences in Z
eventually a, where neighbourhoods are boxes starting at the last
occurrence of b (zero if absent), with eventually equal open sides.
It is first countable, regular and separable. Replacing a by b at the
first coordinate past a finite prefix leaves every continuous real
value unchanged and makes that prefix irrelevant. Thus all continuous
real functions are constant. Its Kolmogorov quotient is Hausdorff
and retains the other properties. The first-coordinate copy of X with
constant tail embeds. Weight stays below the continuum by counting
finite patterns of basic sides and one common basic tail. Apply the
regular dense extension proved above. Density preserves separability
and constancy of continuous real functions.

For the converse, adjoin N by disjoint sum to either obstruction.
This ensures nonnormality while preserving separability and the
respective cardinal bounds. Finally under ℵ₁ < 𝔟 = 𝔰 = 𝔠 one may
apply the positive assertion directly to N.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
