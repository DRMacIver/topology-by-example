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

## Required next proofs

1. Extend the adjacent-integer swap to beta N and prove it is an involution with
   no fixed points. The clopen partition into odd and even integers should
   establish the latter; a fixed-point-free permutation alone is not enough
   to assert the same for an arbitrary compactification extension.
2. Prove that every infinite closed subset of beta N has cardinality two to the
   continuum. A route to check is to extract a sequence with disjoint clopen
   neighbourhoods, then embed beta N by extending that sequence; unions of
   the neighbourhoods separate images of distinct ultrafilters.
3. Remove the countable subset and the principal ultrafilters from its closure
   without changing this cardinality. Enumerate all countably infinite subsets
   with two-to-the-continuum many stages and apply the verified recursion.
4. Establish countable compactness of the resulting subspace and the source's
   closed discrete graph in its square, then settle the complete chart row.

Novak's original paper was located bibliographically (Fundamenta Mathematicae
40 (1953), 106–112, DOI 10.4064/fm-40-1-106-112), but its proof has not yet been
read. The book construction above is the source actually checked this turn.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
