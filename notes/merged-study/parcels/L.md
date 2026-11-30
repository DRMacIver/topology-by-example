# Parcel L (and E–K content): the ten new spaces and the study record

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the merged study is published (`content/slices/countability-and-compactness.md`); every parcel is integrated. Where it differs from the repository, the repository is right.

Working note, not reader-facing. Written by an AI agent (Claude), 2026-11-29, from HEAD b66d278.
Nothing committed.

## Done

- `baire-space`: construction `countable-power(discrete-naturals)`, no direct values, no results
  (the Lean has none beyond two derivable cells). Cross-id π-Base S000028 only (π-Base's record is
  the irrationals with alias "Baire space ω^ω"); book #31 (the irrationals) left off, since the
  homeomorphism with ℕ^ℕ is not proved on the site. Row `11111100000`.
- `double-arrow`: fact complete-linearly-orderable, values FC, separable, ¬SC; results projection
  (new Lean `DoubleArrow.continuous_surjective_proj_and_fibres`, a conjunction of existing lemmas),
  hereditarily Lindelöf, totally separated, zero-dimensional. Cross-ids #95, S000093; nothing
  flagged. The 1929 memoir is not in the bibliography; the attribution is cited through Handbook
  ch. 1 (Hodel) Ex. 14.4, p. 51, and the Lean docstring now gives the citation as printed in
  Willard's bibliography. LICENSING.md entry for the adapted Mathlib counterexample added.
- `rational-sequence-topology`: values FC, separable, T2, WLC (instance), fact ¬countable extent;
  results finer than Euclidean, locally compact, basic nbhds clopen, totally separated, irrationals
  closed discrete of size 𝔠 (new Lean conjunction `isClosed_isDiscrete_cardinal_irrationals`), not
  normal, compact sets contain finitely many irrationals, compact sets in finitely many basic
  nbhds. New general theorem page `jones-lemma` (Mathlib `IsClosed.not_normal_of_continuum_le_mk`).
  Cross-ids #65, S000057; nothing flagged.
- `rational-sequence-compactification`: values sequentially compact, ¬FC.
- `omega-one-open-extension`, `omega-one-power-open-extension`: no direct values; `nonempty`
  conditions added to `omega-one` and `omega-one-power`.
- `franklin-rajagopalan-space`: values T2, separable, WLC, ¬compact, sequentially compact, FC
  independent (two Lean cases); results ℕ open dense discrete (new Lean conjunction
  `isOpen_dense_isDiscrete_range_nat`), basic sets compact and clopen (new Lean conjunction
  `isCompact_and_isClopen_basic`), locally compact, totally separated, indices a closed copy of τ,
  countable index sets have compact closure. New general theorem `tower-length-initial-ordinal`
  (`ord_towerNumber`), needed for "τ = ω₁ iff 𝔱 = ℵ₁".
- `franklin-rajagopalan-power`: FC independent (two Lean cases), rest by transfers.
- the two FR sums: no direct values (`lean.module` = `Slices.S3.Complete`, where their lemmas are).
- Study record `content/slices/countability-and-compactness.md`; Nyikos record updated (studies,
  axioms, notes, strict towers, what is known). New general theorem
  `countable-power-nyikos-example` with new Lean `Theorems/NyikosPower.lean` (`nyikos_pi_nat`).
- π-Base citations: `t2-weakly-locally-compact-implies-regular` ← T000196, T000610, T000115, T000146;
  `metrizable-sequentially-compact-implies-compact` ← T000003, T000407, T000520, T000738. No pins.
- Tooling: generated `SliceCheck.lean` sets `linter.longDeclaration false` (the 2048-row table);
  `conditional_results` prefers a single space with exactly the row (README and tests updated);
  `test_every_lean_field_resolves` checks independent values per case.

## Open questions

- No schema place for the conditional Lean theorems (`S3.exists_topCat_realises_iff_consistent_of_towerNumber`,
  `..._of_ch`, `ncard_setOf_realisable_of_*`): the plan's `conditional: [{axioms, declaration}]`
  slice field is not implemented. Problems have no Lean field either.
- The negated axiom literal renders as "¬𝔱 = ℵ₁" on the site; an optional negation wording on axiom
  records would read better ("𝔱 > ℵ₁").
