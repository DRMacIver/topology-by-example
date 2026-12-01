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

## Second parcel: attachment topology and the direct limit

`Wip/MisraAttachmentTopology.lean` now proves the following for arbitrary attachment pairs, not just all pairs:

- Compatible subsets of the old space and the copies descend to subsets of the quotient. Openness, clopenness, and disjointness descend when they hold on every constituent.
- An open old subset extends by adding the corresponding single-sheet apex tails in every copy. Two disjoint old open sets have disjoint open extensions with exactly the prescribed old traces.
- The old-space map is a closed embedding. A set-theoretic old-point label proves injectivity; open extensions prove the induced topology; every genuinely new point has a clopen neighbourhood avoiding the entire old space.
- The adjunction of a Hausdorff old space is Hausdorff. Two old points use the disjoint open extensions. Any pair involving a genuinely new point uses a clopen separator obtained inside that point’s copy, avoiding the apices.

The proof does not assume that a whole E₀ copy embeds when its two attachment points coincide. In particular the all-pairs construction includes diagonal pairs, and the Hausdorff proof still applies. Only the old-space embedding is claimed here; an embedding theorem for the apex-deleted part of a copy has not yet been packaged.

`Wip/MisraAllPairs.lean` defines the finite stages recursively, their quotient topologies, and their closed bonding embeddings. Each stage is Hausdorff and a P-space. It defines the limit as the quotient of the disjoint union of stages by the successive bonding identifications, proves continuity and compatibility of all stage maps, and obtains the P-space property by quotient permanence.

For a continuous map from the limit to a first-countable T₁ target, the all-pairs lemma at stage n+1 makes the map constant on stage n. A compatible distinguished point identifies these constants across stages. Thus every such map is constant on the limit. In particular the limit is strongly connected, and hence connected; its nonemptiness is explicitly witnessed. A separate set-theoretic retraction to stage zero proves injectivity of the initial-stage map and nontriviality of the limit. This retraction is not claimed continuous.

### Separate mathematical check

The quotient patches enforce membership agreement at both apices before descending. Tail extensions include exactly those apices whose attachment points belong to the old subset; disjointness follows because opposite-sheet tails are disjoint and equal-sheet tails cannot be selected by disjoint old sets. At a genuinely new point, the existing clopen refinement theorem for non-apex E₀ points is applied to the complement of the two apices and the point to exclude. Hence the single-copy clopen set descends without creating an old point in it.

The stage constancy argument uses a continuous restriction of the limit map to the *next* stage; it does not assert that a map on a single finite stage is constant everywhere. The limit is the final-topology quotient, so quotient permanence applies to its P-space property. Connectedness and nontriviality are proved independently: no Hausdorff limit instance is used or assumed. The compatible collapse to stage zero is purely set-theoretic and supplies no separation conclusion.

## Third parcel: Hausdorff limit, embeddings and cardinality

`Wip/MisraLimitTopology.lean` proves Hausdorffness of the limit and an embedding of every finite stage. For an open set prescribed at stage n, its traces at earlier stages are preimages along the finite bonding maps, while its extensions at later stages are iterated tail patches. The resulting family has exact matching traces at every successive bonding map and therefore descends to an open set in the quotient limit. The same construction preserves disjointness. Two distinct limit points can be represented at a common finite stage; separating them there and extending the two open sets proves Hausdorffness. Exact traces prove the induced topology, and singleton complements prove injectivity of each stage map.

`Wip/MisraLimitCardinality.lean` proves every finite stage and the limit have cardinality ℵ₁. At each attachment, the old stage and its ℵ₁ many copies of E₀ give an upper bound ℵ₁; the old-space embedding gives the matching lower bound. The countable disjoint union of stages still has cardinality ℵ₁, so its quotient does too, using the injected initial E₀ for the lower bound. The existing CH lemmas supply the two conditional continuum comparisons.

`Wip/MisraLimitProperties.lean` proves the limit is not Urysohn, not countably compact and not ccc. The first obstruction comes from the embedded initial E₀. Countable compactness would make this T₁ P-space finite, contradicting its cardinality. To obstruct ccc, extend each isolated singleton of a fixed initial row to the limit using the same disjointness-preserving extension; these extensions are open and nonempty, and their traces prove they are distinct.

### Separate mathematical check

No arbitrary union of neighbourhoods is assumed open in the limit: the construction proves compatibility and openness on every stage, then uses the actual quotient topology. In the Hausdorff argument, distinct quotient points have distinct representatives at a chosen common later stage; this direction does not presuppose injectivity of the canonical stage maps. The proof of those maps’ injectivity is supplied independently by exact traces. Cardinal bounds use surjections for quotients and injections for lower bounds, never equality of a quotient with its source. The ccc argument does not incorrectly infer ccc heredity from an embedding: it explicitly extends an uncountable disjoint family of open sets.

A staged definition now lives at `staging/spaces/misra-all-pairs-limit/`, explicitly naming the all-pairs construction and its difference from the printed example. It is not promoted or published. The exploratory property worklist uses the newly proved properties as assumptions and identifies remaining proof obligations. The exploratory worklist leaves ten main cells: the two continuum comparisons already follow from the cardinality theorem but are not yet recorded; the eight additional proof obligations are biconnectedness, countable metacompactness, countable paracompactness, having a dispersion point, local connectedness, metacompactness, second category and semiregularity. Closedness of the finite stages inside the limit has not yet been proved; only their embeddings and the closedness of successive bonding maps are currently available.

Remaining work: finish the full property analysis, write and independently audit the value/result pages, decide how to present the recorded source discrepancy alongside the explicit alternative, and pass every integration gate. S04 is not complete. The printed construction’s discrepancy must remain recorded rather than being hidden by the alternative.

The standalone modules compile; no new published space or global verification checkpoint is claimed by these proof parcels. No upstream contact is planned.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
