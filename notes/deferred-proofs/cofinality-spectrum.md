# Cofinality spectra and bounded chains of words

The target is Theorem 9.1 of Malliaris and Shelah,
[Cofinality spectrum theorems in model theory, set theory and general topology](https://arxiv.org/abs/1208.5424v2).
See Definitions 2.3, 2.5 and 2.8–10 and Convention 2.6. The [cardinal application](pseudointersection.md)
already has a separate proof for families of subsets of the natural numbers.
The argument here uses the unbounded colouring of pairs from the asymmetric
cut argument and keeps a record of bounds and constraints on pairs.

## What the proof needs of a cofinality spectrum problem

Take the nontrivial distinguished orders in the expanded model. They are
bounded discrete linear orders. Every nonempty definable subset, allowing
parameters, has both endpoints. For each order X choose an order B coding
X to the fourth power by three uses of pair formation. The length ceiling
d for B is nonstandard. The tree of B-words can thus read an arbitrary
quadruple from X at each position. There is an empty word, restriction to
shorter lengths, and concatenation by one letter up to d. Definability and
discreteness give restrictions by induction on the requested length,
starting with the empty word and appending the prescribed entry.

The following two uses of pseudofiniteness are sufficient.

* For a fixed word, the values of any one coordinate in entries satisfying
  comparisons with parameters have both endpoints when nonempty.
* A prefix property excluding configurations of at most three entries
  described by comparisons of coordinates and parameters holds up to a
  greatest length. Indeed the set of good lengths includes zero and is
  defined by quantifying over positions below the candidate length.

These conditions use the two orders, the length and evaluation functions
with the word as parameter, and the coordinate projections. We can read
the values in X in reverse order too. There is no assumption that a gap
can be filled or that arbitrary external sequences can be coded.

Suppose that every chain of at most Λ words has an upper word, for each
such tree. It suffices to assume this on strictly increasing well-ordered
chains. A chain without a last member admits a well-ordered cofinal
sequence of regular cardinal length at most its size. This is precisely
the bound available when Λ is below the treetop cardinal.

## Prefixes at intermediate stages

Prove interpolation for sets L ≤ U of size at most λ ≤ Λ by induction on
the infinite cardinal λ, in every order at once. The interpolant must
be at least every member of L and at most every member of U. For finite
sets use endpoints. When building a chain of length λ, at a stage with
fewer than λ predecessors take a common upper word. Impose fewer than λ
prefix conditions as above, each inherited by restrictions and true on
all preceding words. Each condition has a greatest valid length in the
upper word. These lengths lie above every preceding length. The inductive
hypothesis gives an intermediate length in B. Truncating there meets every
condition. Keep infinitely many places free before the ceiling by imposing
also the countably many upper bounds below the finite terminal segments.
They suffice since the finite final segments form a countable chain,
distinguished by their sizes. With finitely many predecessors one simply
takes the last word or starts with the empty word. At the final stage no
room is needed. One global prefix condition will suffice even at λ.

## Equal cofinalities

If both sides have cofinality λ towards the gap, enumerate both. At each
stage choose l in L and u in U closer to the gap than every previous
choice and covering the corresponding enumerated elements. Keep the first
coordinate of every recorded pair at most l and its second at least u.
Trim at limits as above and append (l,u). At the end trim an upper word
to the last prefix on which every first coordinate is at most every
second coordinate. It contains all earlier words. The largest first
coordinate interpolates the whole cut.

## Unequal cofinalities

By induction at least one side has cofinality λ towards the gap. Reverse X
if necessary so the upper side has that coinitiality. Let μ < λ be the
infinite cofinality of L. Take a strictly decreasing coinitial sequence
(bᵢ) in U indexed by λ. These are also the distinct names of λ vertices.
Let (a_ξ) for ξ < μ be strictly increasing and cofinal in L. Colour
ordered pairs on λ by μ so that for any labelling by μ two distinct
vertices have the same label and their pair colour is at least that
label. This follows by injecting each initial segment of μ⁺ into μ,
as in the cardinal proof. Use qᵢⱼ = a_ξ for colour ξ.

Schedule one ordered pair (i,j) at each stage m with i,j ≤ m. To cover
all pairs, take a bijection from λ to λ³ and truncate the first two
coordinates at m. For fixed i and j the third coordinate gives λ many
stages whose first two coordinates equal i and j, so some such stage
is at least both. At stage m append (bᵢ,bⱼ,qᵢⱼ,bₘ). A quadruple (x,y,q,d)
states both an upper bound d for vertex x and a lower bound q on the
maximum of the values at x and y. Upper words at limits may
contain additional entries. Keep the following conditions throughout.

1. Every edge threshold is at most the maximum of any recorded bounds
   at its two ends.
2. The names and upper bounds of every record are at least bₘ.
3. For each named vertex bᵢ any edge incident with it has threshold at
   most every bound recorded at its other end.
4. Edges on (bᵢ,bⱼ) have threshold at most qᵢⱼ.

At stage m it suffices to impose 3 and 4 only on indices at most m.
Larger indices are absent by 2. Earlier words meet all these conditions,
so the prefix argument applies. Appending the prescribed entry preserves
them. Its threshold lies below every bound by 2. For old edges, a single
new bound in 1 causes no problem by 3. If both ends receive the new bound,
use 4. For 3, an old edge involving the designated vertex and the new
bound concerns two named vertices, so 4 again applies.

At the final upper word keep the longest prefix satisfying 1. For each i
take the least recorded bound at bᵢ. Such records exist for every j, with
bound bₘ ≤ bⱼ. By 1 the resulting values respect every pair threshold.
Each value is below all of U, so either one interpolates or each is
strictly below some a_ξ. Use such ξ as its label. The two vertices given
by the colouring would have both values below the threshold of their edge.

## Scope of the formal statement

The first-order data used in the proof are in
`Theorems/CofinalitySpectrum/Language.lean`. Each distinguished order and
its word tree are sorts. The comparison relations, product projections,
length and evaluation are symbols. Parameters are allowed, including
words. All are definable in the expanded model. On unused positions
evaluation can take the first value of the order. The model-theoretic
presentation by an elementary extension and any additional language are
irrelevant once these data are given. The tree of words is rooted at
the empty word and ordered by initial segment. Definition 2.3(7) does
not separately assert the root and uses inconsistent conventions for
the last index. We use positions strictly below the length and the
empty word as in the constructions of §3. An append rule for words
below the ceiling alone would not imply that the empty word exists.

The theorem `TopologyByExample.CofinalitySpectrum.spectrum_empty` uses
`Language.ESTT` on this reduct. The treetop cardinal is attained by
`Language.ESTT.treetop_least`. If no regular sequence lacked an upper
bound, interpolation would apply even to the cut between lengths with
infinitely much room and those with finitely much room, impossible by
discreteness. For a cut represented by two strictly monotone sequences
of regular infinite lengths, an interpolant can belong to neither the
downward closure of the first nor the upward closure of the second.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
