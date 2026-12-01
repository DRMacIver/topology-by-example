# Gillman–Jerison's Λ: construction and proof plan

S03 is in progress. This parcel follows the completed sparse Misra integration and uses the existing compactification and pseudocompactness infrastructure. The full 34-space/family and 27-theorem-package objective remains active.

## Source and construction

Gillman–Jerison, §6P, p. 97 defines Λ by deleting βℕ minus ℕ from βℝ. Section 6.10(b), p. 91 identifies the closure of ℕ in βℝ with βℕ; §6.9(a), pp. 89–90 explains the identification using C*-embeddedness. These passages were checked in the local text extraction. The formal carrier is the subtype of `StoneCech ℝ` outside `closure (range lambdaNat) \ range lambdaNat`, where `lambdaNat n` is the Stone–Čech image of the real number n. Thus the deletion is performed in the actual ambient compactification, with no assumed embedding of an unrelated ultrafilter space.

The identification of that closed hull with the existing βℕ model remains a proof obligation. It should be established from extension of bounded continuous functions on the closed discrete natural-number subset of ℝ, not added as an axiom or silently assumed from notation.

## Proved foundation

`Wip/GillmanJerisonLambda.lean` now proves:

- the inverse image of the natural-number hull under the real Stone–Čech unit is exactly ℕ;
- every real point survives the deletion, with a continuous embedding into Λ;
- the real line is dense in Λ, so Λ is connected and separable;
- Λ is completely regular Hausdorff as a subspace of βℝ;
- the natural-number inclusion in Λ is a closed embedding, and consequently Λ is not countably compact.

The separate mathematical review checked that the first hull-trace equality uses the closedness of the natural numbers in ℝ and the embedding property of the Stone–Čech unit. For density, the closure of the real image in the subtype is the inverse image of its ambient closure, which is all of βℝ. For closedness of ℕ in Λ, its range is exactly the inverse image of the closed natural-number hull: membership in the hull together with survival of the deletion forces membership in the original natural-number image. The discrete topology comes from the composite embedding through ℝ. Countable compactness would pass to this closed copy of ℕ, whereas a countably compact discrete P-space is finite.

The standalone target builds with `--wfail` and passes environment lint. The complete-regularity, connectedness and separability instances synthesize. The hull-trace, density, closed-embedding and countable-compactness obstruction declarations use only `propext`, `Classical.choice` and `Quot.sound`. This is a staged foundation checkpoint, not a completed database entry.

## Remaining obligations

1. Prove the closed-hull identification with βℕ and the relevant bounded-function extension facts. Keep the existing ultrafilter model and the actual ambient hull explicitly related.
2. Prove pseudocompactness. The source's hint reduces an unbounded function on Λ to unbounded values on a closed real subset disjoint from ℕ. Such a subset's Stone–Čech closure survives the deletion, giving a compactness contradiction. The closed-subset extraction and separation of the two hulls require proofs.
3. Derive nonnormality from the normal pseudocompact/countably compact implication, and non-realcompactness from the established compactness characterization. Check the precise separation conventions of each supporting theorem.
4. Prove the additional §6P facts: ℕ is C*-embedded but not C-embedded in Λ; it is a closed Gδ but not a zero-set. The Stone–Čech equality βΛ = βℝ and the density of Λ minus ℝ in βℝ minus ℝ are further source results to account for explicitly.
5. Determine and prove the complete profile on all 57 main properties, including the cardinality, local and path connectedness questions; compare the resulting signatures with the current grid. Do not replace missing proofs with unsupported values or artificial open questions.
6. Prepare database records and result pages, run the real generated checks on a scratch copy, review the exposition separately, promote the modules, and run all full integration gates and rendered-link checks. No merge, push or deployment is authorized.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
