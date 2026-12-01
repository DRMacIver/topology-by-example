# The discrete natural-number power indexed by the power set of the interval

The exact pinned space S000222 is the product of 2^c discrete copies of Nat.
Use `Set unitInterval → ℕ`, with the product topology. This also gives the larger
representative of the book's generic Example103; S101 remains its continuum-index
representative.

Verified source predictions to formalize: CCC, nonnormality, cardinality above
2^c, and existence of a closed discrete continuum subset. The existing general
uncountable-power obstruction supplies failure of countable metacompactness.
The index inclusion I→P(I), a↦{a}, gives a closed S101 copy by fixing all other
coordinates to zero. The cardinality computation gives exactly 2^(2^c), hence
nonseparability via the separable Hausdorff upper bound. Arbitrary discrete powers
are Baire by compatible finite-coordinate fusion. CCC follows from the compiled
finite-support kernel lemma applied to the finite coordinate-value graphs of
basic cylinders in a supposed uncountable disjoint open family.

These predictions will be recorded only after the corresponding Lean proofs
compile. No new pi-Base property is introduced.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
