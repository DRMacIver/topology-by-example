# Separation by small supports

The target is a compiled Lean theorem giving
`CoherentNormality.SeparationPrincipleIn` after adding at least
$\aleph_2$ random reals, then the simultaneous profiles for the
rows with no Souslin tree. See [the key lemma and Theorem A](../../universe-principles/normality.md#4-extensions-satisfying-f-or-f-proved-here).
This is a proof plan. The implication SE to F and the profiles of
`OmegaOneRandom` are already in the library.

A monotone relation uses only $\aleph_1$ coordinates. Use a disjoint
sequence of $\aleph_1$ fresh bits for the test set. Any name for a
normalising function restricted to the first $\delta$ ordinals uses
none of the test bits at or above $\delta$, for club many $\delta$.
If no neighbourhood at $g\ge\delta$ works, the lower part determines
the bit at $g$, contradicting the symmetry changing just this bit.
Consider a general small support criterion with random and Cohen
applications. Reuse the existing flip and support arguments. Check
the sign in the actual profile in the same extension.

Work in `Wip/SupportSeparation`, record a plan and progress in
`work/support-separation` and check the original claims against the
compiled library. If the support API is missing a general operation,
isolate it before proceeding. Avoid duplication.

This brief was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
