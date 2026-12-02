# Ninth-batch verification

Independent mathematics, source and exposition reviews cover the universal
dendrite, Nyikos construction and completed selection/Luzin package. Promotion
preserved all declaration-bearing bodies. General lemmas are separated from
construction modules; the existing eventual-bound and bounding-scale interfaces
are reused. The canonical tree has 278 spaces, 1,041 theorem records, 80
properties, ten axioms and six published studies. All 4,010 reader records pass
structural, prose and relative-link checks. Of 15,846 main cells, 15,830 are
Lean-backed and sixteen have researched explanations; none is flagged.

## Finishing gate

- Clean own-library build with warnings as errors: 236.445 seconds, pass.
- Full Lean lint: 24.045 seconds, pass.
- Full Python suite: 692 passes and 35 setup errors in 269.354 seconds.
- Affected site suites after the fix: all 135 tests pass in 173.733 seconds.

All 35 errors shared one strict site-build fixture: the Lean source index did
not model partial closure of a dotted namespace. Lean accepts closing only the
last component and reopening it; the index now tracks components separately.
A regression test checks declaration names and scoped imports across both
partial and full closure. The complete site suites cover published and draft
builds, links and reader checks. The original 727 tests plus the new regression
are covered by the passing runs. Unchanged canonical Lean inputs retain their
clean build/lint result; neither that gate nor the full Python suite was repeated.
These are elapsed timings under concurrent work, not isolated benchmarks.

## Study impact and remaining scope

Exact canonical SAT projection still yields the same 1,077 candidate patterns.
The universal dendrite's 28-property pattern already has unconditional witnesses.
Nyikos's space requires diamond, and the generic Luzin space requires CH; neither
is substituted into the unconditional study. The fifth-batch Lean certificate
remains historical evidence for 418–1,077, not a refreshed input-digest claim.
No expensive certificate recompilation was justified by this batch's mathematics.

S19 and S24 are complete. T24/T26 remain incomplete beyond the integrated
selection results, and all other outstanding constructions, forcing/cardinal
obligations and the seventh-study publication remain part of the active goal.
CI is observed asynchronously after checkpoint publication.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
