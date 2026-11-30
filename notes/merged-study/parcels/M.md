# Parcels M and N (Lean): the merged study's base library, unconditional and conditional theorems

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the merged study is published (`content/slices/countability-and-compactness.md`); every parcel is integrated. Where it differs from the repository, the repository is right.

Working note, not reader-facing. Written by an AI agent (Claude) on 2026-11-29.

## Status

- [x] Step 0: `Wip/FranklinRajagopalan.lean` moved (`git mv`) to `Spaces/FranklinRajagopalan.lean`
  (module `TopologyByExample.Spaces.FranklinRajagopalan`; the namespace was already
  `TopologyByExample.FranklinRajagopalan`, nothing referred to the `Wip` path). Added to the root
  import file; `Wip/` removed; generated files regenerated (only their import lists changed).
- [x] Parcel M: `Slices/S3/Complete.lean` (plan 3.4 items 5, 6, 8, 9, unconditional).
- [x] Parcel N: `Slices/S3/Conditional.lean` (plan 3.4 item 10).
- [x] Root import file, `lean/README.md` (module list and the main-results section).
- Not touched: `content/`, `src/`, `tests/`, `tools/` (L's study record still to be written).

Every main theorem below depends only on `propext`, `Classical.choice`, `Quot.sound`.

## Proved (namespace `TopologyByExample.Slices.S3` unless stated)

### Unconditional (`Slices/S3/Complete.lean`)

| name | plain statement |
|---|---|
| `baseSpaces : BaseSpaces` | the eighteen base spaces, each realising its base row |
| `library` | `baseSpaces.library` (abbrev), the `SliceData.Library` |
| `solve_correct_library (r : Row 11)` | on every row `solveExcept openRows` cites a violated clause (and no space in any universe realises the row), or returns a sum of base spaces realising it, or answers `open`, exactly on the two open rows |
| `exists_topCat_realises_iff_consistent {r} (hr : r ∉ openRows)` | in every universe, a non-open row is realised iff it satisfies the 17 clauses |
| `ncard_setOf_realisable_mem_library` | the number of realised rows (any universe) is in `[86, 88]` |
| `realises_pi_nat_rowA (h : Realises X rowB) : Realises (ℕ → X) rowA` | item 8: countable power of a `rowB` space has `rowA` |
| `exists_realises_rowA_of_rowB` | `(∃ X : TopCat.{u}, Realises X rowB) → ∃ Y : TopCat.{u}, Realises Y rowA` |
| `realises_rowA`, `realises_rowB` | FC, separable, T2, seq. compact and ¬WLC ⇒ `rowA`; FC, separable, T2, seq. compact, WLC and ¬compact ⇒ `rowB` |
| `realises_<field>` (18 row lemmas, section `Rows`) | for an arbitrary space, which few values determine each base row (by `realises_of_determines`, `decide +kernel`) |
| `not_firstCountableTopology_sum_onePoint_rationalSequence Y` | `Y ⊕ OnePoint RationalSequence` is not first countable |
| `realises_sum_franklinRajagopalan_onePoint_rationalSequence`, `realises_sum_pi_nat_franklinRajagopalan_onePoint_rationalSequence` | base rows 16 and 17 |

Cells used per base row (index order FC SC sep Lin met T2 cpt σc cc sc WLC):
0 `Unit`: cpt, met. 1 `Prop`: cpt, SC, ¬T2. 2 discrete ℝ: met, ¬Lin, WLC. 3 K-topology: SC, T2, σc,
¬met. 4 lex square: FC, cpt, T2, ¬sep. 5 ℚ: met, σc, ¬WLC. 6 ω₁^ℕ: FC, ¬sep, T2, sc, ¬WLC.
7 ℕ: SC, met, WLC, ¬cpt. 8 βℕ: cpt, T2, sep, ¬sc. 9 ω₁: FC, ¬sep, ¬Lin, T2, sc, WLC. 10 ℕ^ℕ: met,
SC, ¬σc. 11 double arrow: FC, sep, cpt, T2, ¬SC. 12 rational sequence: FC, sep, T2, WLC, ¬Lin, ¬cc.
13 its compactification: ¬FC, sep, cpt, T2, sc. 14 `OpenExtension OmegaOne`: FC, sep, ¬T2, ¬Lin,
sc, WLC. 15 `OpenExtension (ℕ → OmegaOne)`: FC, sep, ¬T2, sc, ¬WLC. 16 FR ⊕ RS-compactification:
¬FC, sep, T2, sc, WLC, ¬cpt. 17 FR^ℕ ⊕ RS-compactification: ¬FC, sep, T2, sc, ¬WLC.

Worked examples at the end of the file: a refutation by "Lindelöf ∧ countably compact ⇒
compact", and the witness `((base 11).sum (base 13)).sum (base 16)` for `00100100111`.

### Conditional (`Slices/S3/Conditional.lean`)

Hypotheses explicit: `h : 𝔱 = Cardinal.aleph 1` (i.e. `TopologyByExample.towerNumber = Cardinal.aleph 1`)
or, for CH, `h : Cardinal.continuum.{0} = Cardinal.aleph 1` (the `lean` statement of `content/axioms/ch.md`).

| name | plain statement |
|---|---|
| `realises_franklinRajagopalan_rowB_of_towerNumber h` | under 𝔱 = ℵ₁, FR realises `rowB` |
| `realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber h` | under 𝔱 = ℵ₁, FR^ℕ realises `rowA` |
| `exists_realises_open_of_towerNumber h` | `∀ r ∈ openRows, ∃ X : TopCat.{0}, Realises X r` |
| `exists_topCat_realises_iff_consistent_of_towerNumber h (r)` | complete on every row, every universe |
| `ncard_setOf_realisable_of_towerNumber h` | exactly 88 rows realised (any universe) |
| `exists_realises_open_of_ch h`, `exists_topCat_realises_iff_consistent_of_ch h (r)`, `ncard_setOf_realisable_of_ch h` | the same under CH (via `towerNumber_eq_aleph_one_of_continuum_eq`) |

## New space-level lemmas (for the content records)

| declaration | file | statement |
|---|---|---|
| `TopologyByExample.OmegaOne.not_separableSpace` | `Spaces/OmegaOne.lean` (now imports `Theorems.Compactness`) | ω₁ is not separable |
| `TopologyByExample.OmegaOnePower.not_separableSpace` | `Spaces/OmegaOnePower.lean` | ω₁^ℕ is not separable |
| `TopologyByExample.RationalSequence.not_countablyCompactSpace` | `Spaces/RationalSequence.lean` (now imports `Theorems.Compactness`) | not countably compact (countable extent fails) |
| `TopologyByExample.BaireSpace.not_sigmaCompactSpace`, `.not_weaklyLocallyCompactSpace` | new `Spaces/BaireSpace.lean` | `ℕ → ℕ` is not σ-compact / not WLC (SC and metrizable by instance) |
| `TopologyByExample.FranklinRajagopalanPower.not_compactSpace`, `.not_weaklyLocallyCompactSpace`, `.firstCountableTopology_of_towerNumber_eq`, `.not_firstCountableTopology_of_towerNumber_ne` | new `Spaces/FranklinRajagopalanPower.lean` | FR^ℕ: not compact, not WLC, FC iff 𝔱 = ℵ₁ (T2, separable, seq. and countably compact by instance) |

For the content: ω₁ and ω₁^ℕ non-separability is derivable in the content from "separable
ω-bounded ⇒ compact"; the Lean lemmas exist if a direct value is wanted. Values for
`franklin-rajagopalan-power`: FC independent with cases `[tower-number-aleph-one] → true`
(`FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq`) and
`[~tower-number-aleph-one] → false` (`FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne`);
WLC false `FranklinRajagopalanPower.not_weaklyLocallyCompactSpace` (or by the countable-power
transfer from FR noncompact). FR values: see `J.md` (unchanged names; module path now `Spaces/`).

## For parcel L (study record `content/slices/countability-and-compactness.md`)

`lean_name: S3`, and the `lean` field:

```yaml
lean:
  module: TopologyByExample.Slices.S3.Complete
  correctness: TopologyByExample.Slices.S3.solve_correct_library
  completeness: TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent
```

(check the module key against S2's record, which names `TopologyByExample.Slices.S2.Complete`).
I checked by hand that both fit the generator's open-row shapes in `content_lean.py`
(`⟨_, fun r ↦ corr (r := r)⟩` and `fun r hr ↦ comp (r := r) hr`).

For the planned optional `conditional` list (parcel N's schema part, not yet in the generator):

```yaml
conditional:
  - axioms: [tower-number-aleph-one]
    declaration: TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_towerNumber
  - axioms: [ch]
    declaration: TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_ch
```

Shape: `(h : <axiom statement>) (r : Row 11) : (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r`.
The witnesses of the open rows (`conditional_spaces`): `rowA` ↦ `franklin-rajagopalan-power`
(`realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber`), `rowB` ↦ `franklin-rajagopalan-space`
(`realises_franklinRajagopalan_rowB_of_towerNumber`). The problem page's B ⇒ A result is
`exists_realises_rowA_of_rowB` (any universe, no hypotheses).

The base library's types, by content id: one-point-space `Unit`; sierpinski-space `Prop`;
discrete-reals `WithDiscreteTopology ℝ`; k-topology `KTopology`; lexicographic-square
`LexicographicSquare`; rationals `ℚ`; omega-one-power `ℕ → OmegaOne`; discrete-naturals `ℕ`;
stone-cech-naturals `Ultrafilter ℕ`; omega-one `OmegaOne`; baire-space `ℕ → ℕ`; double-arrow
`DoubleArrow`; rational-sequence-topology `RationalSequence`; rational-sequence-compactification
`OnePoint RationalSequence`; omega-one-open-extension `OpenExtension OmegaOne`;
omega-one-power-open-extension `OpenExtension (ℕ → OmegaOne)`; the two FR sums
`FranklinRajagopalan ⊕ OnePoint RationalSequence` and
`(ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence`.

## Timings and checks

- Clean build (`rm -rf lean/.lake/build && lake build`): 1 min 13 s wall, no warnings, no errors.
  `Slices/S3.lean` 14 s; `Slices/S3/Complete.lean` 46 s (twenty `Determines` checks by
  `decide +kernel` at about 2 s each, plus the worked examples); `Slices/S3/Conditional.lean`
  under 1 s; `Spaces/FranklinRajagopalan.lean` 2.6 s.
- `lake lint`: passes (7.6 s).
- `uv run tools/gen_content_check.py --check`: both generated files up to date; their only change
  from HEAD is three new `Spaces/` imports.
