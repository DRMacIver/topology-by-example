# Parcel: content of the separation study

Working note (AI agent, 2026-11-30). State: done, nothing committed.

## Done

- Promoted `t0`, `t1`, `urysohn`, `regular`, `completely-regular`, `normal`, `completely-normal`,
  `perfectly-normal` to main. `r0`, `hereditarily-lindelof` stay secondary.
- `nontrivial` side condition recorded (Lean, instance) on `omega-one` and `omega-one-power`.
- Existing spaces settled; every row equals `grid.csv` (FR: CN open; FR^ℕ and FR^ℕ ⊕ K: normal open).
  Direct assertions per space: Sierpiński (t0, ¬t1, CN), K-topology (Urysohn), Sorgenfrey line (CN,
  moved from a result; HL fact + result "countably many members have the same union"), Sorgenfrey
  plane (¬normal, moved from a result), double arrow (HL fact, moved from a result), rational
  sequence topology (¬normal, moved from a result), ω₁ (¬PN; new result: closed sets of isolated
  points are bounded), βℕ (¬CN; result: discrete subspace of size 𝔠), ω₁^ℕ (normal, ¬CN; result:
  closures in (ω₁+1)^ℕ), FR (normal, ¬PN, CN unknown; results: closed sets with bounded indices
  compact, of two disjoint closed sets one has bounded indices, successor indices discrete,
  CN ⇒ 2^𝔱 ≤ 𝔠), FR^ℕ (¬CN; normal unknown), FR^ℕ ⊕ K (normal unknown). Everything else derives.
- New spaces: `indiscrete-pair`, `cofinite-naturals`, `non-urysohn-space`, `mysior-space`, with
  values, facts and results. Bibliography entry `mysior-1981` (details from the AMS listing and
  arXiv:1701.04322's bibliography; the paper itself not read).
- Problems `franklin-rajagopalan-complete-normality`, `franklin-rajagopalan-power-normality`
  (origin here). Zenor–Nagami checked in the Handbook, ch. 18, Thm 6.1, p. 814 (page image).
  Normality of FR checked in the Handbook, ch. 3, Example 7.1, pp. 133–134.
- Study record `content/slices/separation.md` (in progress): 512 combinations, 19 realised, 493
  ruled out, nothing open.
- No source differences: 136 source-compared cells on the eight properties, all agree.
- Site: an open fact that a recorded problem asks is now listed on the space page (so the problem
  page's cell link resolves when a publishing build demotes the study's properties); the cell
  link falls back to the space page if the cell is not shown. Tests updated (27 spaces; the
  separation study in progress; the Sorgenfrey line's ccc reason is now hereditary Lindelöfness).

## Open / for the owner

- `FranklinRajagopalanPower.normalSpace_sum_onePoint_iff` is not in the problem's `lean` list: its
  module (`Spaces/FranklinRajagopalanSums`) is not imported by the generated `SliceCheck.lean`.
  The page states the fact through the sum and compact-Hausdorff theorems instead.
- In a drafts build the open cells are labelled "not yet formalised"; and a result cited by an
  open cell's text reads "Used in: the discussion of Completely normal" (capitalised property
  name). Both are template wording, not changed.
