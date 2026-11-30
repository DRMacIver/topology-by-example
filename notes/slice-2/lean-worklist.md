# Lean work list for the second study (compactness)

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the merged study these scripts explored is published (`content/slices/countability-and-compactness.md`). Where it differs from the repository, the repository is right.

Working note for the formalisation agents, prepared 2026-11-29, updated the same day when the
parcels below were completed and wired in. Not reader-facing.

The study is `content/slices/compactness.md` (Lean name `S2`). It is published: `in_progress` was
removed once its prose had been rewritten and checked (commit cc1b28d).

## Status: done

Every theorem, value and fact of the study is `lean`, the grid (13 spaces x 11 main properties)
is entirely `lean`, and the algorithm is settled unconditionally in
`lean/TopologyByExample/Slices/S2/Complete.lean`: `S2.solve_correct_library`,
`S2.exists_topCat_realises_iff_consistent` (both named in the collection's `lean` field and
checked by the generated `SliceCheck.lean`) and `S2.ncard_setOf_realisable` (22 of 128), all on
the three standard axioms. `site build --drafts` shows no expected or open combination for the
study. Its prose (properties, problem page, introduction, spaces, implication, construction and
general theorem pages) has been through the rewrite-and-check pipeline (Sonnet rewrite, Opus
check).

What was done, by parcel (declarations as named in `content/`):

- **A.** `SorgenfreyLine.not_sigmaCompactSpace` (via `countable_of_isCompact`: below each
  point of a compact `K` a rational lies above `K ∩ (-∞, x)`, which is compact and so has a
  greatest element); `KTopology.instSigmaCompactSpace` (the identity `ℝ → ℝₖ` is continuous
  away from 0, so the sets `1/(m+1) ≤ |x| ≤ n` are compact).
- **B.** `ArensFort.not_weaklyLocallyCompactSpace`.
- **C.** `TopologyByExample.OmegaOne` (`(ω₁ : Ordinal.{0}).ToType`, module `Spaces.OmegaOne`) and
  `ℕ → OmegaOne` (module `Spaces.OmegaOnePower`) as the spaces' Lean types; values
  `OmegaOne.exists_linearOrder_orderTopology`, `instFirstCountableTopology`, `not_compactSpace`,
  `omegaBounded`, `instWeaklyLocallyCompactSpace`; theorems
  `countablyCompactSpace_of_omegaBounded`, `omegaBounded_pi_nat`,
  `weaklyLocallyCompactSpace_pi_nat_iff`.
- **D.** `seqCompactSpace_pi`, for any countable index type (`Theorems/SeqCompactProduct.lean`;
  `seqCompactSpace_pi_nat` and `seqCompactSpace_nat_fun` remain as special cases).
- **E.** `Slices/S2/Complete.lean`, the collection's `lean` field.

General results now have Lean-verified pages (`kind: general`), cited by the space and theorem
proofs: `countable-initial-segments-first-countable` (`firstCountableTopology_of_countable_Iio`,
moved from `Spaces/OmegaOne.lean` to `Theorems/OrderTopology.lean`),
`bounded-countable-sets-omega-bounded` (`omegaBounded_of_countable_bddAbove`),
`conditionally-complete-order-compact-intervals` (Mathlib's
`ConditionallyCompleteLinearOrder.toCompactIccSpace`), `product-omega-bounded`
(`omegaBounded_pi`), `weakly-locally-compact-product-cofinitely-compact`
(`finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi`).

## What remains

- The hard formalisation for the later merge of the two studies
  (`notes/slice-2-compactness-research.md`, sections 3 and 6):
  - **CH-conditional Franklin–Rajagopalan space** for the two Nyikos combinations: an
    ω₁-tower built by recursion over an enumeration of `[ω]^ω` under CH, the topology on
    `ℕ ∪ ω₁`, local compactness and sequential compactness. Hard. CH alone suffices for every
    conditional witness currently planned; its statement is the content's `ch` axiom,
    `Cardinal.continuum.{0} = Cardinal.aleph 1`, and a CH-conditional result takes it as an
    explicit hypothesis.
  - **𝔱 = ω₁ or 𝔟 = 𝔠 as axioms**: not needed now (CH suffices). Formalising either statement
    would first need the cardinal characteristics in Lean: `𝔟` (least size of a family in
    `ℕ → ℕ` unbounded modulo finite, `Filter.cofinite`-eventually `≤`) and `𝔱` (least length of a
    tower in `Set ℕ` modulo finite). Mathlib has neither at our pin as far as we know (not
    searched exhaustively); both are short definitions as `sInf` of a set of cardinals. Only add
    them as axiom records if a result on the site needs them (`content/README.md`, "Axioms").
  - **ZFC Franklin–Rajagopalan space from a maximal tower** and the **Cantor-tree
    compactification**, for the ZFC library of the merge. Hard / medium.

## Prose checks to keep

`content/theorems/*.md` of kind `general` state exactly what their Lean declarations say (the
content checker's responsibility; see `content/README.md`). When a general page's declaration
changes, re-read the page's Statement against it.
