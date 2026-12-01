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

## Fourth parcel: closed nowhere dense stages and staged records

`Wip/MisraLimitClosedStages.lean` proves that every canonical stage map is a closed embedding. Its range has whole-space trace on earlier stages and exactly the finite bonding image on later stages. These traces are closed, so the quotient topology makes the range closed in the limit. The closed initial E₀ transfers its failure of countable paracompactness to the limit.

Each stage image is nowhere dense. Any neighbourhood of an old point x, pulled back to the next stage’s copy attached along (x,x), contains a genuinely fresh cell. Thus no limit neighbourhood at an old point can lie inside that stage image. The stage images form a countable cover, proving the limit is meagre. The diagonal pair is allowed by the definition, and the old-point label proves that the chosen cell was not identified with any old point.

The staged space now has ten direct value pages, three result records (cardinality, closed stage embeddings, nowhere dense stages), and the definition. The general closed-subspace permanence theorem for countable paracompactness is staged alongside it. The staged validator reports 51 of 57 main properties settled and only six outstanding property cells, plus the expected Wip module notice. The two continuum comparisons are now recorded with all four CH/negated-CH cases.

### Separate exposition check

The proof of connectedness uses the already proved constancy of continuous real functions and links to the implication from strong connectedness to connectedness, not to the reverse P-space implication. Hausdorffness is proved with compatible open extensions, not assumed from closed bonding embeddings alone. The ccc page explicitly extends the initial disjoint open family. The countable-paracompactness page now uses the proved closed initial embedding and the general permanence theorem. The category page uses the countable cover by closed nowhere dense stages; it does not infer meagreness from the P-space property alone. The result statements match the named declarations. The definition and source note explicitly distinguish all-pairs attachment from the printed sparse pattern. The general closed-subspace proof adds the open complement of the closed image to the lifted countable cover, then restricts a locally finite refinement.

### Remaining proofs and possible approaches

The six unresolved main properties are biconnectedness, having a dispersion point, countable metacompactness, metacompactness, local connectedness and semiregularity. These are proof obligations, not recorded open problems.

Two approaches to test, not yet theorems:

- For biconnectedness, recursively colour each stage with two colours, preserving old colours. Give fresh non-apex points the colour of the first attachment point, and apices their assigned old colours. Every copy attached between two old points of the same colour is entirely that colour. Therefore the all-pairs constancy argument may apply separately to each colour class in the limit. If both classes are proved nondegenerate and connected, they form a partition refuting biconnectedness and hence a dispersion point. The colouring is not continuous on the whole connected limit; no continuity of that colouring should be asserted.
- For semiregularity, test whether canonical tail extensions give regular open sets in the limit. If an old point is outside such an extension, its diagonal copy at the next stage is also excluded. Every neighbourhood of that point meets a fresh cell there; suitable disjoint open extensions of the cell may show it lies outside the closure of the original extension. This needs a rigorous compatibility argument for extensions begun at different stages before drawing a conclusion.

Remaining work: finish those properties, complete and independently audit the pages, present the recorded source discrepancy alongside the explicit alternative, run generated Lean checks on the complete staged records, and pass every integration gate. S04 is not complete. The printed construction’s discrepancy must remain recorded rather than being hidden by the alternative.

The standalone closed-stage module builds successfully without reported warnings. No new published space or global verification checkpoint is claimed by this proof parcel. No upstream contact is planned.

## Fifth parcel: two connected colour classes

`Wip/MisraLimitColour.lean` implements the colouring proposed above. It proves compatibility across attachment quotients and along every bonding map. Each class contains an initial apex and an initial cell, which remain distinct by the initial embedding. For any two points of one class, choose representatives at a common finite stage. The copy attached to that pair at the next stage lies entirely in the class. The E₀ apex lemma therefore makes every continuous map from the class to a first-countable T₁ target constant. Both classes are strongly connected and connected. They give a partition refuting biconnectedness; consequently there is no dispersion point.

The new module builds without reported warnings. The staged biconnectedness value and connected-colour-class result, together with a staged general apex-identification theorem, bring the worklist to 53 of 57 main properties. Remaining: countable metacompactness, metacompactness, local connectedness and semiregularity. Full integration gates remain outstanding.

### Separate mathematical and exposition check

The colouring is never asserted continuous. The quotient identifications preserve it because the apex colours are assigned from the attachment endpoints. When endpoints have the same colour, every point of their copy, including both apices, has that colour. The map from that copy into the colour subspace is continuous because its composite with the inclusion is continuous. Advancing representatives preserves colours, so the common-stage argument applies to arbitrary points of the class, not just to initial-stage points. Nondegeneracy follows from an injective stage map and two distinct constructors, independently of connectedness. The partition is exhaustive because there are exactly two Boolean colours, and disjoint because they differ. The result page states precisely the constructed colouring and these conclusions; the general apex lemma now has its own proof page. The four remaining properties are not presented as open problems or settled values.

## Sixth parcel: semiregularity

`Wip/MisraLimitRegularOpen.lean` proves that the all-pairs limit is semiregular. More strongly, every open limit subset O has a regular open refinement with exactly the same trace on any prescribed finite stage. This resolves the earlier proposed tail-extension approach, including the previously missing requirement that refinements stay inside O.

First, any open subset V whose later-stage traces are contained in tail extensions of the preceding traces is regular open. If x is outside V, a diagonal copy attached at a stage representing x has no point in that stage's tail patch. Every neighbourhood of x meets a fresh cell of that copy. A single-copy clopen neighbourhood of that cell is disjoint from the next trace of V. Its forward tail extensions remain disjoint from later traces of V, and hence give an open limit neighbourhood outside the closure of V. This rules out x being in the interior of the closure of V.

For the refinement, begin with O's exact trace on a chosen stage and iterate tail extension followed by intersection with the next trace of O. The clipping removes no old point, since all preceding traces were already contained in O. Earlier stages use O's traces unchanged. These compatible open traces descend to an open subset of O. They satisfy the tail bound above and therefore give a regular open set. Choosing the starting stage to represent any specified point of O proves the base property.

### Separate mathematical and exposition check

The diagonal-copy argument uses the actual all-pairs definition, including repeated endpoints; it assumes no embedding of a copy whose apices coincide. A single-copy patch avoids both apices, so it descends and stays disjoint from the tail patch. Disjointness of the two limit sets is checked at a common sufficiently late stage, not assumed from a single earlier trace. The neighbourhood in the contradiction is the preimage of the interior of the closure, so the fresh cell's limit image lies there. Its disjoint open extension then contradicts membership in the closure. The clipped extension's compatibility uses containment in O; merely intersecting arbitrary extensions without this containment would not justify exact traces. The regular-open-refinement result page states the same conclusion as the named theorem, and the semiregularity page applies it at a stage representing the chosen point.

The standalone module builds without warnings. An import check synthesizes the semiregularity instance, and an axiom audit of the two regular-open theorems reports only `propext`, `Classical.choice` and `Quot.sound`. The staged validator now reports only three unresolved properties (countable metacompactness, metacompactness and local connectedness) and the expected Wip notice: 54 of 57 main properties are settled. Full integration and clean global verification remain outstanding, and the source discrepancy remains separate from this all-pairs alternative.

## Seventh parcel: failure of local connectedness

`Wip/MisraLimitLocalConnectedness.lean` proves that the all-pairs limit is not locally connected. It first proves that tail extension preserves binary unions and composes across intermediate stages. An eventual-trace equality lemma shows that restarting a canonical extension at a later stage gives the same limit set.

Take the canonical extension O of the whole initial stage and an initial point x. Any open neighbourhood C of x inside O meets a fresh point y at the next stage. The attachment theorem gives a clopen separator W of y from x in that stage. Intersect the trace of O with W and its complement, and extend both parts by tails. Their extensions are disjoint open sets whose union is O; each meets C. Hence C is not preconnected. The existing local-connectedness neighbourhood basis would supply such a connected open C, giving the contradiction.

### Separate mathematical and exposition check

No singleton is assumed open in the limit. The fresh point comes from the diagonal attached copy and the actual preimage of C. A point outside the old-stage image has a non-apex representative, so the attachment separator theorem applies; this step does not assume that arbitrary whole copies embed. The two extensions partition O because both binary unions and restart compatibility are formally proved. Their traces retain x and y on opposite sides, and both points remain in C. The argument proves failure at every initial point; a single explicitly chosen apex suffices to refute local connectedness. The property page states this neighbourhood obstruction without claiming total disconnectedness of O or any stronger unproved assertion.

The standalone module builds without warnings. A separate import checks the negative local-connectedness declaration, whose axiom audit reports only `propext`, `Classical.choice` and `Quot.sound`. The staged records now settle 55 of 57 main properties. Only metacompactness and countable metacompactness remain, followed by the integration gates.

### Next covering argument to test (not yet a theorem)

A possible proof of metacompactness is to choose point-finite open refinements separately on the initial stage and on the fresh part of each later stage. Extend each chosen set canonically to the limit and intersect it with its assigned member of the original limit cover. This preserves its trace at its birth stage. Tail extension should preserve point finiteness: a fresh point can belong only to sets associated with one of its two attachment endpoints. A point represented at stage m lies in no sets born after m, and only finitely many birth stages precede m. For the fresh-part refinements, the non-apex part of each copy splits into row neighbourhoods; each row is a closed subspace of the already metacompact E₀. The needed embedding and disjointness facts for those row copies still require formal proof. This is an approach, not evidence for either remaining property value.

## Eighth parcel: metacompactness and the complete staged profile

`Wip/MisraPointFinite.lean` proves point finiteness is preserved by tail patches, finite iteration and passage to the limit. A fresh point's membership indices are contained in the union of the finite supports of its two attachment endpoints. It also constructs point-finite open fresh-piece families directly using row neighbourhoods and cell singletons. This avoids the proposed intermediate row-embedding theorems; no such embeddings are assumed.

`Wip/MisraLimitMetacompactness.lean` assigns fixed pieces at each birth stage. Initially, the two apices receive the whole E₀, each row point receives its whole row, and each cell receives its singleton. Positive birth stages use only fresh row pieces and fresh cell singletons, with empty pieces at the identified apices. Each family is point finite. A point represented at stage m belongs to no extended piece born after m. Therefore the union of the extended families over birth stages is point finite at each point. Every limit point is the centre of one of these pieces: its representation either reduces to an earlier stage or is a genuinely fresh non-apex point. Intersect each extended piece with a cover member chosen for its centre. The resulting family remains point finite, is open, refines the cover, and covers the limit. This proves metacompactness and hence countable metacompactness.

### Separate mathematical and exposition check

Membership supports are finite for the indexed families, which is stronger than finiteness of the distinct sets containing a point. The final proof passes to the range family by a finite image argument, so duplicate or empty pieces cause no problem. The initial family includes both apex pieces; their contribution is finite even though both pieces are the whole space. New-stage apex pieces are empty, ensuring that late births cannot contain old points. The finite bound is pointwise: a representative at stage m only meets pieces from the finitely many stages up to m. It is not an unjustified assertion that a countable union of point-finite families is point finite. Finally, coverage after intersection with assigned cover members uses the centre representation of each point; it does not assume that arbitrary intersections preserve a cover.

Both standalone modules build without warnings. Separate imported examples synthesize metacompactness and countable metacompactness, and their axiom audits report only `propext`, `Classical.choice` and `Quot.sound`. The staged validator reports the space ready to promote, with all 57 main properties settled and only the expected Wip module notice. The full generated content assertions compiled successfully on a scratch copy with the staged module added to the generator's import list; only the expected Wip location validation was exempted. This checks all direct and derived property expressions and all conditional cases against the actual Lean declarations. No canonical generated file is edited. Promotion, complete exposition audit, clean library build, lint, Python tests and strict site verification remain to be done. S04 remains in progress, with the printed-construction discrepancy explicitly separate from this alternative.

## Integration checkpoint

All twelve Misra attachment and limit modules now live under `Spaces/`; the staged space and two theorem records have been promoted to `content/`. The separate complete exposition audit is `misra-all-pairs-check.md`. The ordinary generators ran without staging exemptions. Clean build without warnings, lint, content validation, both generator freshness checks, all 658 tests and the strict site build passed. Lint required two field docstrings and removal of two redundant simp registrations; no mathematical statement changed. The site has 1,554 pages, and all 25 proof links on the three new pages resolve. The complete signature differs from all existing signatures. Counts are 221 spaces and 815 theorems, with the same seven open cells and 72 pinned source differences.

The all-pairs alternative is integrated and verified in the worktree. The full S04 source item remains in progress: the printed sparse-pattern final limit and its discrepancy are not silently replaced by this construction. No merge, push or deployment was performed. The rest of the 34-space/family and 27-theorem-package scope is unchanged.

## Sparse-limit follow-up

The page images of pp. 359–360 were rechecked after the all-pairs checkpoint. `Wip/MisraSparseLimit.lean` now models the entire printed iteration: the initial E₀, successive attachments along strands in the just-added copies, and the final quotient of the stage sum. Enumeration pairs have the printed orientation (e(β),β). The invariant initial Boolean indicator extends constantly on every new copy, satisfies every later attachment agreement, and descends continuously to the limit with two different initial values. Lean proves failure of preconnectedness and connectedness for every injective enumeration parameter. The finite stages are Hausdorff P-spaces and the limit is a P-space.

The source correspondence and separate mathematical check are in `misra-sparse-check.md`. The new standalone module builds without warnings. Imported axiom checks use only `propext`, `Classical.choice` and `Quot.sound`. A general theorem page defining the full sparse pattern is staged; its content validation passes, and scratch-generated Lean assertions compiled successfully. This supersedes the earlier limitation to a first-stage obstruction, but the public theorem and its integration gates are still pending. The integrated all-pairs space remains distinct.

## Sparse discrepancy integration checkpoint

`Spaces/MisraSparseLimit.lean` and `content/theorems/misra-sparse-limit-disconnected.md` are now integrated, with a link from the all-pairs space's explanation of the construction difference. The clean build passed without warnings, lint passed, content and generator checks passed, all 658 Python tests passed, and the strict site build passed (1,556 pages). The theorem's source note and proof link were inspected. Counts are 221 spaces and 816 theorems; open cells and pinned differences are unchanged. The detailed audit is `misra-sparse-check.md`.

This completes integration of the full-limit discrepancy theorem, not a complete database analysis of the original sparse limit. That remaining S04 work is recorded in `misra-sparse-profile-plan.md`. The full literature objective remains active. No merge, push or upstream contact was performed.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
