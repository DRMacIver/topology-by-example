# Expanded literature: integration execution

Started 2026-12-01, on the owner's explicit goal to integrate **all** new material in the research shortlist, with full Lean proofs, database records and site pages. This supersedes the shortlist's earlier scheduling deferrals; it does not weaken proof or publishing requirements.

`scope.json` preserves all 34 space/family entries and all 27 theorem packages. A package is not complete because one easy lemma from it has been proved. Its individual requirements must be split and matched with evidence as implementation proceeds. Existing implementations can discharge an item only after inspecting the definitions, theorem statements, content records and site output. Conditional constructions must use honest set-theoretic hypotheses, not axioms asserting the desired topology theorem.

## Completion gates

For each space/family: source construction checked; faithful Lean type; mathematical results proved; all required main-property cells resolved according to the repository's open-problem policy; content and bibliography integrated; generated checks compile; independent exposition check; published site includes it. Preserve family parameter distinctions and remove aliases only when their identification has been checked.

For each theorem package: enumerate its stated results, search existing declarations, prove all missing relevant results without `sorry` or new result-shaped axioms, add theorem pages and links, check hypotheses against the source and content, and compile the generated checks. Major packages such as cofinality-spectrum theory and conditional S-space theory remain in scope; their difficulty is not a reason to relabel them as documentation-only tasks.

At integration checkpoints: clean project Lean build with no warnings, `lake lint`, content checks, both generators' checks, complete pytest, strict site build; then push and confirm Checks and Pages CI. Intermediate isolated proof parcels may be checkpointed before these global gates, but are not represented as published or complete.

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

Validation: `lake build TopologyByExample.Theorems.PSpaces` passes without warnings. Twelve theorem records and the secondary property are now integrated; a scratch-copy run of the real content generator and Lean check passed. Worktree verification passed: a clean `lake build --wfail`, `lake lint`, content validation, both generator checks, and strict site build (1,490 pages). The full Python run passed 657 tests with the optional clone check skipped; after copying the available source clone into ignored worktree scratch storage, all 8 source-layer tests passed, including that check. All twelve new theorem pages were checked for their proof and source links. Remaining in this parcel: sums/products, local compactness and Lindelöf results, and the remaining permanence results. The subsequent proof pass also established sequential discreteness, finiteness under countable or sequential compactness, regular-space zero-dimensionality, quotient permanence and total separation under functional Hausdorffness. A separate prose check matched all twelve statements and proofs to the declarations, including empty spaces and separation hypotheses. T02 is verified in the worktree; T01 remains incomplete. Public deployment is not claimed.

The owner corrected the execution location: all further edits, builds and integration checks are performed in this worktree. The in-progress P-space changes were moved here from the main checkout, checked byte-for-byte, and only this task’s uncommitted main-checkout edits were restored. Earlier committed checkpoints remain in history. The worktree uses its own build cache. Reference copies remain only in the main repository's ignored references directory. The complete Rudin paper has now been visually verified as printed pp. 179–186 across five scanned spreads; the old shortlist's missing-source warning is historical.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
