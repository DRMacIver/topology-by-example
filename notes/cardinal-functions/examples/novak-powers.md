# TBE-OP-11197. Varying the extents of Novák powers

Let K = βℕ, D the principal points, K* = K minus D, τ the fixed adjacent-swap
involution. Set κ = 2^𝔠 = |K|. A legal selection assigns to every countably
infinite S ⊆ K a distinct point in cl S outside S ∪ D. Require the image P
to miss τ[P] and put X = D ∪ P. These are precisely the witness conditions
of the recursion in the repository, independently of its listing. A selection
of this form preassigns the legal next choice at every stage for any listing.
This says nothing about the specific unnamed choice function in Lean.

All such X meet every infinite closed set and all powers under
consideration have weight ≤ 𝔠. I claim there are legal selections with
e(X²) = e(X^ω) = ℵ₀, and others with e(X²) = e(X^ω) = 𝔠.

## Bookkeeping

Each eligible set has κ members, by the closed-set theorem for βℕ, already
formalised as NovakAccumulation.cardinal_eligible. The number of requirements
is κ, and κ^ω₁ = (2^𝔠)^ω₁ = 2^(𝔠 · ℵ₁) = κ. In a recursion over the initial
ordinal of κ, performing at most countably many assignments per stage,
the number of previous assignments is at most max(ℵ₀, |stage|) < κ. One
may also begin with 𝔠 many assignments, giving max(𝔠, |stage|) < κ. All
finite and countable multiples remain bounded by this *same* cardinal,
so no regularity of κ is needed. A prescribed set of ≤𝔠 new nonprincipal
points compatible with the previous choices can be included. Assign
each to a fresh requirement S = D ∪ {z} with z nonprincipal and different
from the prescribed point. There are κ choices of z and only <κ previously
used. Since D is dense, eligibility is automatic. At every stage process
the next unassigned requirement in a fixed enumeration, in addition to the
special assignments. Equivalently, process requirement indexed by the stage
if still unassigned.

## Large extent

Use disjoint infinite A and B contained in the even naturals and a bijection
A → B with extension h : A* → B*. Here A*, B* denote the corresponding
clopens of K*, also closed in K. An almost disjoint family of 𝔠 many infinite
subsets of A exists by taking all branches in the countable binary tree.
One free ultrafilter on each member gives a discrete set E ⊂ A* of size 𝔠.
Begin by assigning E ∪ h[E] to fresh requirements as above. The τ-images
are all supported on odd integers. For every further assignment avoid
both τ-mates and h-mates of all points already chosen, in either direction.
This excludes ≤𝔠 + |stage| many points. The closed graph of h in K² now
meets X² exactly in the graph over E, a closed discrete subspace of X².
A closed embedding fixing all further coordinates gives the same lower
bound for X^ω.

## Small extent

Simultaneously process every ω₁-sized set Z of tuples in K^ω. There are
at most (κ^ℵ₀)^ℵ₁ = κ such Z. If the nonprincipal values appearing among
the tuples, together with the previous assignments, already include two
τ-mates, Z can never be contained in X^ω and needs no attention.
Otherwise it suffices to secure in X^ω one accumulation point of a sequence
of distinct tuples from Z.

First map each tuple to its principal-value pattern, putting a single
common symbol in each nonprincipal coordinate. These patterns form a
subspace of (ℕ ⊔ {∗})^ω with discrete factors. An infinite fibre gives
a sequence with constant pattern. Otherwise the image is uncountable,
hence not discrete in a second countable space. Use first countability
to choose a sequence of distinct patterns converging to a nonisolated
pattern, then lift. In either case, at any fixed coordinate the entries
are eventually a constant principal or are eventually all nonprincipal.

Thin on the countably many coordinates. Thinning once for a coordinate
gives either a constant sequence or distinct nonprincipal entries with
pairwise disjoint supports in ℕ (use the infinite-set disjoint-support lemma).
Use nested infinite subsequences, then a diagonal subsequence. All these
properties hold on tails. For each two varying coordinates, also thin so
that a fixed clopen separates the entries of the first from the τ-images of
the second on a tail. This uses the following elementary argument.

If u_n have pairwise disjoint supports A_n ∈ u_n, and v_n ≠ u_n, shrink each
A_n so A_n ∉ v_n. If some A_i belongs to infinitely many v_n, this clopen
separates the corresponding pairs after omitting index i. Otherwise each
A_i belongs to only finitely many v_n. Choose n_0 and then successively
choose n_k from infinite reservoirs. After choosing n_k discard the finitely
many remaining n with A_{n_k} ∈ v_n. Partition the remaining reservoir
into two infinite parts. Their corresponding unions of supports are disjoint,
so at least one union is absent from v_{n_k}. Retain that part as the next
reservoir. The union of A_{n_k} over all chosen indices belongs to every
u_{n_k} and to no v_{n_k}. Indeed v_{n_k} misses the finite union of the
previous supports, its own support, and the union of all later supports.
This proves the desired thinning. It applies here since no two nonprincipal
entries are τ-mates. Take a diagonal subsequence for the countably many
pair requirements. The same proof works for either order of a pair.

Assign all the nonprincipal constant values of the final sequence, except
those already assigned. Choose a common free ultrafilter r on the sequence
indices and take its coordinatewise limit in K^ω. Each varying coordinate
has a limit injectively depending on r: the supports are disjoint on a
tail, so any two distinct r are distinguished by the union of the supports
corresponding to a set in just one r. Limits of nonprincipals remain
nonprincipal. In each varying coordinate reject r giving any previously
assigned point (including the constants) or its τ-mate. Across all
coordinates this rules out at most max(𝔠, |stage|) < κ choices by
injectivity, while there are κ free ultrafilters. The pair separation
guarantees no two varying limits are τ-mates. Assign all the distinct
varying limits to fresh requirements. This puts the limit tuple in X^ω.
It is an accumulation point since the tuples were distinct and r was free,
whether or not the tuple itself belongs to Z.

Thus every ω₁-sized subset of X^ω has an accumulation point in X^ω, ruling
out uncountable closed discrete subspaces. The same holds in the closed
subspace X². All extents use the ℵ₀ floor.

## Equivalence to cofinite extensions

For the cofinite extension Y of X by an uncountable cofinite space C, X
embeds closed in Y. The image of X × (C ⊔ 1) onto Y sends (x,*) to x and
(x,c) to the corresponding extra point. This is continuous by definition.
For either index set I = 2 or ω, Y^I is consequently a continuous image
of X^I × (C ⊔ 1)^I. The last factor is compact. Extent cannot increase
under a continuous surjection from a T₁ space. Given a closed discrete set
downstairs choose one lift of each point. These are closed in the full
inverse image because each fibre is relatively open there, and singletons
are closed. A product with a nonempty compact T₁ factor preserves extent by the closed slice,
and conversely a closed discrete set projects to a closed discrete set with finite
fibres. Indeed projection is closed, and the projection of the set with
one fibre removed is closed as well. Therefore e(Y^I) = e(X^I).

## Sources checked

J. Novák, [On the Cartesian Product of Two Compact Spaces](https://doi.org/10.4064/fm-40-1-106-112),
Fund. Math. 40 (1953), 106–112 (bibliographic details checked in the publisher listing).
The π-Base [S109](https://topology.pi-base.org/spaces/S000109) entry identifies
the original construction. For the small-extent direction there is a close
precedent. Lee Parsons, [An example of a space which is countably compact
whose square is countably paracompact but not countably compact](https://doi.org/10.1090/S0002-9939-1977-0451218-0),
Proc. Amer. Math. Soc. 65 (1977), 351–354,
[accessible text](https://www.academia.edu/79902983/An_example_of_a_space_which_is_countably_compact_whose_square_is_countably_paracompact_but_not_countably_compact)
p. 351 gives a Novák variant built with a fixed-point-free involution, whose
square outside the graph is countably compact, implying countable extent
of the square. Charles Waiveris, [Intersections of countably compact subspaces
of βX](https://topology.nipissingu.ca/tp/reprints/v04/tp04118.pdf#page=2)
Topology Proceedings 4 (1979), 177–191, intro surveys related paired
subspaces. Searches for Novák and Terasaka spaces, countable extent and
closed discrete subsets of products turned up no statement phrased as
the simultaneous variation for squares and countable powers with one
distinct admissible accumulation point per countable set. The present
proof is informal and supplied for formalisation.

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
