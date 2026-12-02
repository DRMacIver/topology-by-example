# The Suslin line from a normal binary Souslin tree

The sole public context is `SuslinLine.ExistsBinarySouslinTree`. Its record
contains binary sequences of countable ordinal length, closure under initial
segments, both immediate successors, normal extension to all higher countable
levels, and countability of every antichain. It contains no topology or
topological conclusion. Sequence padding uses -1 and 1 before the length and
zero afterwards; this is only a coding of the binary tree.

The former staged `suslin-line-exists` axiom has been removed. The internal
`StandardLine` interface remains useful, but `SuslinTreeCompletion` now constructs
it from the tree. The theorem `existsSuslinLine_of_binarySouslinTree` is proved;
there is no unproved tree-to-line step. No formal implication from diamond is
claimed. The direct tree context suffices for conditional publication.

Checked source correspondence:

- `handbook-set-theoretic-topology`, Chapter 6 (Todorčević), p. 267, specifies
  normal binary trees as initial subsets of binary sequences of countable
  length. The additional convention there excluding constant tails at limit
  levels is needed for that presentation of the completion, and is not an
  extra assumption of this parcel's terminating-symbol construction.
- Theorem 6.6, p. 268, constructs a full normal binary Souslin tree under
  diamond. It gives a stronger tree than the direct input requires. Thus the
  relative-consistency sentence and the binary representation match the source.
- Lemma 6.2 and Theorem 6.3, p. 266, give the lexicographic tree-to-line
  correspondence and equivalence of the Souslin hypotheses. Remarks 6.23(ii),
  p. 272, give existence in the constructible universe and nonexistence in the
  Solovay–Tennenbaum model. The negation signs on p. 272 were independently
  checked against the page image in the earlier audit.
- Proposition 3.8 and the preceding argument, pp. 251–252, give completion
  and a nowhere-separable reduction by identifying separable intervals. The
  present open-interval reduction instead uses a maximal disjoint family of
  separable open sets and is proved separately in `NowhereSeparable`; that
  particular argument is not attributed to these pages.

The new bridge is fully proved in three modules. `BinarySouslinTree` gives
the dense endpoint-free lexicographic node order. `SuslinTreeOrder` proves
ccc using extension cones and proves nonseparability using bounded countable
heights. `SuslinTreeCompletion` constructs the Dedekind completion, proves the
principal embedding dense and topologically inducing, and removes the two
endpoints. A separable completion interior would be second countable and
would force the embedded node order to be separable. This completes the
nonseparability argument without any additional existence hypothesis.

The ordered-topology modules supply the nowhere-separable reduction
and all stated line properties. `SuslinLine` now accepts the pure tree
context. Nine direct values and five result records close all main-property
cells. In particular, all 28 active study properties are known, with pattern
`1111111111100100000100000001`.

The compact cone uses a nondegenerate closed bounded interval in this line,
not the noncompact line itself. Its seven direct values close all 28 active
study properties, with pattern `1111111111100000000100000001`. The only
remaining main-property cells concern two cardinality predicates; they are
left unknown, as the publication policy permits.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
