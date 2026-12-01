# Complete Erdős space: construction and outstanding obligations

S01 is in progress in the task worktree. S20, ordinary Erdős space, remains a
separate construction. Neither is yet added to the public database.

## Source and model

Erdős, *The dimension of the rational points in Hilbert space* (1940),
pp. 734–736, defines the positive reciprocal-coordinate subspace of real ℓ²
and takes its closure. The paper proves dimension one and records a
homeomorphism of this closure with its square.

`Wip/CompleteErdos.lean` defines the coordinate-restricted model: real
square-summable sequences with every coordinate in
`{0} ∪ {1/(n+1) : n ∈ ℕ}`. The metric is the inherited ℓ² norm metric,
not the product topology. Equality with the source's closure still needs proof.

## Verified foundation

- The coordinate alphabet is compact and countable.
- The coordinate-restricted set is closed in ℓ², hence complete.
- It is nonempty, with the zero sequence as a point.
- It is totally disconnected: each continuous coordinate image of a
  preconnected subset lies in a countable real subspace and is a singleton.
- Each stage of vectors supported in the first `n` coordinates is countable.
  The finite truncations converge in norm, so their union is dense. Thus the
  space is separable and second countable.

The standalone module passes `lake build ... --wfail` and the environment
linter. Scratch instance checks confirm completeness, total disconnectedness,
separability and second countability. The closedness and density proofs use
only `propext`, `Classical.choice` and `Quot.sound`.

## Remaining requirements

1. Identify the model with the closure of strictly positive reciprocal-coordinate
   sequences. In particular, handle infinitely many zero coordinates by small
   square-summable positive reciprocal replacements.
2. Prove the dimension results, including failure of zero-dimensionality and the
   upper dimension bound. Inspect the source argument against the actual norm
   and coordinate restrictions before translating its recursive boundary proof.
3. Construct the homeomorphism with the square, using coordinate interleaving
   and norm estimates.
4. Complete all main-property proofs and compare the resulting signature with
   the current database; add the space, result pages and reusable theorem pages.
5. Check bibliography and exposition separately, then run all integration gates
   and inspect the generated site and proof links.

This is an isolated proof checkpoint, not a completed space or a site publication.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
