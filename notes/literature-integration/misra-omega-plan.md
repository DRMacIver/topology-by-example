# Misra’s Eω: attachment audit and explicit alternative

S04 remains in progress. This parcel checks the printed attachment rule before attempting its connectedness proof. It does not publish Eω or mark the source theorem verified.

## Source checked

Misra, Example 5.3 and Theorem 5.4, printed pp. 358–360, were read in page images. On p. 358, the limit ordinals below ω₁ are enumerated in increasing order, and i(γ) denotes the index of the limit ordinal γ. On each strand of cells, and on the strand of row points, the attached pairs are consecutive ordinals and pairs (γ, i(γ)). Page 359 gives the adjunction along the two apices of a fresh E₀ for every such pair. Subsequent stages apply that rule to the newly added copies. Page 360 asserts an induction step saying that every continuous real function on the new stage is constant on its old part.

Let e be the inverse of i: the injective enumeration of the limit ordinals. Reversing the second kind of pair gives (β, e(β)); reversing a pair has no effect on whether a function takes equal values at its endpoints. Thus the printed rule uses the graphs of two injections on each strand: successor and e.

A web search for a correction found the publisher’s article record and later references to the example, but no correction in the returned results. This is not evidence that no correction exists. The mathematical assessment below rests on the checked pages and proofs, not on citation counts or absence of search results.

## Formal obstruction to the printed induction step

`Wip/MisraAttachment.lean` proves these statements:

1. Every continuous map from E₀ to a first-countable T₁ space identifies its two apices. The proof uses clopen fibres and the shared tail of row points in their closures.
2. Any countable set of cells in a fixed sheet and row is clopen in E₀.
3. For a countable family of injections on a set, every point belongs to a countable subset C invariant in both directions under every injection. The proof takes all finite words in the injections and chosen inverse functions. Injectivity ensures the inverse recovers each original point.
4. For any injective e on ω₁, there is a nonempty proper clopen set of cells invariant under all successor/e attachment pairs. Use (3) with successor and e on the column coordinate of one fixed sheet and row. Other strands miss this cell set entirely.
5. The adjunction is defined explicitly as a quotient of the old space plus a disjoint family of E₀ copies, identifying each apex with its assigned attachment point. A continuous function on the old space that agrees on each attached pair extends continuously by a constant on each new copy. This uses the quotient topology, not an asserted extension axiom.
6. Applying (5) to the Boolean indicator of the set in (4) gives a continuous Boolean-valued function on the first printed-pattern attachment stage that separates an old cell and an old apex. `exists_nonconstant_real_map` also formalizes the composition with the map from discrete Bool to the reals taking false to zero and true to one, giving the real-valued obstruction to the printed induction step.

The formal obstruction is parameterized by an arbitrary injective e; hence it applies to the order-preserving limit enumeration without requiring its construction in Lean. This parameterization does not assert the source’s target conclusion. `exists_nonconstant_map` states the two distinct values explicitly on images of old points, so it also rules out their accidental identification in the quotient.

The same extension is constant on every newly attached copy (`extend_copy`). Since subsequent attachments pair points within those copies, the nonconstant function can continue to extend by the same argument. A complete formal direct-limit construction has not yet been supplied, so the current Lean result is the first-stage obstruction, not a formally proved theorem about the final Eω. Do not claim the printed connectedness theorem has been formalized, or silently change the printed construction.

## Separate mathematical check

The orbit uses inverse functions only to ensure membership is preserved backwards; it does not assume those inverses are continuous. No topology is used in the orbit argument. The cell set is countable even though its row is uncountable; its openness follows from isolated cells and its closedness from the T₁ P-space property. The chosen sheet and row are fixed, so the invariant-set argument covers both cell strands and the separate strand of row points. A constant on an attached E₀ is continuous regardless of that space’s connectedness. The equality at both endpoints is checked before descending to the quotient. These facts make the obstruction independent of any Hausdorffness claim about the adjunction.

## Explicit all-pairs alternative

For the intended connected Hausdorff P-space construction, an explicit alternative is to attach E₀ along **every pair** of old points at each stage. This differs from the printed sparse attachment pattern and must be named as such in any eventual page. The formal quotient definition already supports it. `apply_base_eq_allPairs` proves that every continuous map to a first-countable T₁ space is constant on the old part after one all-pairs attachment. The adjunction also has a P-space instance, derived from sum, disjoint-union and quotient permanence.

Remaining work: prove the old-space and copy embeddings, Hausdorffness and compatible neighbourhood extension; implement the countable direct limit; prove its P-space property, Hausdorffness and connectedness; resolve its full property profile and cardinality; explicitly distinguish the repaired construction from the source; write and independently audit its pages and pass all integration gates. S04 is not complete. The printed construction’s discrepancy must remain recorded rather than being hidden by the alternative.

The standalone attachment module builds successfully without reported warnings. No new database record, public page or global verification checkpoint is claimed by this proof parcel. No upstream contact is planned.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
