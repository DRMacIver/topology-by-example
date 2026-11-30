# Parcel D: towers and the tower number 𝔱 (Lean)

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the merged study is published (`content/slices/countability-and-compactness.md`); every parcel is integrated. Where it differs from the repository, the repository is right.

Status: **all seven stages done**, no `sorry`, no warnings under `lake build`, `runLinter` passes on both
modules, main theorems depend only on `propext`, `Classical.choice`, `Quot.sound`.

Files: `lean/TopologyByExample/Theorems/Towers.lean`, `lean/TopologyByExample/Axioms/TowerNumber.lean`
(which imports the first). Not yet imported from the root `lean/TopologyByExample.lean` (a later step adds them).
Build: `cd lean && lake build TopologyByExample.Axioms.TowerNumber`.

Not done here (later step, per the brief): the root import, `content/axioms/tower-number-aleph-one.md`, the
`content/theorems/*` pages.

## Design

- `IsTower T` for `T : ι → Set ℕ`, any preorder `ι`: every `T i` infinite; `i ≤ j → T j ⊆* T i`;
  `i < j → (T i \ T j).Infinite` (strict, as in the literature, where a tower is a *set* well ordered by ⊋*);
  no infinite pseudo-intersection. Strictness is what FR needs for density of ℕ (`A_α \ A_γ` infinite).
- `towerLength : Ordinal.{0}` = `sInf` of ordinals `o` with a tower on `o.ToType`; `towerNumber : Cardinal.{0}`
  = `towerLength.card`, scoped notation `𝔱`. Proved `Cardinal.ord 𝔱 = towerLength`, so both views agree.
  The axiom statement is `TopologyByExample.towerNumber = Cardinal.aleph 1` (checked to typecheck).
- The ordinal is primary because FR's type needs an index type (`towerLength.ToType : Type`); the cardinal is the
  standard 𝔱, and `isLeast_towerNumber` shows it is the least cardinality of a tower on any well order.

## Proved (namespace `TopologyByExample`)

### Stage 1: almost inclusion (`Theorems/Towers.lean`)

- `AlmostSubset s t`, notation `s ⊆* t` (scoped): `s \ t` is finite.
- `almostSubset_iff`, `not_almostSubset_iff`, `almostSubset_iff_eventuallyLE` (`s ≤ᶠ[cofinite] t`).
- `almostSubset_of_subset`, `AlmostSubset.refl`/`rfl`, `Set.Finite.almostSubset`, `AlmostSubset.trans`,
  `.trans_subset`, `.subset_trans`, `AlmostSubset.infinite`, `AlmostSubset.infinite_sdiff`, `almostSubset_biInter`.

### Stage 2: the diagonal lemma

- `exists_infinite_forall_almostSubset_of_nat`: if each `⋂ k ≤ n, T k` is infinite, there is an infinite
  pseudo-intersection.
- `exists_infinite_forall_almostSubset`: countable, directed, almost decreasing family of infinite subsets of ℕ
  has an infinite pseudo-intersection.

### Stage 3: towers and their existence

- `IsTower` (fields `infinite`, `almostSubset_of_le`, `infinite_sdiff_of_lt`, `exists_not_almostSubset`).
- `IsTower.exists_infinite_sdiff`; complement form: `compl_almostSubset_compl` (`i ≤ j → (T i)ᶜ ⊆* (T j)ᶜ`),
  `infinite_compl_sdiff_compl` (`i < j → ((T j)ᶜ \ (T i)ᶜ).Infinite`), `exists_infinite_inter_compl`
  (every infinite `S` has `S ∩ (T i)ᶜ` infinite for some `i`), `infinite_compl_of_lt`.
- `IsTower.comp` (strictly monotone, cofinal range), `comp_orderIso`, `comp_subtype` (cofinal subset).
- Linear orders: `not_isCofinal_of_countable`, `exists_forall_lt_of_countable` (countable index sets are strictly
  bounded), `bddAbove_of_countable`, `uncountable`, `noMaxOrder`, `injective`, `mk_le_continuum` (`#ι ≤ 𝔠`).
- `exists_infinite_subset_infinite_sdiff`, helpers in `TowerExistence` (`step`, `seq`, ...),
  `exists_isTower_toType`: some ordinal indexes a tower (transfinite recursion over `Ordinal.{0}`, stopped by
  `not_injective_of_ordinal`).

### Stages 4-7 (`Axioms/TowerNumber.lean`)

- `towerLength`, `towerNumber` (`𝔱`), `exists_isTower_towerLength`, `tower`, `isTower_tower`.
- `Ordinal.toTypeTypeLTOrderIso ι : (typeLT ι).ToType ≃o ι`.
- `towerLength_le_type`, `towerNumber_le_mk`, `isLeast_towerNumber`.
- `ord_cof_towerLength`, `towerNumber_eq_cof`, `ord_towerNumber`, `mk_toType_towerLength`.
- `aleph_one_le_towerNumber`, `aleph0_lt_towerNumber`, `omega_one_le_towerLength`, `towerNumber_le_continuum`,
  `isRegular_towerNumber`.
- `towerNumber_eq_aleph_one_of_continuum_eq` (CH ⇒ 𝔱 = ℵ₁; hypothesis `Cardinal.continuum.{0} = ℵ₁`, the
  project's CH statement), `towerNumber_eq_aleph_one_iff_towerLength_eq`.
- Index type: instances `NoMaxOrder`, `Uncountable` on `towerLength.ToType`;
  `exists_forall_lt_of_countable_towerLength`; `towerOrd` (+ `_lt_towerLength`, `_mk`, `_strictMono`,
  `_lt_towerOrd`, `_le_towerOrd`, `_injective`); `countable_Iio_of_towerNumber_eq`;
  `exists_not_countable_Iio_of_towerNumber_ne` (the index `i` with `towerOrd i = ω₁`, `Iio i` uncountable);
  `towerNumber_eq_aleph_one_iff_forall_countable_Iio`.

## For parcel J (Franklin–Rajagopalan)

`public import TopologyByExample.Axioms.TowerNumber`, `open scoped TopologyByExample`. Index type
`towerLength.ToType` (a `LinearOrder`, `WellFoundedLT`, `SuccOrder`, `NoMaxOrder`, `Uncountable`); tower `tower`,
`isTower_tower`; sets `A i := (tower i)ᶜ` with the complement lemmas above. Sequential compactness: least index with
`I ∩ A i` infinite (well-foundedness) and `exists_forall_lt_of_countable_towerLength` for sups of sequences.
First countability: `towerNumber_eq_aleph_one_iff_forall_countable_Iio` and
`exists_not_countable_Iio_of_towerNumber_ne`.
