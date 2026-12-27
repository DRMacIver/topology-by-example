# Novák and relatives

Write K = βℕ, X the Novák subspace. Every infinite closed subset of K meets X,
and in fact still meets X if any one specified point x is removed. Take a
countably infinite subset, adjoin x if x belongs to the closed set, and use
the selected accumulation point outside this enlarged countable subset.

Take a continuous surjection K onto K³ (a countable dense sequence extends
along βℕ). Its first two components g map X onto K², because all fibres are
closed and infinite. This suffices for s(X) ≥ s(K). For t(X) ≥ t(K), given
p∈cl A in K, let B be the preimage of A on X via the first component of g.
Then g[cl_K B] covers A×K, hence by compactness {p}×K. Thus cl_K B
intersected with the first-component fibre of p is closed infinite, so
meets X. Taking witnesses to tightness there in X and projecting to K gives
the required witnesses to tightness at p. The known lower bounds on s(K)
and t(K) are the continuum. The principal singletons give πw(X) = ℵ₀.

To bound χ(X) by ψ(X), lift the open isolating families on X to K. Shrink
each open set to a closed neighbourhood of the relevant x in K. The
intersection of these closed neighbourhoods meets X only at x and hence
is finite. Adjoin one open neighbourhood missing every other point of
that finite set. Finite intersections of these neighbourhoods form a
local base, by compactness of the complement of each neighbourhood of x.
Restrict to X and use t(X) ≤ χ(X).

To bound ψ(K) by L(X), points y∉X admit closed neighbourhoods avoiding
any one point of X. Their complements cover X, so ≤L(X) many suffice. The
intersection is disjoint from X and therefore finite. One more open set
removes the remaining points as before. A point of X is either principal,
hence isolated, or carried outside X by the adjacent-integer involution.
Then the preimages of the isolating family just constructed suffice.
Use the compact Hausdorff equality χ(K) = ψ(K) and t(K) ≤ χ(K).

## Tight Novák

Write τω for the countable modification. This topology retains old closures
of countable sets, and the new closure is the union of old closures of
countable subsets. I claim s and L of (X, τω) are 2^𝔠. Using the square map
above, X maps continuously onto βℕ, hence onto the Cantor cube on 𝔠
coordinates by separability. Label points lifted from the cube by all
f : ℝ → Bool. A coordinate consists of arrays q_nm ∈ ℝ and b_knm ∈ Bool,
with k,n,m in ℕ. Record 1 when the array f(q_nm) agrees with some slice
b_knm. This takes only 𝔠 coordinates. Any two disjoint countable sequences
of labels f_n and g_m have disjoint old closures in the cube and in X.
Indeed, select q_nm distinguishing f_n and g_m, and set b_knm = f_k(q_nm).
The single coordinate so constructed separates the two sequences.

For disjoint sets of labels of arbitrary size, the corresponding τω-closures
cannot meet. Any common point would already witness a meeting of old
closures of two countable subsets. In particular the whole lifted family
is discrete. For any point in the τω-closure of the family, choose a
countable subfamily whose closure contains the point. The complement
of the τω-closure of the remaining members is an open neighbourhood
meeting at most countably many labels. Together with the complement of
the entire τω-closure these neighbourhoods give an open cover. No
subcover has size less than the number 2^𝔠 of distinct labels even if
that cardinal is singular. The original principal points remain a dense
set of isolated points, so πw is still ℵ₀.

For χ of the countable modification, restrict a local base in the modification
to the countable dense principal set, take its original closures and then
their interiors. Each is an original neighbourhood since a missed trace
is countable and so has the same closure in the modification. The regularity
of the original space gives refinement. Thus χ can only increase in this case.
Pseudocharacter cannot increase by refining. Any double formed by splitting
one point into two has the same infinite cardinality, character, weight,
π-weight and pseudocharacter, since the sheets are open embedded copies.
For ψ and χ one can push the witnessing families into a single sheet
(adding the sheet itself in case of an empty family). Spread and tightness
are at least those of a sheet, and L is at least that of the original
space by continuous projection.

Both ordinal tails contain X as a subspace, yielding the lower bounds for
s and t. The tail transfer handles weight and π-character. Before adding
the second tail, the product with the two-point indiscrete space has the
same clopen basis construction, a countable π-base given by the principal
fibres, and the disjoint summand adds just one basic open singleton.

The cofinite extension has a closed copy of X. The complement of each
closed subset of X is open in the extension. For L use complements of
closed images to extend an open cover of X. For weight take an original
basic open (or the empty set) together with all but finitely many of the
added points. Every nonempty open meets all but finitely many of the
added points. A local π-base at any old point must omit each new point
at least once, hence has size at least 𝔠.

Projection on the first coordinate in either a square or a countable
power is a continuous open surjection, so L and π-character have the
base space values as lower bounds. The diagonal gives an embedding for
t, s, ψ. Products preserve the upper weight bound 𝔠, and the countable
π-base of isolated principal points gives a countable π-base of the square
and countable power of X. Cardinal arithmetic gives the same size 2^𝔠.
The corresponding extent equivalences are in novakmodels.md.

## Remaining local questions in the tight modification

Write T for tight Novák. The upper bound on χ(T) and w(T) is 2^(2^𝔠), by
counting subsets. Since L(T) = |T| = 2^𝔠 and χ ≤ w ≤ |T|·χ, the weight is
exactly max(2^𝔠, χ(T)). Both local cardinals are unchanged by doubling as
proved in StandardNovakDouble, and the same calculation therefore gives
the doubled weight as equal to the original weight.

There is a useful combinatorial formulation. At p ∈ X write I_p for
the ideal of A ⊆ X such that p lies in the old closure of no countable
subset of A. A base at p in T gives a cofinal family in I_p by taking
complements. Conversely take complements of the new closures of members
of a cofinal family. Similarly isolating families correspond to covers
of X minus p by members of I_p. Thus the two questions are genuinely
different. The usual infinite floors apply to both.

The catalogue uses universal questions. The point choices must satisfy
the hypotheses of [the paired extent problem](novak-powers.md).

* TBE-OP-11198 asked if every choice gives χ(T) ≤ 2^𝔠. In fact every choice
  gives χ(T) > 2^𝔠, so w(T) = χ(T) > 2^𝔠 for the specified example. The
  exact value, at most 2^(2^𝔠), is not determined here.
* TBE-OP-11199 asks if every choice gives ψ(T) = ℵ₀. Equivalently, at
  each p the sets in I_p should admit a countable cover of X minus p.

Obstacles. An isolating family in the old topology forces the continuum
by lifting to βℕ and compactness. This does not apply in T. Even a countable
family of open sets in T cannot just be shrunk to closed neighbourhoods.
Indeed T is separable but has spread 2^𝔠, ruling out regularity by the
standard regular weight bound. Thus the theorem for countably compact
regular spaces with Gδ points does not settle the second problem.
Restriction of a base to the principal points controls the original
character as above. It says nothing about the cofinality of the newly
acquired neighbourhoods, for which the bound χ(T) > 2^𝔠 needs a different
argument (see the solution of TBE-OP-11198). The complements of the open neighbourhoods obtained by
splitting the large separated family are particularly unhelpful as a
lower bound for χ, since every point already has one neighbourhood that
sees only countably many labels. An attempt to count the needed
approximations by using a sequence of disjoint supports for every
countable subset touching p also needs a missing hypothesis: not every
point in the closure of a countable set is approached by a discrete
subfamily.

Literature search. Searches for the terms countable tightness modification,
pseudocharacter, character and H-closed spaces located N. A. Carlson,
J. R. Porter and G. J. Ridderbos, [On homogeneity and the H-closed
property](https://topology.nipissingu.ca/tp/reprints/v49/tp49011.pdf#page=8),
Topology Proceedings 49 (2017), §4, Definition 4.1 and Theorem 4.2,
on this modification and preservation of compactness-like properties.
Their example is the Cantor cube. A cube has convergent sequences of unit
vectors, so its ψ can already be large via the one-point compactification
of the discrete set of unit vectors. This cannot be pulled back along a
surjection from βℕ. [Hart's survey of βℕ](https://fa.ewi.tudelft.nl/~hart/37/publications/the_papers/ency/d18-betaN-and-betaR.pdf#page=1)
notes the absence of nontrivial convergent sequences there. For the issue
about discrete subfamilies see J. L. Verner,
[Lonely points revisited](https://cmuc.karlin.mff.cuni.cz/pdf/cmuc1301/verner.pdf#page=2)
for distinctions in the remainder. None of these references gives the
local invariants of the countable modification of the specified Novák set.

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
