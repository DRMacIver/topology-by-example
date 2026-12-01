# Remaining literature integrations

> Historical handoff, superseded for execution by [the unified completion
> plan](unified-completion.md), 1 December 2026. Requirements and checkpoint
> evidence below are retained. Old pause, worktree and publication instructions
> describe the former session; current ownership and priorities are unified.

Status: paused at the owner’s request on 2026-12-01. This handoff preserves the full objective: integrate all 34 shortlisted space/family entries and all 27 theorem packages with complete Lean proofs, database entries and site exposition. The original source requirements remain in [scope.json](../notes/literature-integration/scope.json); the source review is [here](../notes/literature-mining/README.md).

## Completed work

The literature worktree completed S01, S02, S03, S04, S06 and S25, and T01–T05 and T15. This includes complete Erdős space, the MAD Ψ-space, Gillman–Jerison’s Λ, the Stone–Čech remainder, Misra’s E₀ and its Urysohn subspace, and both the printed sparse Eω construction and the explicitly distinguished connected all-pairs alternative. The printed Eω construction is disconnected; do not identify it with the alternative.

The last isolated literature milestone was `218ea75e`: 224 spaces, 825 theorem records, 57 main and 23 secondary properties, with all 658 tests, clean Lean build, full lint, content/generator checks and strict site checks passing. These are historical worktree counts, not counts of the combined repository. Detailed evidence is retained in the [execution ledger](../notes/literature-integration/README.md).

## Immediate restart and overlap audit

Also consult the parallel handoffs [remaining book spaces](remaining-book-spaces.md) and [connectedness study](connectedness-separation-study.md). Main now includes initial pseudo-arc chain infrastructure and a separate complete dyadic Erdős model with dispersion and norm-graph constructions. Reuse these where appropriate; do not identify the dyadic and reciprocal-coordinate models without a proved identification. The connectedness study’s generated certificates must be refreshed when the merged theory changes.

Local main independently added ordinary Erdős space and a Novák space before this merge. Reuse these entries rather than adding duplicate spaces. S20 and S27 in the historical scope ledger need reconciliation against their exact source requirements; a similar name or property signature is not sufficient evidence of completion. T14 remains incomplete until the ordinary Erdős dimension theorem has a checked proof and result page on the existing entry.

The newly drafted rational-coordinate model and dimension modules passed a targeted Lean build, but were not integrated because the main checkout already has an ordinary Erdős construction. Their recovery copies are in ignored task-worktree scratch storage under `work/literature-integration/ordinary-erdos-drafts/`. They are optional starting points, not committed deliverables. Adapt the sphere/coordinate-and-norm proof to the existing `ErdosSpace` type rather than introducing a second database entry.

Read-only overlap audit of the combined tree:

- **S20/T14:** `content/spaces/erdos-space/` and `Spaces/Erdos{Space,Clopen,SigmaCompact,Cardinality,Properties}.lean` already supply the ordinary-space entry and its property profile. Add sphere zero-dimensionality and small inductive dimension one on this existing type, using its rational coordinate map, `coordinate_cast`, the existing non-zero-dimensionality theorem and the coordinate-and-norm convergence criterion. Add the result pages and run the integration gates.
- **S27/T06:** `content/spaces/novak-space/` and `Spaces/NovakSquare.lean` prove countable compactness and its failure in the square. They do not yet supply the stronger non-pseudocompact-square result required by Gillman–Jerison 9.15 or the explicit Novák–Terasaka pair with intersection ℕ. Check source correspondence and reuse the involution/selection infrastructure. The general compact-factor times countably-compact transfer also remains outstanding; the existing compact-container theorem has a stronger hypothesis.
- Existing Bing **G** is not Bing **H**; the deleted Tychonoff plank is not the deleted ordinal square; the Hewitt condensed corkscrew is not the Hewitt realcompactification of Rudin’s space.

## Outstanding spaces and families

All items below remain obligations unless an audit of the combined repository discharges the exact requirement. “Pending” in the historical ledger is conservative, not a claim that main has no relevant implementation.

### S05: Bing's Example H

Bing (1951), Example H, pp. 185–186: normal, every closed set a Gδ, but not collectionwise normal. The construction retains the Hausdorff separation needed here.

Missing signature. Direct. Paracompact Hausdorff spaces are collectionwise normal, so H is not paracompact. Keep it distinct from Example G and Michael's subspace.

### S07: Moore's L-space

Moore, *A solution to the L space problem*, Theorem 1.3: a nonseparable hereditarily Lindelöf subspace of a product of circles.

Missing signature. Direct. Regularity comes from the ambient product. Hereditary Lindelöfness implies ccc. ZFC; do not import CH from older L-space constructions.

### S08: Peng–Wu L-group and powers

Peng–Wu (2018), Theorems 1 and 4, pp. 216, 218; §6, especially Proposition 20 and Lemmas 21–22, pp. 239–241. For each positive integer n there is a group G ⊂ ℝ^ω₁ with Gⁿ an L-space and Gⁿ⁺¹ neither normal nor metacompact.

Missing signature for the L-space members; additional interest in the product threshold. The n = 1 group overlaps queued S000179. Use a family and selected powers, not an unmotivated row for every integer. In this paper **weakly paracompact means metacompact**.

### S09: Rudin's Dowker space

Rudin's one-page announcement (1971), p. 246, gives the definition and asserts collectionwise normality and failure of countable paracompactness. Simon (1971) studies its realcompactification. The full Fundamenta Mathematicae 73 (1971), 179–186 paper is now available: §I defines the space, §II proves nonnormality of its interval product, and §III proves collectionwise normality.

Missing signature; already queued S000138. The full proof source has now been supplied and its page coverage visually checked. Proof reconstruction and Lean implementation remain pending.

### S10: Van Douwen's compact space with unique sequential limits

Van Douwen (1993), §§5 and 7, pp. 149–154: a countable compact T1 hyperconnected Fréchet space with unique sequential limits.

Missing signature; queued S000161. It is non-Hausdorff; first countability plus uniqueness of sequential limits would imply Hausdorffness, so it is not first countable. The homogeneous version in §9 uses `𝔞 = 𝔠`; do not attach that assumption to the basic construction.

### S11: Pseudo-arc

Nadler, 1.23 and Chapter XII: a nondegenerate hereditarily indecomposable arc-like metric continuum.

Missing signature; queued S000127. No nondegenerate arc can be a subcontinuum, hence every path is constant; nondegenerate metric continua are uncountable. The uniqueness theorem is attributed by Nadler to Bing; do not cite 12.11 as though it were itself the uniqueness theorem.

### S12: Regular countably compact ℝ-rigid space

Bardyla–Nyikos–Zdomskyy (2024), introduction, reports the ZFC example of Bardyla–Osipov: a nontrivial regular countably compact space with only constant continuous real functions.

Missing signature; **survey lead**, not the construction proved in the supplied paper. Connectedness follows because a nontrivial clopen partition gives a nonconstant real function. Find the original construction before implementation. Do not add first countability.

### S13: Ostaszewski's perfectly normal space

*Open Problems in Topology* (1990), Nyikos's chapter, around pp. 130–133; compare the 2007 Nyikos survey's construction discussion. Under ◇: a first-countable, countably compact, noncompact perfectly normal space.

Missing signature. This is the normal Ostaszewski example, not the separate nonnormal variant mentioned in Vaughan (1979). Survey lead for the original construction.

### S14: A Suslin line

*Open Problems in Topology II*, Gruenhage–Moore, discussion around p. 151, together with the ordered-space literature cited there. Under existence of a Suslin line, use a complete dense version. Its ccc and nonseparability, with first countability and Hausdorffness, give a missing signature.

Missing signature; assumption must be explicit. Fix the exact order convention and endpoint choices before building a compactification. No ZFC existence claim.

### S15: Filippov compactum

Same chapter, p. 151: under CH, resolve points of a Luzin subset of the sphere into circles, obtaining a perfectly normal locally connected nonmetrizable compactum.

Missing signature. Survey lead. Distinctive even without adding a new main property.

### S16: Fedorchuk's compact S-space

*Open Problems II*, Hart's chapter on Efimov's problem, p. 173: the ◇ construction gives a hereditarily separable compact space without nontrivial convergent sequences.

Interest and likely strong new combinations; no machine signature asserted here. The construction is not in the supplied survey. Retain one prototype, not every subsequent variant.

### S17: Todorčević's strong S-space A[H]

*Partition Problems*, Theorems 2.4–2.5, pp. 25–26. Under `𝔟 = ℵ₁`, an uncountable locally countable locally compact space whose every finite power is hereditarily separable and perfectly normal.

Interest: hereditary properties survive every finite power. Non-Lindelöfness follows from uncountability and local countability. The actual hypothesis is an unbounded family of size ℵ₁, not merely an arbitrary uncountable family. Direct construction.

### S18: First-countable locally compact Dowker space

*Open Problems II*, Szeptycki's Dowker chapter, p. 233: existence from a Souslin tree.

Interest and a different signature from the classic Rudin witness. Survey lead. Keep the tree assumption; do not silently identify it with CH.

### S19: Hereditarily separable locally countable Dowker space

Same chapter, p. 236: Nyikos's ◇ example, also locally compact and hereditarily normal.

Strong contrast with the nonseparable Rudin construction. Survey lead.

### S20: Ordinary Erdős space

Erdős (1940), pp. 734–736

Queued S000142. Its metric + totally disconnected + not zero-dimensional partial signature already matches the punctured Knaster–Kuratowski fan, but its Hilbert-space model and dimension theorem independently justify it.

### S21: Dyadic solenoid

Nadler, 2.8 and 2.16, pp. 21–25

An inverse limit of circles under degree-two coverings, with compact group structure, indecomposability, and strong homogeneity properties. The tested compact connected non-path-connected non-locally-connected metric signature matches the closed topologist's sine curve: select for interest, not a claimed new row.

### S22: Bucket-handle continuum

Nadler, 2.9, p. 22

Inverse limit of intervals with the tent map; a concrete indecomposable continuum. It is not the punctured Knaster–Kuratowski fan. Share inverse-limit infrastructure with the solenoid.

### S23: An arcless hereditarily decomposable continuum

Nadler, 2.27, pp. 28–30

Counterbalances the pseudo-arc: the absence of arcs does not force hereditary indecomposability. One representative is enough unless full row computation distinguishes variants.

### S24: Ważewski's universal dendrite

Nadler, 10.37, pp. 181–185

Universality among dendrites and explicit branching structure. Worth a page even if its present properties coincide with a simpler Peano continuum.

### S26: The deleted ordinal square Ω

Gillman–Jerison, 8L, p. 128

`(ω₁+1)²` with its top corner removed: countably compact, pseudocompact, nonnormal, with the whole square as its Stone–Čech compactification. This is **not** the repository's Alexandroff plank, whose topology is refined at a point of `(ω₁+1) × [-1,1]`. Check operator-generated overlap before making another page.

### S27: Novák-type space and the Novák–Terasaka pair

Gillman–Jerison, 9.15; *Open Problems II*, Vaughan, Example 2.2, p. 250

Countably compact subspaces of βℕ with badly behaved products: the GJ example has a square that is not pseudocompact; the pair has intersection ℕ and product not countably compact. Crosswalk against queued S000109 before naming anything new.

### S28: Hewitt realcompactification of Rudin's space

Simon (1971), principal theorems and corollaries

Queued S000208. Valuable as a worked realcompactification rather than a second unrelated Dowker definition. Check which ambient product subspace is identified with vY before reusing a type.

### S29: Small Dowker variants

*Open Problems II*, Szeptycki, pp. 234–236

Balogh's continuum-sized example and Kojman–Shelah's ℵω+1-sized example are cardinal-invariant priorities. Survey leads. Their cardinalities need not distinguish them in every model; do not generate separate rows solely from names.

### S30: Todorčević's pair X,Y

*Partition Problems*, Theorem 3.1, p. 27

First-countable Hausdorff X,Y are hereditarily separable and hereditarily Lindelöf in every finite power, but X×Y has an uncountable discrete subspace. Intrinsic product interest. **Do not add regularity**: the text explicitly warns about absence of uncountable regular subspaces.

### S31: Todorčević's finite-power threshold family

Same book, Theorem 3.6, p. 31

For each n > 1 a zero-dimensional space with no weakly separated subspace of size 𝔟 in its nth power, but a closed discrete subspace of size 𝔟 in its next power. Later cardinal-invariant work; do not replace “weakly separated” with “discrete.”

### S32: ℕ* with a weak P-point removed

Nyikos (2007), p. 2

Choose a weak P-point that is not a P-point. The remainder is locally compact and ω-bounded but not strongly ω-bounded. Intrinsic compactness distinction; requires the point-existence theorem, not an assumption that every free ultrafilter is such a point.

### S33: Vaughan's ω-bounded nonnormal space

Vaughan (1979), pp. 339 onward

ZFC, first countable, locally countable, locally compact, zero-dimensional and nonnormal, of size ℵ₁. Use as supporting material for the existing space/queue before adding a duplicate. It is nonseparable; it does not settle the separable version of Vaughan's question.

### S34: Todorčević compact ccc nonseparable space of size continuum

Partition Problems in Topology, Theorem 7.3, pp. 59–60



## Outstanding theorem packages

### T06: Compactness products and their failure.

Pair the compact-factor/countably-compact theorem with GJ 9.15 and the Novák–Terasaka pair. Record the positive transfer and the negative witnesses together. Search existing product transfers first.

### T07: Non-normal powers of discrete spaces.

Stone (1948), Theorem 3: ℕ^I is not normal for uncountable I. His corollary forces all but countably many factors of a normal product of nonempty T1 spaces to be countably compact; Theorem 4 gives the normality/paracompactness criterion for products of nonempty metric spaces. Concurrent work is already implementing powers of ℕ, so coordinate rather than duplicate.

### T08: Inverse limits of metric continua.

Nadler, 2.4: nonempty compactness and connectedness; surjectivity of projections under surjective bonding maps. Add projections, cylinders, and a usable inverse-limit model before writing three separate continuum constructions.

### T09: Peano continua.

Nadler, 8.18, 8.23 and 8.25: the Hahn–Mazurkiewicz characterization and arc/local-arc connectedness consequences. Check existing compact metrizable locally connected results before adding pages.

### T10: Dendrites and arc-like continua.

Nadler, 10.36 and 12.19–12.20: monotone inverse limits of dendrites remain dendrites; arc-like continua have inverse-limit representations by arcs and are planar. Defer specialised predicates to secondary properties unless used in a study.

### T11: Metrization and collectionwise normality.

Bing (1951), Theorems 3, 10 and 12: σ-discrete-base metrization, collectionwise normal Moore-space metrization, and full normality implying collectionwise normality. Translate old “fully normal” terminology against the project's definition; it is not just ordinary normality.

### T12: Countable powers and Gδ closed sets.

Heath–Michael (1971), Theorem 1.1 and Proposition 2.1: the countable power of the Sorgenfrey line is perfect, and a general finite-initial-product criterion yields perfectness of a countable product. Here “perfect” means every closed set is Gδ, **not perfectly normal**. The distinction is essential since the square is nonnormal.

### T13: Ellentuck category/Ramsey equivalence.

Ellentuck (1974), Corollary 8, Theorem 9 and Corollary 11: meager sets are nowhere dense in this topology; the Baire-property characterization of completely Ramsey sets; usual analytic sets are completely Ramsey. These enrich the existing Ellentuck space rather than adding a duplicate.

### T14: The Erdős dimension and square results.

Erdős (1940): both rational-coordinate and complete Erdős spaces have dimension one; the complete example is homeomorphic to its square. The dimension theorem is the substantive route to failure of zero-dimensionality, not a mere appeal to coordinate projections.

### T16: Dowker characterization.

*Open Problems II*, Szeptycki's introductory characterization: for a normal Hausdorff X, countable paracompactness is equivalent to normality of X×[0,1]. This provides both a theorem linking current columns and a product witness. The announcement alone does not prove the hard properties of Rudin's example.

### T17: PFA and hereditary normality.

Nyikos–Soukup–Veličković (1995), Theorem 0.1, Corollary 0.3 and Corollary 1.4: under PFA a countably compact T5 space has compact Fréchet–Urysohn closures of countable subsets; hence it is sequentially compact, and arbitrary products of such spaces are countably compact. This is more useful than merely copying one consequence from a survey.

### T18: OCA obstruction to γℕ-spaces.

Same paper, Theorem 1.1: under OCA no γℕ-space is hereditarily normal. Its consistency construction also shows that MA plus failure of CH does not suffice for all the stronger conclusions. This is directly relevant to the Franklin–Rajagopalan family; identify the actual space with the theorem's γℕ hypotheses before attaching a conditional value.

### T19: No regular S-spaces under PFA.

Todorčević, Theorem 8.9: PFA implies every regular hereditarily separable space is hereditarily Lindelöf. It is not a prohibition on L-spaces; Moore's ZFC L-space is compatible with it.

### T20: PFA and compact countable tightness.

Todorčević, Corollary 8.16: a nonempty compact countably tight space has a point of countable character. Keep the nonempty qualification when formalising. The source assumes Hausdorff spaces throughout. Related sequentiality results are cited in Nyikos–Soukup–Veličković, Theorem 1.3.

### T21: Topology refinement by orders.

Todorčević, Lemmas 0.0–0.1: refine by principal initial sets of a reflexive transitive relation; local character does not increase, and closedness of the relation preserves regularity/zero-dimensionality. This reusable construction explains multiple examples rather than treating each as an opaque topology.

### T22: Cardinal bounds.

Juhász (1980), §2, especially the cardinality bound involving Lindelöf degree and character, and §3, especially 3.16 (Čech–Pospíšil). A first-countable Lindelöf Hausdorff space has size at most 𝔠; lower character bounds in compact Hausdorff spaces give lower cardinality bounds. Recheck displayed inequalities from images before encoding general cardinal formulas: OCR is poor, and cardinal functions use conventions that often inflate finite values to ℵ₀.

### T23: 𝔭 = 𝔱.

Malliaris–Shelah, *Cofinality spectrum theorems*, main theorem and its cardinal-characteristic application. This should eventually identify two axiom interfaces rather than pretend they are independent assumptions. Full formalisation is a major project; the equality alone does not settle the existing Nyikos question.

### T24: Extension theorems for Nyikos spaces.

Bardyla–Nyikos–Zdomskyy (2024), Theorems 3.1–3.5: equivalences involving CH, `𝔟 = 𝔠`, and `𝔟 = 𝔰 = 𝔠` and embeddings into countably compact extensions. Their different weight, separation, and first-countability hypotheses must remain separate. In particular, the ℝ-rigid existence theorem has extra hypotheses; do not infer it solely from `𝔟 = 𝔰 = 𝔠`.

### T25: Ultrafilters, Ramsey properties, and βℕ.

Blass–Rupprecht, Proposition 6 and Theorems 28–29: cardinality of the ultrafilter space, selective-ultrafilter partition properties, and the Mathias theorem. Distinguish selectivity, P-points, and weak P-points; conditional existence of one kind is not a ZFC fact about all ultrafilters. Use this as a prerequisite package for ℕ* examples.

### T26: Selection principles and critical cardinalities.

Tsaban's survey, §§2–3 and the diagrams: Menger/Hurewicz/Rothberger-type distinctions, their cardinal thresholds, and concrete sets of reals satisfying stronger finite-power properties. These mostly repeat existing metric rows; postpone columns and focus first on definitions and implications. The survey includes updates to its own historical problem list: do not extract an “open” problem from an earlier paragraph without reading its update.

### T27: Parovičenko theory.

Hart–van Mill's updated βℕ problem survey, discussion of Parovičenko spaces and CH. Useful for a later uniqueness/universality study of ℕ*, not a claim that all compact zero-dimensional spaces are ℕ*. Check the full defining hypotheses in the cited primary theorem before attempting the characterization.

## Execution and acceptance

Work in coherent integration batches. Use targeted Lean builds and checks during development, then the full gates once a batch is ready. Keep one concise ledger of completed requirements, outstanding obligations and blockers; update it once per batch. Delegate independent constructions or proof audits with exclusive file ownership and integrate serially. Do not checkpoint individual supporting lemmas unless recovery needs or a change of mathematical direction justify it.

Suggested dependency order: reconcile ordinary Erdős and Novák overlaps; finish compactification/product witnesses; build inverse-limit foundations and metric continua; integrate normality/Dowker packages; then L-spaces, conditional constructions and the remaining cardinal/forcing packages. The cofinality-spectrum theorem and other major packages remain in scope and need explicit substantial-work estimates before implementation.

For every space: verify the source construction and parameter conventions, prove the mathematical results, settle all main properties or record honest literature-searched open problems under repository policy, add the minimal direct facts and result pages, and independently audit exposition against declarations. For every theorem package: enumerate every stated result and hypothesis, reuse checked existing results where exact, prove missing results, and add linked pages. No `sorry`, result-shaped axioms, unsupported novelty claims or source-layer corrections.

At each integration milestone run a clean project `lake build --wfail` (without rebuilding Mathlib), `lake lint`, the full Python test suite, `content check`, both generator checks, and strict site build. Inspect new rendered proof and local links. Generated checks must be regenerated rather than hand edited. Reference copies and scratch files remain ignored; no tracked local reference-copy filenames.

The owner has authorised this handoff merge into local main. This does not authorise pushing, deployment or contacting upstream projects. Future development should use a task worktree unless instructed otherwise.

## Initial merge verification

The final clean `lake build --wfail` passes all 19,515 jobs without errors or warnings, and full `lake lint` passes.

The reconciled database has 255 spaces, 850 theorem records, 57 main and 23 secondary properties. All 15 open cells are linked to explicit problems. Content validation and both generator checks pass. The full Python suite passes all 665 tests. Strict site generation produces 1,783 pages; all 323,270 local links resolve. Combining the independently developed Stone–Čech modules exposed three declaration-name collisions; the literature module’s internal basic-set definitions were renamed, preserving their mathematical statements.

## Combined handoff verification

Main advanced during verification to include the connectedness study and the book-space handoff. The final combined tree contains 263 spaces and 885 theorem records, with the same 57 main and 23 secondary properties and 15 explicitly documented open cells. Content validation and both generator checks pass. The final clean Lean build passes all 19,619 jobs without errors or warnings, and full lint passes. The strict site build produces 1,878 pages; all 334,027 local links resolve. A separate read-only merge audit confirmed preservation of both parents’ imports, bibliography and space-group membership. The full 709-test run passed 708 tests and exposed one expected-property fixture mismatch: the combined separation and realcompactness theory refutes realcompactness for six further non-Hausdorff family witnesses. Those six expected lists were updated, and the affected test passed on rerun. No production code or mathematical statements changed for that fixture correction.

## Blockers

No external blocker currently prevents further work. Most scope remains substantial unimplemented mathematics. Several source constructions need additional foundations or honest set-theoretic assumption interfaces; their difficulty does not discharge them. The goal is paused, not complete.

This plan was written by Codex (OpenAI’s AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
