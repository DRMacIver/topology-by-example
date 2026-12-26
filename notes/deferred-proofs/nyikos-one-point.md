# One-point compactification of Nyikos's diamond Dowker space

The extra consequence of Nyikos §1 was explicitly left in notes/unified-execution/batch-9/nyikos-source-coverage.md. The current construction is in Spaces/NyikosPart03.lean. All its principal estimates transfer through the physical homeomorphism. The following proof uses those estimates and does not alter either the ladder system or the underlying construction.

## Compactification criterion in ZFC

Let X be locally compact Hausdorff. Its one-point compactification K is C-closed precisely if every countably compact subspace of X is compact. Necessity follows by taking images of countably compact sets in K, which must be closed and thus compact. For sufficiency first note that every countably compact subset of K missing ∞ is closed by the hypothesis and the embedding of X. If a countably compact set A contains ∞ take any x ≠ ∞ in its closure. Choose a closed neighborhood C of x in K missing ∞. The trace A∩C is countably compact and does not contain ∞ so is closed. Its closure contains x, as required.

When X is completely normal K is completely normal. Our ZFC result on countably compact completely normal Hausdorff C-closed spaces yields the Fréchet–Urysohn property of K in this case, and the converse follows from sequential Hausdorff spaces being C-closed.

## Nyikos application

In block coordinates a countably compact subset A is closed since the space is first countable Hausdorff. The increasing countable cover by open finite-height sets places A inside one finite-height set. By Nyikos's upper-right closure lemma every closed subset of a finite-height set is countable. Thus A is Lindelöf and countably compact, hence compact. This applies to arbitrary admissible choices E and G. Transfer to the physical Nyikos space by the homeomorphism. Consequently its one-point compactification is Fréchet–Urysohn. It preserves hereditary separability, scatteredness and complete normality. Every closed set missing ∞ is countable. No countable intersection of open neighborhoods of ∞ equals that singleton since the space has size ℵ₁ and countable unions of countable sets are countable. The compact Hausdorff pseudocharacter bound makes the character of ∞ exactly ℵ₁ by intersecting the complements of all ordinary singletons. In particular the compactification fails first countability.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
