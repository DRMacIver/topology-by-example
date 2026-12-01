# Expanded literature: integration execution

Started 2026-12-01, on the owner's explicit goal to integrate **all** new material in the research shortlist, with full Lean proofs, database records and site pages. This supersedes the shortlist's earlier scheduling deferrals; it does not weaken proof or publishing requirements.

`scope.json` preserves all 34 space/family entries and all 27 theorem packages. A package is not complete because one easy lemma from it has been proved. Its individual requirements must be split and matched with evidence as implementation proceeds. Existing implementations can discharge an item only after inspecting the definitions, theorem statements, content records and site output. Conditional constructions must use honest set-theoretic hypotheses, not axioms asserting the desired topology theorem.

## Completion gates

For each space/family: source construction checked; faithful Lean type; mathematical results proved; all required main-property cells resolved according to the repository's open-problem policy; content and bibliography integrated; generated checks compile; independent exposition check; published site includes it. Preserve family parameter distinctions and remove aliases only when their identification has been checked.

For each theorem package: enumerate its stated results, search existing declarations, prove all missing relevant results without `sorry` or new result-shaped axioms, add theorem pages and links, check hypotheses against the source and content, and compile the generated checks. Major packages such as cofinality-spectrum theory and conditional S-space theory remain in scope; their difficulty is not a reason to relabel them as documentation-only tasks.

At integration checkpoints: clean project Lean build with no warnings, `lake lint`, content checks, both generators' checks, complete pytest, strict site build. For this task, checkpoints stay in the task worktree: the owner explicitly required worktree integration, and no merge, push or deployment is performed. Intermediate isolated proof parcels may be checkpointed before these global gates, but are not represented as published or complete.

## Execution order

1. P-space theory, feeding the three Misra spaces; almost-disjoint-family machinery feeding Ψ and van Douwen.
2. Compactification and pseudocompactness infrastructure feeding Λ, ℕ*, the deleted ordinal square and Novák examples.
3. Metric/inverse-limit infrastructure feeding Erdős spaces, pseudo-arc, solenoid, bucket-handle and dendrites.
4. Normality and covering theory feeding Bing H and Dowker spaces, including the supplied full Rudin proof.
5. L-spaces/L-groups, Todorčević constructions and conditional compacta.
6. Cardinal invariants, forcing consequences, extension theorems, selection principles, Parovičenko theory and the full remaining theorem packages.

This is a dependency order, not a scope reduction. Existing completed material and reusable lemmas may change the order.

## First parcel: P-spaces

The module `lean/TopologyByExample/Theorems/PSpaces.lean` defines the unbundled P-space property and proves countable-intersection closure, invariance under inducing maps and homeomorphisms, subspace permanence, discrete-space examples, closed countable subsets, discreteness of countable subspaces and first-countable T1 spaces, open fibres of continuous maps into first-countable T1 targets, and constancy on preconnected domains. It includes the equivalence of preconnectedness and strong connectedness for P-spaces.

Validation: `lake build TopologyByExample.Theorems.PSpaces` passes without warnings. Twelve theorem records and the secondary property are now integrated; a scratch-copy run of the real content generator and Lean check passed. Worktree verification passed: a clean `lake build --wfail`, `lake lint`, content validation, both generator checks, and strict site build (1,490 pages). The full Python run passed 657 tests with the optional clone check skipped; after copying the available source clone into ignored worktree scratch storage, all 8 source-layer tests passed, including that check. All twelve new theorem pages were checked for their proof and source links. Those remaining permanence and Lindelöf results are handled by the second parcel below. The subsequent proof pass also established sequential discreteness, finiteness under countable or sequential compactness, regular-space zero-dimensionality, quotient permanence and total separation under functional Hausdorffness. A separate prose check matched all twelve statements and proofs to the declarations, including empty spaces and separation hypotheses. T02 is verified in the worktree; T01 remains incomplete. Public deployment is not claimed.

## Second parcel: permanence and Lindelöf P-spaces

`Theorems/PSpacesPermanence.lean` completes the shortlisted sum, finite-product, infinite-product obstruction and local-compactness results, and all three results listed in T03. Its neighbourhood-filter characterization also makes the proofs reusable. Thirteen further theorem pages include the discrete-to-P-space implication and product/sum rules usable by the database. The binary Lindelöf product proof only requires the first factor to be a P-space; the finite dependent-product theorem handles the symmetric family statement, including the empty family.

The [separate statement and exposition audit](p-space-permanence-check.md) records the correspondence of all thirteen pages with their declarations and checked source passages. The real generator and its Lean output passed on a scratch copy before content integration. Clean worktree build and lint passed, as did content validation, both generator checks and the strict site build (1,504 pages). All thirteen proof links and all eleven source links were inspected. The full Python suite passed all 658 tests. T01 and T03 are verified in the worktree alongside T02; no merge or public deployment is claimed. This brings the worktree to 796 theorem records; no new space is claimed by this parcel.

The compact-factor pseudocompactness proof was subsequently integrated in the third parcel below.

## Third parcel: realcompactness and compact-factor products

`Theorems/PseudocompactProduct.lean` proves T04 in both factor orders without separation assumptions. `Theorems/Realcompact.lean` implements all T05 requirements: the canonical closed evaluation embedding and its equivalence with a closed embedding into a real power; closed-subspace and arbitrary-product permanence; compact Hausdorff realcompactness; and compactness of pseudocompact realcompact spaces. The new property is secondary. Ten theorem pages and the real line's realcompactness fact are integrated.

The [source and exposition audit](realcompact-check.md) records the hypotheses, the evaluation-map convention and the corrected Gillman–Jerison locator. Scratch-generated checks compiled before integration. Clean build, lint, content validation, both generator checks and strict site build passed (1,517 pages). All ten theorem proof/source links, the property citation and the real-line fact were checked. The full suite passed all 658 tests after updating two witness-specific expected lists: non-Hausdorffness now implies non-realcompactness for the closed-ray and right-order copies of the first uncountable ordinal. The exact affected test also passed separately. T04 and T05 are verified in the worktree; no public deployment is claimed. The database has 806 theorem records and 23 secondary properties.

## Fourth parcel: the MAD Ψ-space

The almost-disjoint-family module proves maximal extensions by Zorn's lemma. Three permanent Ψ-space modules construct the finite-tail topology, prove its properties and pseudocompactness under maximality, and select a maximal family containing all coded binary branches. The chosen space has cardinality continuum. Eleven direct values settle all 57 main properties, and its complete signature differs from all 216 previous spaces. Three general theorem pages accompany the new space.

The [separate mathematical and exposition audit](psi-space-check.md) checks the construction, assumptions and each direct value. The permanent modules and scratch-generated content checks compile without warnings. The clean Lean build and lint passed, along with content validation, both generator checks, all 658 Python tests and the strict site build (1,525 pages). The space’s twelve proof links (type plus eleven direct values), the three theorem proof links and the source citations were checked. S02 is verified in the worktree. The database now has 217 spaces and 809 theorem records; no public deployment is claimed.

## Fifth parcel started: the Stone–Čech remainder

The [construction parcel](stone-cech-remainder-plan.md) records the standalone proofs now compiling in `Spaces/StoneCechRemainder.lean`: compact Hausdorffness, a clopen basis with inclusion modulo finite sets, failure of ccc and separability, and sequential discreteness with failure of sequential compactness. A second proof parcel now supplies the full clopen classification, non-extremal disconnectedness, non-scatteredness, exact cardinality, and an embedded copy of βℕ yielding non-complete-normality. The standalone module builds without warnings. S06 now has a worktree database entry with all 57 main properties settled and four result pages. The [separate exposition audit](stone-cech-remainder-check.md) and scratch-generated Lean content check passed. The clean build and lint, content validation, both generator checks, all 658 Python tests and strict site build passed (1,527 pages). All seventeen proof links, the local page links and source citations were checked. S06 is verified in the worktree; the database now has 218 spaces. No public deployment is claimed. The remaining T15 theorem is implemented in the next parcel below.

## Sixth parcel: infinite closed subsets of βℕ

`Theorems/StoneCechClosedCopies.lean` proves that every infinite closed subset of βℕ contains a closed copy of βℕ. Disjoint relative open sets produce disjoint supports on the naturals; an index function on those supports induces a continuous left inverse for the extension of the selected points. The module also records absence of convergent injective sequences and the closed non-extremally-disconnected remainder. Four theorem pages include the supporting Mathlib theorem about disjoint infinite open sets in infinite Hausdorff spaces.

The [separate requirement and exposition audit](stone-cech-closed-copies-check.md) maps every T15 requirement to its proof and page. The standalone module builds without warnings, and scratch-generated Lean checks passed. The clean build and lint, content validation, both generator checks, all 658 Python tests and strict site build passed (1,532 pages). All four new proof links, local page links and both source citations were checked. T15 is verified in the worktree. The database has 813 theorem records; no new space is introduced by this parcel. No public deployment is claimed.

## Seventh parcel: Misra’s E₀ and its Urysohn subspace

Five permanent modules construct the source's two-sheet E₀ and its exact closed deleted-sheet subspace. E₀ is Hausdorff and semiregular but not Urysohn; the subspace is totally separated but not semiregular. Both are scattered metacompact P-spaces of cardinality aleph one, neither ccc, pseudocompact nor countably paracompact. The subspace also fails extremal disconnectedness. Twelve direct values per space settle all 57 main properties, with one cardinality result page each. Each complete signature differs from all 218 preceding spaces under CH and under its negation.

The [construction plan](misra-plan.md) and [separate exposition audit](misra-check.md) record the arguments and their source correspondence. The real scratch-generated Lean checks compiled before promotion. Clean warning-free Lean build and lint, content validation, both generator checks, all 658 Python tests and the strict site build passed (1,539 pages). All 34 rendered proof links resolve to their declaration anchors; the 30 local content links and both spaces' source citations were checked. S25 is verified in the worktree. The database now has 220 spaces and 813 theorem records, with the same seven open grid cells and 72 pinned source differences. The connected Eω construction remains S04’s separate pending requirement. No merge or public deployment is claimed.

## Eighth parcel: the all-pairs Misra limit

The [source and attachment audit](misra-omega-plan.md) records a formally proved obstruction to the printed induction step of Misra’s Theorem 5.4. The explicitly different all-pairs alternative is now integrated in the task worktree with all 57 main properties settled, six result pages and two supporting general theorems. Twelve permanent Lean modules prove the construction and full profile, including Hausdorffness, connectedness, the P-space property, cardinality aleph one, semiregularity, metacompactness, and the separation, category, local-connectedness and countable-paracompactness obstructions.

The [separate exposition and integration audit](misra-all-pairs-check.md) records the statement checks and source distinction. Scratch-generated content assertions compiled before promotion. The final clean Lean build passed without warnings, lint passed, content and both generator checks passed, all 658 Python tests passed, and the strict site build passed (1,554 pages). All 25 rendered proof links across the new space and theorem pages resolve, and the source citation and construction distinction were checked. The database has 221 spaces and 815 theorems, with the same seven open cells and 72 pinned source differences. The new full signature matches no existing one.

A subsequent [source-correspondence audit](misra-sparse-check.md) and recursive Lean model now extend the nonconstant function to the full sparse limit and prove it is not connected, restoring the printed orientation of the enumeration edges. The proof and public discrepancy theorem are now integrated. Clean build without warnings, lint, content/generator checks, all 658 tests and the strict site build passed (1,556 pages). The new proof link and source note were inspected. Counts are 221 spaces and 816 theorems, with no new open cells or source differences. The [remaining sparse-limit plan](misra-sparse-profile-plan.md) preserves the outstanding construction and profile requirements. S04 remains in progress for the original sparse limit’s full space/family database analysis; the integrated alternative and discrepancy theorem are not silently substituted for that remaining requirement. No merge, push or public deployment was performed.

The owner corrected the execution location: all further edits, builds and integration checks are performed in this worktree. The in-progress P-space changes were moved here from the main checkout, checked byte-for-byte, and only this task’s uncommitted main-checkout edits were restored. Earlier committed checkpoints remain in history. The worktree uses its own build cache. Reference copies remain only in the main repository's ignored references directory. The complete Rudin paper has now been visually verified as printed pp. 179–186 across five scanned spreads; the old shortlist's missing-source warning is historical.


## Ninth parcel: the original sparse Misra limit

The original sparse-pattern limit is now integrated in the task worktree, separately from the connected all-pairs alternative. Its concrete nonzero-limit enumeration, source-ordered attachments and full 57-property profile have complete Lean proofs. The entry has 14 direct value records and seven result pages; neither CH-case signature matches an existing database space. Fifteen staged modules have moved to permanent locations. Clean warning-free build, full lint, content and both generator checks, all 658 tests and the strict site build pass. The site has 1,572 pages; 405 rendered local links on the new page, including 24 proof links, resolve. Source citation and discrepancy text were inspected. Counts are 222 spaces and 816 theorem records, with the same seven open cells and 72 pinned source differences. No merge, push or deployment was performed. S04 is verified in the worktree; the other outstanding shortlist items remain active.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.

## Tenth parcel in progress: Gillman–Jerison’s Λ

The [construction plan](lambda-plan.md) records the source and remaining obligations. A standalone Lean module defines the actual deletion inside βℝ and proves the dense real embedding, connectedness, separability, complete regularity and Hausdorffness, the closed discrete natural-number embedding, and failure of countable compactness. Its warning-free build, environment lint and axiom checks pass. S03 remains in progress, with pseudocompactness, the βℕ identification and the full database analysis still pending.
