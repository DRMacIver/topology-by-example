# Review of the textbook index

This review checks source transcription, terminology and retrieval. It does not
prove the indexed mathematics. The source books themselves can contain errors,
and a correct transcription can therefore still be an unsafe proof premise.

Readers use gpt-6.2-sol with low reasoning, as requested by the owner. A separate
reader reviewed 54 Encyclopedia entries: all 23 original OCR uncertainties,
three mechanically flagged disagreements, and a deterministic sample of
existence, implication, equivalence and construction records from each parcel.
Overlapping selections were counted once. The exact inspected IDs, conclusions
and changes are in [the review log](review-log.json). No other Encyclopedia
entries inherit approval from that sample.

That pass checked 24 records without changes, corrected or clarified 24, and
left six needing further review. Corrections include two cardinality exponents,
an absolute-extensor dimension threshold, a locator, and several interpretations
of notation confirmed against page images. Several corrections merely replace
an OCR caution with image-checked evidence; they are not all mathematical errors.

The coordinator also checked two suspect Willard exercises and retained their
literal claims with explicit disagreement notes instead of supplying missing
Hausdorff hypotheses. The lookup labels every `needs-review` or `needs-check`
entry as an `uncertain-reference`, even when its mapped literals otherwise match
a witness or obstruction query.

A second independent pass checked 49 entries across the other books: a
deterministic existence/implication sample per completed parcel, one uncertainty
when available, suspected missing hypotheses, and a mechanically flagged
realcompactness implication. It confirmed 21, corrected or clarified 19, and
left nine needing further review. This found a missing source separation
premise in the Dieudonné-completeness mapping and several overbroad printed
exercises; the latter remain faithful source claims with warnings.

A third independent pass checked 16 sampled entries in the final four Handbook
parcels and separately checked both directions and the consistency strength of
the sole independence entry. It confirmed two and corrected or clarified 15,
mostly by inspecting previously uncertain formulas. The coordinator separately
checked the scattered Tychonoff non-zero-dimensional lead and its article-wide
Hausdorff convention. At that checkpoint, **123 distinct entries** had received separate
source/mapping review: 48 confirmed, 58 corrected or clarified, and 17 requiring
further review. **2,705 entries remained unreviewed**; 134 entries carried an
evidence uncertainty. These categories can overlap.

Mechanical triage compares mapped witness profiles with the pinned π-Base
implications and compares unconditional, fully mapped implications with its
recorded examples. A conflict calls for source inspection; it never edits a
textbook claim automatically. Agreement is not independent mathematical proof,
and conditions outside the binary vocabulary limit what this check can test.

Independent code review found that a wholly unmapped antecedent could be treated
as empty and hence unconditional. The lookup now guards that case and marks
partly unmapped antecedents as qualified leads. Regression tests cover both
directions of equivalences. Text output now distinguishes the book's proofs,
exercises and cited assertions and identifies the π-Base deductions used for
queried witness literals.

Validation covers record schemas, property IDs, sign consistency, unique IDs,
source/unit coverage, locators and source-path hygiene. Tests exercise matching
direction, missing hypotheses, conditional qualifications, source disagreement
handling and labelled π-Base retrieval deductions without mutating the stored
claim. The index is isolated from canonical deduction and publication; unchanged
Lean inputs need no build for this work.

The complete-index lookup for scattered, completely regular, non-zero-dimensional
spaces took 2.17 seconds locally, including loading and π-Base retrieval closure.
The 28 focused lookup/coverage tests passed in 0.17 seconds. Cached book text was
shared among readers; the new Engelking OCR was prepared once and reused.
One consolidated full Python gate then passed **1,171 tests in 276.54 seconds**,
including content validation, generated-file freshness and strict/draft site
checks. The index schema and complete 237-unit coverage check passed separately.
There were no Lean edits; the clean build and lint evidence recorded in
[study batch 3](../study-automation/batch-3.md) remains applicable. No CI wait
blocked this work.

## Follow-up study-directed theorem hunt

The follow-up screened all **316 records** previously omitted for untranslated
hypotheses, together with 149 related partial, flagged or conditional records.
Every one of the 465 records has an explicit disposition in the
[Encyclopedia](theorem-hunt/encyclopedia-review.json),
[Engelking and Willard](theorem-hunt/engelking-willard-review.json), or
[Handbook](theorem-hunt/handbook-review.json) ledger. Of these, 247 were checked
against the original passage; the other 218 received record-level screening.
These counts overlap the earlier source-review sample and must not be added to
its counts as distinct entries.

The readers proposed 315 signed directions with explicit hypotheses, 249
unconditional and 66 conditional. Exact SAT with the pinned theory still gives
**no additional forbidden study rows**. The final source-profile and π-Base-example
checks found no new conflicts. These are checks of the recorded formulas, not
independent proofs of the underlying claims. A missing Tychonoff premise in a
provisional rule was caught by a Bing-space counterexample and corrected before
the final run. Three corrections were applied to the original index: the compact
scope of the MA/no-S-space statement, the closures in the countable
paracompactness criterion, and the Tychonoff premise in the pseudocompactness
implication. Willard's unqualified cardinality exercise remains flagged rather
than silently repaired.

The useful findings are construction applications. The
[ranked handoff](theorem-hunt/summary.json) gives precise hypotheses, existing
Lean interfaces, proof arguments and outstanding formal work. Its bounded
[operator propagation](theorem-hunt/lead-propagation.json) identifies **16 distinct
remaining patterns: nine in ZFC and seven conditional**, assuming the proposed
new inputs are proved. No new pattern has been accepted into the study.

| Priority | Work package | Distinct prospective patterns |
| --- | --- | ---: |
| 1 | Expose the existing Katětov theorem as a product rule for a nondiscrete first-countable T₁ factor | 3 ZFC |
| 2 | Long product built from the existing lexicographic Hilbert cube | 4 ZFC |
| 3 | Uniform cone over the existing Dowker space, with lexicographic rather than real height | 2 ZFC |
| 4 | Cantor cone with a compact interval of the staged nowhere-separable Suslin line as height | 1 under diamond |
| 5 | Good's Dowker manifold and existing operators | 6 under V=L |

For the first package, the square of the existing lexicographic Hilbert cube
already has 27 of its 28 properties determined. The unexposed Katětov result
supplies failure of complete normality. The same rule handles its product with
the pseudo-arc; a disjoint sum gives the third pattern. This package needs a
short first-countability specialization and declarative transfer clauses,
without a new base-space construction.

The long product uses compact initial intervals, constant paths in the existing
lexicographic cube and the existing nonnormal ordinal product. The cone package
reuses the recorded bridge/cone programme with a connected height having only
constant paths. The direct Suslin profile was already staged and is excluded
from the sixteen-pattern estimate. The new conditional cone depends on a compact closed interval of that
staged line, which is itself noncompact; it should not commission another Suslin
construction. The Dowker cone also reuses the existing general convergent-sequence
product theorem. Independent handoff review checked the exact patterns, recipes
and axiom contexts, including their disjointness from the earlier prospective
conditional batch.

The [primary-paper audit of Good's manifold](theorem-hunt/dowker-manifold-audit.json)
records the direct profile and a supplementary failure-of-hereditary-normality
argument. Its sufficient context is V=L, via diamond-star and clubsuit-star.
Ordinary diamond is not credited for this particular construction. This is a
larger topological formalisation task, not an unproved topological axiom imported
under the policy for external set theory results.

The sixteen patterns are disjoint from the previous fifteen prospective
conditional patterns. The estimate covers one operator layer against the
canonical unconditional spaces and is a lower bound on that proposed package's
potential, not an exhaustive construction search. A separate scan of 25,023
existing/product recipes took 109.94 seconds; the bounded follow-up propagation
took 9.40 seconds. No Lean build, full pytest run or CI wait was needed. The
complete index check passed, as did 28 focused tests in 0.16 seconds.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
