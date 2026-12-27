# Coordinate homeomorphisms

For 1 ≤ p, q < ∞ send each coordinate of an ℓᵖ sum to the vector in
the same direction with norm raised to p/q, sending zero to zero.
`Sequence.Mazur` proves continuity and the inverse formula. Radial
normalisation preserves the norm of the whole vector.

For the map from ℓ¹ to c₀ replace the norm of the ith coordinate by
the sum of all coordinate norms truncated at the ith norm. The largest
coordinate records the original sum, and the tail goes to zero.
Finite supports give dense range, and the map is a closed embedding.
`Sequence.C0` composes these two constructions. Directions and supports
are unchanged. Its restrictions give sphere and ball homeomorphisms.

For different index sets see `Sequence.Classification` and
`Sequence.Models`. For iterated sums and squares see `Sequence.Cubes`.
The [library guide](../library.md) distinguishes the sums from Cartesian
powers and records the different density computation required for ℓ∞.

This brief was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
