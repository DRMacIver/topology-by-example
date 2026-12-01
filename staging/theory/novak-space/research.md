# Novak space: construction audit and recursion

Status: in progress, 1 December 2026. No canonical space or grid values yet.

## Source fidelity

The second edition, Example 112, printed pp. 134–135, was read in the text
extraction and checked against both page images. Its construction uses the
continuous extension to beta N of the permutation swapping adjacent positive
integers. It selects a set P disjoint from its image under that involution,
meeting the accumulation set of every countably infinite subset of beta N.
The desired space is N union P with the subspace topology. The closed graph of
the involution then meets its square in an infinite discrete graph on N.
This graph is the source's obstruction to countable compactness of the square.

The pinned pi-Base description instead describes two collections of selected
points partitioning the remainder. That description is not used as a substitute
for the book's involution construction. No equivalence of the two constructions
has been established here. Source layers remain unchanged.

The printed proof bounds the union of earlier stages using only the individual
bounds and the number of earlier stages. Those bounds alone would require a
regularity hypothesis. Tracking the actual selected points supplies a stronger
bound without regularity: the previous points and their images are ranges of
two maps from the proper initial segment of the indexing initial ordinal.

## Verified recursion

`lean/TopologyByExample/Wip/NovakRecursion.lean` proves this stronger recursion
for any infinite cardinal kappa and any family of sets of size at least kappa.
At each stage it selects a point outside both ranges of earlier choices and
images. The chosen sequence is injective. For a fixed-point-free involution,
its range and its image are disjoint. No regularity assumption occurs.

The module compiled with warnings treated as errors (2,090 jobs). A separate
mathematical review checked the initial-ordinal bound, the finite cardinal sum,
the three order cases in the disjointness proof, and the use of the involution
in the reversed order case. These are general selection lemmas, not a completed
construction of Novak's space.

## Involution and infinite closed-set cardinality

Three further Wip modules now compile with warnings treated as errors:

- `NovakInvolution` represents the positive integer n+1 by n and swaps adjacent
  naturals. Pushforward on ultrafilters is continuous and extends this swap.
  The extension is involutive; the complementary parity sets prove it has no
  fixed point. The self-homeomorphism is constructed explicitly.
- `NovakUltrafilterEmbedding` extends a family p of ultrafilters by monadic
  bind. Its membership formula proves continuity. Pairwise disjoint supports
  allow their unions to encode arbitrary index sets, proving injectivity.
  Density of principal ultrafilters keeps the extension inside any closed set
  containing the family. Hence a disjointly supported sequence in a closed
  subset of beta N gives that subset cardinality two to the continuum.
- `NovakDisjointSupports` extracts that sequence from any infinite collection
  of ultrafilters. At each step two distinct points give a separating basic
  clopen set. At least one half has infinite trace; retain that half and choose
  a point in the other. The retained supports decrease, so all removed supports
  are pairwise disjoint. This proves `cardinal_infinite_closed` without any
  regularity assumption.

The endpoint build passed (6,634 jobs). A separate mathematical review checked
parity under the zero-based indexing, both directions of the union-membership
encoding, the closed-preimage density argument, both cases of the split, and
pairwise disjointness at nonconsecutive indices. No new canonical values are
claimed; these modules remain outside the library root pending integration.

## Required next proofs

1. Remove a countable subset and the principal ultrafilters from its closure
   without changing the two-to-the-continuum cardinality just proved.
2. Enumerate all countably infinite subsets with two-to-the-continuum many
   stages and apply the verified recursion to these accumulation sets and the
   adjacent-integer involution.
3. Establish countable compactness of the resulting subspace and the source's
   closed discrete graph in its square, then settle the complete chart row.

Novak's original paper was located bibliographically (Fundamenta Mathematicae
40 (1953), 106–112, DOI 10.4064/fm-40-1-106-112), but its proof has not yet been
read. The book construction above is the source actually checked this turn.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
