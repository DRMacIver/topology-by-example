# Remaining Counterexamples in Topology integration

> Historical handoff, superseded for execution by [the unified completion
> plan](unified-completion.md), 1 December 2026. Requirements and checkpoint
> evidence below are retained. Old pause, worktree and publication instructions
> describe the former session; current ownership and priorities are unified.

Handoff date: 1 December 2026. Goal paused at the owner's request.
This document preserves the outstanding scope; it does not declare completion.

## Objective and current checkpoint

Import and integrate all remaining missing spaces from the second edition of
*Counterexamples in Topology*, using their actual constructions and Lean-verified
properties. Account explicitly for collections and generic constructions as well
as individually named spaces. The wider queue of pi-Base-only spaces is outside
this goal.

The published checkpoint is `88beb94b`, the Novak integration. Its clean
own-library build passed with warnings treated as errors (19,369 jobs), followed
by environment lint, both generator checks, content validation, 664 Python tests
(one optional local clone check skipped), and a strict 1,646-page site build.
GitHub Checks run 46733577311 and Pages run 46733577203 both passed.

The canonical inventory at that checkpoint has 247 spaces, 57 main properties
representing all 61 book chart columns, 14,064 verified cells and 15 documented
unresolved cells. Counts should be regenerated when work resumes.

Two subsequent local commits preserve the next work: `63055a15` adds pseudo-arc
chain infrastructure and source audits; `ab3693de` records publication and a
connectedness proof plan. The current wrap-up merges those commits and this
handoff into main. Neither missing space has been promoted by that groundwork.

## 1. Pseudo-arc — Example 130

Update: this construction and its full profile are now integrated in unified
batch 3; see the [integration map](../notes/unified-execution/batch-3/a2-integration.md).
The following requirements and evidence describe the historical handoff.

Files to resume:

- [Research and proof obligations, now with completion evidence](../notes/grid-completion/pseudo-arc-construction.md).
- [Original chain foundation, now promoted](../lean/TopologyByExample/Theorems/PlaneChains.lean).

Already proved: finite open-chain definitions; linkwise closure refinement
implies closure refinement of the union; the intersection of the unions equals
the intersection of their closures; the limit is closed and, in a proper metric
space with bounded first mesh, compact. Points retained at all stages belong to
the limit. The module passed its endpoint build and environment lint.

Remaining work, in order:

1. Prove connectedness of a closure-refining chain limit with mesh tending to
   zero. Links need not be connected. The proposed argument uses eventual
   containment of nested compact sets in a neighbourhood of their intersection,
   followed by propagation along adjacent links. It is not yet formalised.
2. Define crookedness and construct arbitrarily fine crooked refinements with
   prescribed distinct endpoints. Prove existence; do not assume a structure
   whose fields already assert the desired continuum properties.
3. Choose an actual sequence, define the plane-subspace intersection, and prove
   nondegeneracy, chainability and hereditary indecomposability.
4. Establish every book-property value using the existing implication theory
   where possible. Check the source construction and cross-identifications;
   matching a property profile does not identify a space.
5. Write the space and supporting result pages, independently check their
   mathematical exposition, run the real generated check on a scratch content
   tree, and integrate the completed parcel.

The second-edition pp. 147–148 were checked in text and images. Bing's 1951
paper was checked for the chain construction and uniqueness statement, but
the earlier Bing/Moise existence arguments it cites still need inspection.
No claim of a formal pseudo-arc construction or uniqueness proof is justified.
The interrupted continuation made only read-only searches; it added no partial
connectedness proof. Useful pinned-Mathlib leads are
`exists_subset_nhds_of_isCompact'` in `Topology/Compactness/Compact.lean` and
`Disjoint.exists_thickenings` in `Topology/MetricSpace/Thickening.lean`.

## 2. Miller's biconnected set — Example 131

Update: the owner supplied the primary paper and it has been read in full. The
[exact prerequisites](../notes/unified-execution/batch-3/miller-prerequisites.md)
now guide A3. The access failure below belongs to the historical handoff.

Start with the [source audit](../staging/theory/miller-biconnected/research.md).
No carrier or property proofs exist yet.

1. Obtain and inspect Miller's original selection argument. The publisher's
   download returned HTTP 403; only its bibliography was checked. Another
   source explicitly attributes the example to CH, supporting the roadmap's
   expected hypothesis, but the precise use of CH remains to be verified.
2. Construct the requisite indecomposable plane continuum with its Cantor-strip
   portion and establish the required facts about composants and separators.
3. Prove the simultaneous recursion selecting points and simple closed curves.
   Resolve the density convention in the book's enumerated subsets of the
   countable dense set. Stating the simultaneous conditions is not an existence
   proof. The pi-Base record is explicitly marked as an ambiguous construction.
4. Define the resulting subspace, prove its biconnectedness and absence of a
   dispersion point, and settle its complete book-property row under precisely
   the hypotheses used by the construction.
5. Perform source comparison, independent exposition review, generated-check
   verification and canonical integration as for the pseudo-arc.

Do not silently replace Miller's construction with a different biconnected set
or present it unconditionally merely because the displayed book definition
does not repeat CH.

## 3. Finish construction and collection coverage

The [construction audit](../notes/grid-completion/book-construction-coverage.md)
is the item-by-item authority. Generic constructions do not have a single
unconditional chart row; the automated missing-space list overcounts them.

| Example | Outstanding work |
| --- | --- |
| 32: special real-line subsets | Finish the exact source identifications and ambient/metric illustrations listed below. All fourteen closure–complement subsets are already accounted for. |
| 39: order topology | Explicitly identify the general source construction and account for its representative coverage. |
| 110: Stone–Čech compactification | Account for the general construction and its relationship to Lean's construction, beyond the existing compactification of the naturals. |
| 134: bounded metrics | Finish the illustrations about total boundedness and the closure of an open ball versus the corresponding closed ball. The two bounded metric transformations, weighted product metric and special incomplete real metric are already covered. |

For Example 32, retain the full [itemised audit](../notes/grid-completion/book-32-coverage.md):

- Item 1: the distinctions between accumulation notions and the particular
  reciprocal sequence's Cauchy/nonconvergence claims.
- Item 2: the continuous bijection, irrational-cut separations and even-reciprocal
  closure witness as exact source statements.
- Item 3: range accumulation versus the alternating enumeration's behaviour.
- Item 4: source-specific interval identifications, infinite intersection and
  interior comparison.
- Item 5: exact interior/closure/exterior operations, regular openness and
  closure/intersection comparison.
- Item 6: exact interval identifications and set equalities, regular closedness
  and the interior-of-union illustration.
- Item 7: the displayed embeddings and a dedicated nonhomeomorphism result.
- Item 8: failure to extend the displayed subspace homeomorphism to the line.
- Item 9: already accounted for; preserve the fourteen exact identifications.
- Item 10: exact reciprocal isometry, topology equality and the two metric
  completeness claims. Complete metrizability alone does not prove completeness
  of either specified metric.

The audits already account for Examples 5, 12, 16, 33, 34, 137 and 138. Recheck
that evidence in the final inventory rather than treating their lack of a
single chart row as a missing space.

## 4. Preserve the unresolved grid questions accurately

The represented book spaces have nine unresolved unconditional canonical cells:

| Space | Cells | Existing conditional proof |
| --- | --- | --- |
| Countable real box product (#109) | Normal, paracompact, fully normal, fully T4, metacompact, countably paracompact, countably metacompact | All seven hold under CH. |
| Novak (#112) | Normal | False under CH. |
| Duncan (#136) | Zero-dimensional | None recorded. |

These cells have explicit question records. Some are literature problems;
others record that a bounded search found no unconditional answer. They must
not be relabelled independent or universally recognised open problems without
evidence. They are not unformalised known chart values. The other six unresolved
cells concern non-book Ellentuck and Franklin–Rajagopalan examples and do not
expand this import goal into the whole pi-Base queue.

## 5. Completion and publication gates

For each new space, require the actual carrier and existence proof, source
identification, all 57 main properties resolved or honestly documented after a
serious proof attempt/search, and separate mathematical review of the prose.
Never alter imported assertions to agree with our results; record discrepancies
with provenance. Regenerate generated files with their scripts.

Before claiming the full goal complete:

1. Regenerate `remaining --all --format json`, `content grid --format json` and
   `content check`; reconcile the actual source inventory, including collections,
   against the coverage audits. Do not use a bare missing-row count as proof.
2. Finish every outstanding construction/illustration item above and update
   the audits and roadmap with concrete proof/page links.
3. Run both generator checks, the full Python suite and strict site build.
4. Remove only `lean/.lake/build`, then run the clean own-library build with
   `--wfail` and run `lake lint` serially. Never rebuild Mathlib from source,
   change its pin or run `lake update` for this work.
5. Commit coherent units with explicit paths; merge into main without losing
   other work, through a pull request (`main` is protected; AGENTS.md, Git).
   Land the fully integrated checkpoint and confirm both Checks and Pages. Keep Wip construction work clearly distinct from published results.

This handoff does not authorise resuming the paused goal automatically. Resume
when the owner requests it. The current instruction is to wrap up and merge.

This plan was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
