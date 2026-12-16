/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle01

/-!
# `TopologyByExample.Theorems.DowkerAlephTwo.Bundle01`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
section _Consolidated_001

/-!
# Ordinal combinatorics on `ω₂`: number of steps of minimal walks

This file sets up the ordinal combinatorics behind a ZFC Dowker space of cardinality `ℵ₂`.

* `Omega2` is the well-ordered type of order type `ω₂` and `E` is the set of its points of
  cofinality `ω₁`. We show that `E` is stationary, so Fodor's pressing-down lemma (from Mathlib)
  applies to it (`exists_cofinal_fiber`).
* Points of `E` bound countable sets below them (`exists_bound_of_mem_E`), and below a point
  outside `E` there is a countable cofinal set (`exists_countable_cofinal_of_not_mem_E`).
* For every `η` we fix an injection of the initial segment below `η` into `ω₁`, and let
  `nxt ξ η` be the point of `[ξ, η)` with least code. This plays the role of `min (C_η \ ξ)` for
  a `C`-sequence: the step function is locally constant from the left at every point of `E`
  (`nxt_stable`).
* `rho2 ξ η` is the number of steps of the walk from `η` down to `ξ` along `nxt`, and it is
  additive near points of `E` (`rho2_add`).

## References

* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint, §2 and Definitions 6.1–6.2, Proposition 6.3 (read in
  full). The file follows that paper with one departure: instead of a `C`-sequence of clubs
  avoiding `E`, each `C_η` is implicitly the set of "record" points of an injection into `ω₁`,
  which has order type at most `ω₁`; Proposition 6.3 only uses that a point of `E` is not an
  accumulation point of `C_η`, and that holds for this choice.
* S. Todorčević, *Walks on ordinals and their characteristics* (the function `ρ₂`), not read.

Part of this file is adapted from the library's `TopologyByExample.Theorems.StationaryOrdinal`
(written by Codex, OpenAI's AI model, working under the direction of David R. MacIver), where the
corresponding lemmas are private and stated for a different cardinal, so they cannot be imported:
the basic facts about `Omega2` (its cofinality, `NoMaxOrder`, the size of initial segments), the
stationarity proof for `E`, the injections `code`, and the idea that the point of least code
above a given point is locally constant from the left at points of large cofinality (there the
"first member of a short enumeration bounding a point"), which is used here for `nxt_stable`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Cardinal Order

namespace TopologyByExample.DowkerAlephTwo

/-- The well-ordered type of order type `ω₂`. -/
abbrev Omega2 : Type := (succ ℵ₁ : Cardinal.{0}).ord.ToType

/-- The well-ordered type of order type `ω₁`. -/
abbrev Omega1 : Type := (ℵ₁ : Cardinal.{0}).ord.ToType

theorem isRegular_succ_aleph_one : (succ ℵ₁ : Cardinal.{0}).IsRegular :=
  isRegular_succ (aleph0_le_aleph 1)

instance : Nonempty Omega2 := Cardinal.nonempty_ord_toType isRegular_succ_aleph_one.ne_zero

theorem cof_omega2 : Order.cof Omega2 = succ ℵ₁ :=
  (Ordinal.cof_toType _).trans isRegular_succ_aleph_one.cof_ord

theorem mk_omega2 : #Omega2 = succ ℵ₁ := by simp [Omega2]

theorem mk_omega1 : #Omega1 = ℵ₁ := by simp [Omega1]

instance : IsRegularCardinalOrder Omega2 where
  type_lt_le_ord_cof := by rw [cof_omega2, Ordinal.type_toType]

theorem aleph0_lt_cof_omega2 : ℵ₀ < Order.cof Omega2 := by
  rw [cof_omega2]
  exact aleph0_lt_aleph_one.trans (lt_succ _)

instance : NoMaxOrder Omega2 where
  exists_gt a := by
    by_contra! h
    have hc : Order.cof Omega2 = 1 := Order.cof_eq_one_iff.mpr ⟨a, h⟩
    exact (aleph0_lt_cof_omega2.trans_le (by rw [hc]; exact one_le_aleph0)).false

/-- Initial segments of `ω₂` have cardinality at most `ℵ₁`. -/
theorem mk_Iio_le (b : Omega2) : #(Iio b) ≤ ℵ₁ := by
  have h := Cardinal.mk_Iio_lt b (by rw [mk_omega2, Ordinal.type_toType])
  rw [mk_omega2] at h
  exact lt_succ_iff.mp h

/-- Initial segments of `ω₁` are countable. -/
theorem countable_Iio_omega1 (c : Omega1) : (Iio c).Countable := by
  have h := Cardinal.mk_Iio_lt c (by rw [mk_omega1, Ordinal.type_toType])
  rw [mk_omega1] at h
  exact le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp h)

/-- Countable subsets of `ω₂` are bounded. -/
theorem exists_gt_of_countable {S : Set Omega2} (hS : S.Countable) : ∃ b, ∀ s ∈ S, s < b := by
  by_contra h
  have hcof : IsCofinal S := by
    intro x
    by_contra hx
    push Not at hx
    exact h ⟨x, hx⟩
  have h1 := Order.cof_le hcof
  have h2 : #S ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr hS
  exact (aleph0_lt_cof_omega2.trans_le (h1.trans h2)).false

/-- An unbounded subset of `ω₂` is uncountable. -/
theorem not_countable_of_unbounded {S : Set Omega2} (hS : ∀ θ, ∃ s ∈ S, θ < s) :
    ¬ S.Countable := fun hc ↦ by
  obtain ⟨b, hb⟩ := exists_gt_of_countable hc
  obtain ⟨s, hs, hbs⟩ := hS b
  exact (hb s hs).asymm hbs

/-! ### Points of cofinality `ω₁` -/

/-- The points of `ω₂` of cofinality `ω₁`. -/
def E : Set Omega2 := {x | Order.cof (Iio x) = ℵ₁}

/-- A point of `E` bounds every countable set of smaller points strictly below itself. -/
theorem exists_bound_of_mem_E {δ : Omega2} (hδ : δ ∈ E) {S : Set Omega2} (hS : S.Countable)
    (hSδ : ∀ s ∈ S, s < δ) : ∃ γ < δ, ∀ s ∈ S, s < γ := by
  by_contra h
  push Not at h
  let T : Set (Iio δ) := Subtype.val ⁻¹' S
  have hT : IsCofinal T := by
    intro x
    obtain ⟨s, hs, hxs⟩ := h x.val x.property
    exact ⟨⟨s, hSδ s hs⟩, hs, hxs⟩
  have h1 := Order.cof_le hT
  have h2 : #T ≤ ℵ₀ :=
    le_aleph0_iff_set_countable.mpr (hS.preimage Subtype.val_injective)
  have hE : Order.cof (Iio δ) = ℵ₁ := hδ
  rw [hE] at h1
  exact (aleph0_lt_aleph_one.trans_le (h1.trans h2)).false

/-- A point of `E` has a smaller point. -/
theorem exists_lt_of_mem_E {δ : Omega2} (hδ : δ ∈ E) : ∃ γ, γ < δ := by
  have hE : Order.cof (Iio δ) = ℵ₁ := hδ
  have : Nonempty (Iio δ) := Order.cof_ne_zero_iff.mp (by rw [hE]; exact aleph_pos 1 |>.ne')
  obtain ⟨⟨γ, hγ⟩⟩ := this
  exact ⟨γ, hγ⟩

/-- Below a point outside `E` there is a countable cofinal set. -/
theorem exists_countable_cofinal_of_not_mem_E {β : Omega2} (hβ : β ∉ E) :
    ∃ S : Set Omega2, S.Countable ∧ (∀ s ∈ S, s < β) ∧ ∀ γ < β, ∃ s ∈ S, γ ≤ s := by
  obtain ⟨T, hT, hTc⟩ := Order.exists_cof_eq (Iio β)
  have hle : Order.cof (Iio β) ≤ ℵ₁ := (Order.cof_le_cardinalMk (α := Iio β)).trans (mk_Iio_le β)
  have hlt : Order.cof (Iio β) < ℵ₁ := lt_of_le_of_ne hle hβ
  refine ⟨Subtype.val '' T, ?_, ?_, ?_⟩
  · exact (le_aleph0_iff_set_countable.mp (hTc ▸ lt_aleph_one_iff.mp hlt)).image _
  · rintro _ ⟨x, -, rfl⟩
    exact x.property
  · intro γ hγ
    obtain ⟨y, hy, hle⟩ := hT ⟨γ, hγ⟩
    exact ⟨y, ⟨y, hy, rfl⟩, hle⟩

open Ordinal in
/-- The points of cofinality `ω₁` form a stationary subset of `ω₂`. -/
theorem isStationary_E : IsStationary E := by
  classical
  intro C hC
  have ht : (ℵ₁ : Cardinal.{0}).ord < typeLT Omega2 := by
    rw [Ordinal.type_toType]
    exact ord_strictMono (lt_succ _)
  let x : Omega2 := Ordinal.enum (α := Omega2) (· < ·) ⟨(ℵ₁ : Cardinal.{0}).ord, ht⟩
  have hx : Order.cof (Iio x) = ℵ₁ := by
    rw [Order.cof_Iio, Ordinal.typein_enum, isRegular_aleph_one.cof_ord]
  let f := Subtype.val ∘ Order.enum C hC.isCofinal
  have hf := hC.isNormal_enum
  have hn : Nonempty (Iio x) := by
    by_contra! he
    have : IsEmpty (Iio x) := he
    have hzero : Order.cof (Iio x) = 0 := by simp
    exact (aleph_pos 1).ne' (by rw [← hx, hzero])
  have hsup : IsLUB (Iio x) x := by
    refine ⟨fun a ha ↦ ha.le, fun a ha ↦ le_of_not_gt fun hax ↦ ?_⟩
    have top : IsTop (⟨a, hax⟩ : Iio x) := fun z ↦ ha z.property
    have hc : Order.cof (Iio x) = 1 := Order.cof_eq_one_iff.mpr ⟨_, top⟩
    exact (one_lt_aleph0.trans aleph0_lt_aleph_one).ne' (by rw [← hx, hc])
  let g : Iio x → Iio (f x) := fun z ↦ ⟨f z, hf.strictMono z.property⟩
  have hg : StrictMono g := fun _ _ h ↦ hf.strictMono h
  have hcof : IsCofinal (range g) := by
    intro z
    obtain ⟨_, ⟨a, ha, rfl⟩, hz, _⟩ :=
      (hf.leftOrdContinuous (Set.nonempty_coe_sort.mp hn) hsup).exists_between z.property
    exact ⟨g ⟨a, ha⟩, mem_range_self _, hz.le⟩
  exact ⟨f x, (Order.cof_congr_of_strictMono hg hcof).symm.trans hx,
    (Order.enum C hC.isCofinal x).property⟩

/-- **Fodor's lemma on `E`**, in the form used here: a regressive function on `E` is constant on
an unbounded subset of `E`. -/
theorem exists_cofinal_fiber {h : Omega2 → Omega2} (hh : ∀ x ∈ E, h x < x) :
    ∃ a, ∀ θ, ∃ η ∈ E, h η = a ∧ θ < η := by
  obtain ⟨a, ha⟩ := exists_isStationary_preimage_singleton aleph0_lt_cof_omega2.ne'
    isStationary_E hh
  refine ⟨a, fun θ ↦ ?_⟩
  obtain ⟨θ', hθ'⟩ := exists_gt θ
  obtain ⟨η, ⟨hηE, hηa⟩, hle⟩ := ha.isCofinal θ'
  exact ⟨η, hηE, hηa, hθ'.trans_le hle⟩

/-! ### Codes and the step function -/

/-- A fixed injection of the points below `η` into `ω₁`. -/
def code (η : Omega2) : Iio η ↪ Omega1 :=
  ((Cardinal.le_def _ _).mp ((mk_Iio_le η).trans_eq mk_omega1.symm)).some

/-- The next step of the walk from `η` towards `ξ < η`: the point of `[ξ, η)` with least code.
(Defined to be `η` when `η ≤ ξ`.) -/
def nxt (ξ η : Omega2) : Omega2 :=
  if h : ξ < η then
    (Function.argminOn (code η) {y : Iio η | ξ ≤ y.val} ⟨⟨ξ, h⟩, show ξ ≤ ξ from le_rfl⟩ :
      Iio η).val
  else η

theorem nxt_spec {ξ η : Omega2} (h : ξ < η) :
    ∃ hy : nxt ξ η < η, ξ ≤ nxt ξ η ∧
      ∀ y (hy' : y < η), ξ ≤ y → code η ⟨nxt ξ η, hy⟩ ≤ code η ⟨y, hy'⟩ := by
  have hne : ({y : Iio η | ξ ≤ y.val} : Set (Iio η)).Nonempty := ⟨⟨ξ, h⟩, show ξ ≤ ξ from le_rfl⟩
  set m := Function.argminOn (code η) {y : Iio η | ξ ≤ y.val} hne with hm
  have hval : nxt ξ η = m.val := by simp only [nxt, h, ↓reduceDIte, hm]
  have hmem : ξ ≤ m.val := Function.argminOn_mem (code η) _ hne
  refine ⟨hval ▸ m.property, hval ▸ hmem, fun y hy' hξy ↦ ?_⟩
  have hc : code η ⟨nxt ξ η, hval ▸ m.property⟩ = code η m := by
    congr 1
    exact Subtype.ext hval
  rw [hc]
  exact not_lt.mp (Function.not_lt_argminOn (code η) {y : Iio η | ξ ≤ y.val}
    (a := ⟨y, hy'⟩) hξy)

theorem nxt_lt {ξ η : Omega2} (h : ξ < η) : nxt ξ η < η := (nxt_spec h).1

theorem le_nxt {ξ η : Omega2} (h : ξ < η) : ξ ≤ nxt ξ η := (nxt_spec h).2.1

/-- A point of `[ξ, η)` whose code is least is `nxt ξ η`. -/
theorem nxt_eq_of {ξ η y₀ : Omega2} (h : ξ < η) (hy₀ : y₀ < η) (hξy₀ : ξ ≤ y₀)
    (hmin : ∀ y (hy : y < η), ξ ≤ y → code η ⟨y₀, hy₀⟩ ≤ code η ⟨y, hy⟩) :
    nxt ξ η = y₀ := by
  obtain ⟨hy, hξ, hmin'⟩ := nxt_spec h
  have h1 := hmin' y₀ hy₀ hξy₀
  have h2 := hmin (nxt ξ η) hy hξ
  have := (code η).injective (le_antisymm h1 h2)
  exact congrArg Subtype.val this

/-- At a point `δ` of cofinality `ω₁` below `η`, the first step of the walk from `η` is the same
for all `ξ` in a left neighbourhood of `δ`. -/
theorem nxt_stable {δ η : Omega2} (hδ : δ ∈ E) (hδη : δ < η) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ ≤ δ → nxt ξ η = nxt δ η := by
  obtain ⟨hy0, hδy0, hmin⟩ := nxt_spec hδη
  set y₀ := nxt δ η with hy₀def
  let S : Set Omega2 := {y | ∃ hy : y < η, code η ⟨y, hy⟩ < code η ⟨y₀, hy0⟩}
  have hSc : S.Countable := by
    have hsub : S ⊆ Subtype.val '' (code η ⁻¹' Iio (code η ⟨y₀, hy0⟩)) := by
      rintro y ⟨hy, hc⟩
      exact ⟨⟨y, hy⟩, hc, rfl⟩
    exact (((countable_Iio_omega1 _).preimage (code η).injective).image _).mono hsub
  have hSδ : ∀ s ∈ S, s < δ := by
    rintro s ⟨hs, hc⟩
    by_contra hle
    push Not at hle
    exact absurd (hmin s hs hle) (not_le.mpr hc)
  obtain ⟨γ, hγδ, hγ⟩ := exists_bound_of_mem_E hδ hSc hSδ
  refine ⟨γ, hγδ, fun ξ hγξ hξδ ↦ ?_⟩
  refine nxt_eq_of (hξδ.trans_lt hδη) hy0 (hξδ.trans hδy0) fun y hy hξy ↦ ?_
  by_contra hlt
  push Not at hlt
  exact absurd ((hγ y ⟨hy, hlt⟩).trans hγξ) (not_lt.mpr hξy)

/-! ### Number of steps -/

/-- `rho2 ξ η` is the number of steps of the walk from `η` down to `ξ` along `nxt`
(and `0` when `η ≤ ξ`). -/
def rho2 (ξ : Omega2) : Omega2 → ℕ :=
  wellFounded_lt.fix fun η IH ↦ if h : ξ < η then 1 + IH (nxt ξ η) (nxt_lt h) else 0

theorem rho2_eq (ξ η : Omega2) :
    rho2 ξ η = if ξ < η then 1 + rho2 ξ (nxt ξ η) else 0 := by
  rw [rho2, WellFounded.fix_eq]
  split_ifs <;> rfl

theorem rho2_of_lt {ξ η : Omega2} (h : ξ < η) : rho2 ξ η = 1 + rho2 ξ (nxt ξ η) := by
  rw [rho2_eq]
  split_ifs
  rfl

theorem rho2_of_le {ξ η : Omega2} (h : η ≤ ξ) : rho2 ξ η = 0 := by
  rw [rho2_eq]
  split_ifs with h'
  · exact absurd h' (not_lt.mpr h)
  · rfl

@[simp]
theorem rho2_self (ξ : Omega2) : rho2 ξ ξ = 0 := rho2_of_le le_rfl

theorem one_le_rho2 {ξ η : Omega2} (h : ξ < η) : 1 ≤ rho2 ξ η := by
  rw [rho2_of_lt h]
  omega

/-- **Additivity of `ρ₂`** (Carvalho–Rodrigues, Proposition 6.3): for `δ` of cofinality `ω₁` and
`δ ≤ η`, the walk from `η` to any `ξ` close enough to `δ` from below passes through `δ`. -/
theorem rho2_add {δ : Omega2} (hδ : δ ∈ E) (η : Omega2) (hδη : δ ≤ η) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ ≤ δ → rho2 ξ η = rho2 δ η + rho2 ξ δ := by
  induction η using WellFoundedLT.induction with
  | _ η IH =>
  rcases hδη.lt_or_eq with hlt | rfl
  · obtain ⟨γ₁, hγ₁, hst⟩ := nxt_stable hδ hlt
    obtain ⟨γ₀, hγ₀, hIH⟩ := IH (nxt δ η) (nxt_lt hlt) (le_nxt hlt)
    refine ⟨max γ₀ γ₁, max_lt hγ₀ hγ₁, fun ξ hξ hξδ ↦ ?_⟩
    rcases hξδ.lt_or_eq with hξδ' | rfl
    · rw [rho2_of_lt (hξδ'.trans hlt), rho2_of_lt hlt,
        hst ξ (lt_of_le_of_lt (le_max_right _ _) hξ) hξδ,
        hIH ξ (lt_of_le_of_lt (le_max_left _ _) hξ) hξδ]
      omega
    · simp
  · obtain ⟨γ, hγ⟩ := exists_lt_of_mem_E hδ
    exact ⟨γ, hγ, fun ξ _ _ ↦ by simp⟩

end TopologyByExample.DowkerAlephTwo

end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DowkerAlephTwo.Topology
section _Consolidated_002

/-!
# The walk topology on `ω₂ × ℤ`

Points are pairs `(ξ, j)` with `ξ < ω₂` and `j ∈ ℤ`. A set `U` is open when, at each of its points
`(δ, j)` with `δ` of cofinality `ω₁`, it contains `(ξ, j + ρ₂(ξ, δ))` for all `ξ` in a left
neighbourhood of `δ`. All other points are isolated. The sets
`G δ j γ = {(δ, j)} ∪ {(ξ, j + ρ₂(ξ, δ)) : γ < ξ < δ}` form a local base of clopen sets at
`(δ, j)` (`isOpen_G`, `isClosed_G`).

Main results:
* the space is `T₁` and regular (hence Hausdorff);
* the initial pieces `{p | p.o ≤ β}` are clopen (`isClopen_le`) and Lindelöf (`isLindelof_le`);
* two disjoint closed sets, one of them inside an initial piece, have disjoint open
  neighbourhoods (`separatedNhds_of_bounded`);
* the sets `{p | n ≤ p.z}` are open (`isOpen_z_ge`).

## References

* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint, Definition 6.4, Lemma 6.5 and Proposition 6.6 (read in
  full). Departures: the openness condition and the basic sets use a strict lower bound `γ < ξ`
  instead of a successor ordinal `γ ≤ ξ` (the same topology); the Lindelöf induction merges the
  successor and countable-cofinality cases; the separation lemma replaces the paper's route to
  normality through extensions of maps (Lemma 6.11, Proposition 6.12) and uses only regularity
  and the Lindelöf property of initial pieces. The proof of `hasSeparatingCover_of_isLindelof`
  follows Mathlib's `IsClosed.HasSeparatingCover`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology Filter

namespace TopologyByExample.DowkerAlephTwo

/-- A point of `ω₂ × ℤ`. -/
@[ext]
structure Pt where
  /-- The ordinal coordinate. -/
  o : Omega2
  /-- The integer coordinate. -/
  z : ℤ

/-- The walk topology on `ω₂ × ℤ`. -/
instance : TopologicalSpace Pt where
  IsOpen U := ∀ p ∈ U, p.o ∈ E →
    ∃ γ < p.o, ∀ ξ, γ < ξ → ξ < p.o → (⟨ξ, p.z + rho2 ξ p.o⟩ : Pt) ∈ U
  isOpen_univ _ _ hp := by
    obtain ⟨γ, hγ⟩ := exists_lt_of_mem_E hp
    exact ⟨γ, hγ, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter U V hU hV p hp hE := by
    obtain ⟨γ₁, h₁, hU'⟩ := hU p hp.1 hE
    obtain ⟨γ₂, h₂, hV'⟩ := hV p hp.2 hE
    exact ⟨max γ₁ γ₂, max_lt h₁ h₂, fun ξ hξ hξp ↦
      ⟨hU' ξ (lt_of_le_of_lt (le_max_left _ _) hξ) hξp,
        hV' ξ (lt_of_le_of_lt (le_max_right _ _) hξ) hξp⟩⟩
  isOpen_sUnion S hS p hp hE := by
    obtain ⟨U, hUS, hpU⟩ := mem_sUnion.mp hp
    obtain ⟨γ, hγ, hU⟩ := hS U hUS p hpU hE
    exact ⟨γ, hγ, fun ξ h1 h2 ↦ mem_sUnion.mpr ⟨U, hUS, hU ξ h1 h2⟩⟩

theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ ∀ p ∈ U, p.o ∈ E →
    ∃ γ < p.o, ∀ ξ, γ < ξ → ξ < p.o → (⟨ξ, p.z + rho2 ξ p.o⟩ : Pt) ∈ U := Iff.rfl

/-- A closed set missing a point `p` of cofinality `ω₁` misses a whole basic neighbourhood. -/
theorem IsClosed.exists_avoid {F : Set Pt} (hF : IsClosed F) {p : Pt} (hp : p ∉ F)
    (hE : p.o ∈ E) : ∃ γ < p.o, ∀ ξ, γ < ξ → ξ < p.o → (⟨ξ, p.z + rho2 ξ p.o⟩ : Pt) ∉ F :=
  isOpen_iff.mp hF.isOpen_compl p hp hE

/-- The basic neighbourhood `{(δ, j)} ∪ {(ξ, j + ρ₂(ξ, δ)) : γ < ξ < δ}`. -/
def G (δ : Omega2) (j : ℤ) (γ : Omega2) : Set Pt :=
  {p | p = ⟨δ, j⟩ ∨ (γ < p.o ∧ p.o < δ ∧ p.z = j + rho2 p.o δ)}

theorem mem_G_self (δ : Omega2) (j : ℤ) (γ : Omega2) : (⟨δ, j⟩ : Pt) ∈ G δ j γ := Or.inl rfl

theorem isOpen_G (δ : Omega2) (j : ℤ) {γ : Omega2} (hγ : γ < δ) :
    IsOpen (G δ j γ) := by
  rintro p (rfl | ⟨hγp, hpδ, hpz⟩) hE
  · exact ⟨γ, hγ, fun ξ h1 h2 ↦ Or.inr ⟨h1, h2, rfl⟩⟩
  · obtain ⟨θ, hθ, hadd⟩ := rho2_add hE δ hpδ.le
    refine ⟨max γ θ, max_lt hγp hθ, fun ξ h1 h2 ↦ Or.inr ⟨?_, h2.trans hpδ, ?_⟩⟩
    · exact lt_of_le_of_lt (le_max_left _ _) h1
    · simp only [hpz, hadd ξ (lt_of_le_of_lt (le_max_right _ _) h1) h2.le]
      push_cast
      ring

theorem isClosed_singleton_pt (q : Pt) : IsClosed ({q} : Set Pt) := by
  rw [← isOpen_compl_iff]
  intro p hp hE
  rcases lt_or_ge q.o p.o with h | h
  · refine ⟨q.o, h, fun ξ h1 _ he ↦ ?_⟩
    rw [mem_singleton_iff] at he
    exact h1.ne (congrArg Pt.o he).symm
  · obtain ⟨γ, hγ⟩ := exists_lt_of_mem_E hE
    refine ⟨γ, hγ, fun ξ _ h2 he ↦ ?_⟩
    rw [mem_singleton_iff] at he
    exact (h2.trans_le h).ne (congrArg Pt.o he)

instance : T1Space Pt := ⟨isClosed_singleton_pt⟩

theorem isOpen_singleton_of_not_mem {p : Pt} (hp : p.o ∉ E) : IsOpen ({p} : Set Pt) := by
  rintro q rfl hE
  exact absurd hE hp

theorem isClosed_G (δ : Omega2) (j : ℤ) {γ : Omega2} (hγ : γ < δ) :
    IsClosed (G δ j γ) := by
  rw [← isOpen_compl_iff]
  intro p hp hE
  rcases lt_or_ge δ p.o with h | h
  · refine ⟨δ, h, fun ξ h1 _ hG ↦ ?_⟩
    rcases hG with he | ⟨_, h3, _⟩
    · exact h1.ne (congrArg Pt.o he).symm
    · exact h1.asymm h3
  rcases le_or_gt p.o γ with h' | h'
  · obtain ⟨γ', hγ'⟩ := exists_lt_of_mem_E hE
    refine ⟨γ', hγ', fun ξ _ h2 hG ↦ ?_⟩
    rcases hG with he | ⟨h3, _, _⟩
    · have : ξ = δ := congrArg Pt.o he
      exact absurd (h2.trans_le (h'.trans hγ.le)) (by rw [this]; exact lt_irrefl _)
    · exact absurd (h3.trans (h2.trans_le h')) (lt_irrefl _)
  · obtain ⟨θ, hθ, hadd⟩ := rho2_add hE δ h
    refine ⟨max γ θ, max_lt h' hθ, fun ξ h1 h2 hG ↦ hp ?_⟩
    rcases hG with he | ⟨_, _, h5⟩
    · have : ξ = δ := congrArg Pt.o he
      exact absurd (h2.trans_le h) (by rw [this]; exact lt_irrefl _)
    · have hz : p.z = j + rho2 p.o δ := by
        simp only [hadd ξ (lt_of_le_of_lt (le_max_right _ _) h1) h2.le] at h5
        push_cast at h5
        linarith
      rcases h.lt_or_eq with hlt | heq
      · exact Or.inr ⟨h', hlt, hz⟩
      · left
        exact Pt.ext heq (by simp [hz, heq])

instance : RegularSpace Pt := by
  refine .of_exists_mem_nhds_isClosed_subset fun p s hs ↦ ?_
  obtain ⟨U, hUs, hU, hpU⟩ := mem_nhds_iff.mp hs
  by_cases hE : p.o ∈ E
  · obtain ⟨γ, hγ, hsub⟩ := hU p hpU hE
    refine ⟨G p.o p.z γ, (isOpen_G p.o p.z hγ).mem_nhds (mem_G_self _ _ _),
      isClosed_G p.o p.z hγ, fun q hq ↦ hUs ?_⟩
    rcases hq with rfl | ⟨h1, h2, h3⟩
    · exact hpU
    · have := hsub q.o h1 h2
      rwa [← h3] at this
  · exact ⟨{p}, (isOpen_singleton_of_not_mem hE).mem_nhds rfl, isClosed_singleton_pt p,
      singleton_subset_iff.mpr (hUs hpU)⟩

/-- The initial piece below `β` (inclusive). -/
def Le (β : Omega2) : Set Pt := {p | p.o ≤ β}

theorem mem_Le {p : Pt} {β : Omega2} : p ∈ Le β ↔ p.o ≤ β := Iff.rfl

theorem isOpen_gt (β : Omega2) : IsOpen {p : Pt | β < p.o} := fun _ hp _ ↦
  ⟨β, hp, fun _ h1 _ ↦ h1⟩

theorem isClopen_le (β : Omega2) : IsClopen (Le β) := by
  refine ⟨?_, ?_⟩
  · rw [← isOpen_compl_iff]
    convert isOpen_gt β using 1
    ext p
    simp [Le]
  · intro p hp hE
    obtain ⟨γ, hγ⟩ := exists_lt_of_mem_E hE
    exact ⟨γ, hγ, fun _ _ h2 ↦ (h2.trans_le hp).le⟩

theorem isOpen_z_ge (n : ℤ) : IsOpen {p : Pt | n ≤ p.z} := by
  intro p hp hE
  obtain ⟨γ, hγ⟩ := exists_lt_of_mem_E hE
  refine ⟨γ, hγ, fun ξ _ _ ↦ ?_⟩
  change n ≤ p.z + rho2 ξ p.o
  have : n ≤ p.z := hp
  omega

/-- **Initial pieces are Lindelöf** (Carvalho–Rodrigues, Proposition 6.6(v)). -/
theorem isLindelof_le (β : Omega2) : IsLindelof (Le β) := by
  induction β using WellFoundedLT.induction with
  | _ β IH =>
  by_cases hβ : β ∈ E
  · refine isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_
    have hex : ∀ z : ℤ, ∃ i, (⟨β, z⟩ : Pt) ∈ U i :=
      fun z ↦ mem_iUnion.mp (hcov (mem_Le.mpr (le_refl β)))
    choose i hi using hex
    have hex' : ∀ z : ℤ, ∃ γ < β, ∀ ξ, γ < ξ → ξ < β → (⟨ξ, z + rho2 ξ β⟩ : Pt) ∈ U (i z) :=
      fun z ↦ hU (i z) _ (hi z) hβ
    choose g hg hgU using hex'
    obtain ⟨γ, hγβ, hγ⟩ := exists_bound_of_mem_E hβ (countable_range g)
      (by rintro _ ⟨z, rfl⟩; exact hg z)
    obtain ⟨t, htc, ht⟩ := (IH γ hγβ).elim_countable_subcover U hU
      (fun p hp ↦ hcov (mem_Le.mpr ((mem_Le.mp hp).trans hγβ.le)))
    refine ⟨t ∪ range i, htc.union (countable_range i), fun p hp ↦ ?_⟩
    have hp' : p.o ≤ β := mem_Le.mp hp
    rcases le_or_gt p.o γ with h1 | h1
    · obtain ⟨k, hk, hpk⟩ := mem_iUnion₂.mp (ht (mem_Le.mpr h1))
      exact mem_iUnion₂.mpr ⟨k, Or.inl hk, hpk⟩
    rcases hp'.lt_or_eq with h2 | h2
    · refine mem_iUnion₂.mpr ⟨i (p.z - rho2 p.o β), Or.inr ⟨_, rfl⟩, ?_⟩
      have := hgU (p.z - rho2 p.o β) p.o ((hγ _ ⟨_, rfl⟩).trans h1) h2
      convert this using 1
      ext <;> simp
    · refine mem_iUnion₂.mpr ⟨i p.z, Or.inr ⟨_, rfl⟩, ?_⟩
      have := hi p.z
      rw [← h2] at this
      exact this
  · obtain ⟨S, hSc, hSβ, hScof⟩ := exists_countable_cofinal_of_not_mem_E hβ
    have heq : Le β = range (fun z : ℤ ↦ (⟨β, z⟩ : Pt)) ∪ ⋃ s ∈ S, Le s := by
      ext p
      simp only [Le, mem_ofPred_eq, mem_union, mem_range, mem_iUnion, exists_prop]
      constructor
      · intro hp
        rcases hp.lt_or_eq with h | h
        · obtain ⟨s, hs, hps⟩ := hScof p.o h
          exact Or.inr ⟨s, hs, hps⟩
        · exact Or.inl ⟨p.z, by ext <;> simp [h]⟩
      · rintro (⟨z, rfl⟩ | ⟨s, hs, hps⟩)
        · exact le_rfl
        · exact hps.trans (hSβ s hs).le
    rw [heq]
    exact (countable_range _).isLindelof.union
      (hSc.isLindelof_biUnion fun s hs ↦ IH s (hSβ s hs))

/-- A Lindelöf set and a disjoint closed set in a regular space: a countable separating cover.
(The argument of Mathlib's `IsClosed.HasSeparatingCover`, for a Lindelöf set.) -/
theorem hasSeparatingCover_of_isLindelof {X : Type*} [TopologicalSpace X] [RegularSpace X]
    {s t : Set X} (hs : IsLindelof s) (ht : IsClosed t) (hst : Disjoint s t) :
    HasSeparatingCover s t := by
  rcases isEmpty_or_nonempty X with hX | hX
  · rw [eq_empty_of_isEmpty s]
    exact hasSeparatingCovers_iff_separatedNhds.mpr (SeparatedNhds.empty_left t) |>.1
  have (a : X) : ∃ n : Set X, IsOpen n ∧ Disjoint (closure n) t ∧ (a ∈ s → a ∈ n) := by
    by_cases ains : a ∈ s
    · obtain ⟨n, nna, ncl, nsubkc⟩ :=
        ((regularSpace_tfae X).out 1 4 :).mp ‹RegularSpace X› a tᶜ <|
          ht.compl_mem_nhds (disjoint_left.mp hst ains)
      exact ⟨interior n, isOpen_interior,
        disjoint_left.mpr fun ⦃_⦄ ain ↦
          nsubkc <| (IsClosed.closure_subset_iff ncl).mpr interior_subset ain,
        fun _ ↦ mem_interior_iff_mem_nhds.mpr nna⟩
    · exact ⟨∅, isOpen_empty, SeparatedNhds.empty_left t |>.disjoint_closure_left,
        fun h ↦ absurd h ains⟩
  choose u u_open u_dis u_nhds using this
  obtain ⟨f, f_cov⟩ := hs.indexed_countable_subcover
    u u_open (fun a ainh ↦ mem_iUnion.mpr ⟨a, u_nhds a ainh⟩)
  exact ⟨u ∘ f, f_cov, fun n ↦ ⟨u_open (f n), u_dis (f n)⟩⟩

/-- Two disjoint closed sets, one of them inside an initial piece, have disjoint open
neighbourhoods. -/
theorem separatedNhds_of_bounded {A B : Set Pt} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) {β : Omega2} (hAβ : A ⊆ Le β) : SeparatedNhds A B := by
  have hL := isLindelof_le β
  have hAL : IsLindelof A := hL.of_isClosed_subset hA hAβ
  have hBL : IsLindelof (B ∩ Le β) := hL.of_isClosed_subset (hB.inter (isClopen_le β).1)
    inter_subset_right
  have hAB' : Disjoint A (B ∩ Le β) := hAB.mono_right inter_subset_left
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hasSeparatingCovers_iff_separatedNhds.mp
    ⟨hasSeparatingCover_of_isLindelof hAL (hB.inter (isClopen_le β).1) hAB',
      hasSeparatingCover_of_isLindelof hBL hA hAB'.symm⟩
  refine ⟨U ∩ Le β, V ∪ (Le β)ᶜ, hU.inter (isClopen_le β).2,
    hV.union (isClopen_le β).1.isOpen_compl, subset_inter hAU hAβ, ?_, ?_⟩
  · intro p hp
    by_cases hpL : p ∈ Le β
    · exact Or.inl (hBV ⟨hp, hpL⟩)
    · exact Or.inr hpL
  · rw [disjoint_iff_inter_eq_empty]
    ext p
    simp only [mem_inter_iff, mem_union, mem_compl_iff, mem_empty_iff_false, iff_false]
    rintro ⟨⟨hpU, hpL⟩, hpV | hpL'⟩
    · exact disjoint_left.mp hUV hpU hpV
    · exact hpL' hpL

end TopologyByExample.DowkerAlephTwo

end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DowkerAlephTwo.Combinatorics
section _Consolidated_003

/-!
# Big closed sets in the walk topology

A set of points is *big* when its ordinal coordinates are unbounded in `ω₂` (for subsets of
`ω₂ × ℤ` this is the same as having cardinality `ℵ₂`, but only unboundedness is used).

* `exists_absorbing` (Carvalho–Rodrigues, Lemma 6.7): for countably many closed sets there are
  `γ` and an unbounded set `E'` of points of cofinality `ω₁` such that each of the closed sets
  contains `(η, j − ρ₂(ξ, η))` whenever it contains `(ξ, j)`, `γ ≤ ξ < η` and `η ∈ E'`.
* `exists_triple` (Lemma 6.8): in an unbounded set there are, above every bound, triples
  `α < β < γ` with `ρ₂(α, β) = ρ₂(α, γ)` and `ρ₂(β, γ)` equal to a fixed `d`.
* `not_forall_disjoint_family` (Lemma 6.9): there is a finite bound on the size of families of
  pairwise disjoint big closed sets.
* `exists_core` (Lemma 6.10): there is a big closed set `Y` with no two disjoint big closed
  subsets.
* `big_inter_z_lt` (a form of Lemma 6.13): every big closed set has big parts below every level.

## References

* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint, Lemmas 6.7–6.10 and 6.13 (read in full). The proofs follow
  the paper. Departures: "size `ℵ₂`" is replaced by "unbounded"; Lemma 6.7 returns an unbounded
  rather than a stationary set; the chain construction in Lemma 6.9 is an induction on the
  multiple `m` of `d`; Lemma 6.13 is proved only in the weaker form needed (no stationary set of
  levels).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Function

namespace TopologyByExample.DowkerAlephTwo

/-- A set of points is big when its ordinal coordinates are unbounded. -/
def Big (A : Set Pt) : Prop := ∀ θ : Omega2, ∃ p ∈ A, θ < p.o

theorem exists_subset_Le_of_not_big {A : Set Pt} (h : ¬ Big A) : ∃ β, A ⊆ Le β := by
  simp only [Big, not_forall, not_exists, not_and, not_lt] at h
  obtain ⟨β, hβ⟩ := h
  exact ⟨β, fun p hp ↦ hβ p hp⟩

theorem big_univ : Big (univ : Set Pt) := fun θ ↦ by
  obtain ⟨η, hη⟩ := exists_gt θ
  exact ⟨⟨η, 0⟩, mem_univ _, hη⟩

/-- **Absorption** (Carvalho–Rodrigues, Lemma 6.7). -/
theorem exists_absorbing {ι : Type} [Countable ι] (F : ι → Set Pt) (hF : ∀ i, IsClosed (F i)) :
    ∃ γ : Omega2, ∃ E' ⊆ E, (∀ θ, ∃ η ∈ E', θ < η) ∧
      ∀ i, ∀ η ∈ E', ∀ ξ, γ ≤ ξ → ξ < η → ∀ j : ℤ,
        (⟨ξ, j⟩ : Pt) ∈ F i → (⟨η, j - rho2 ξ η⟩ : Pt) ∈ F i := by
  classical
  have hc : ∀ η, η ∈ E → ∀ (i : ι) (k : ℤ), ∃ γ < η, (⟨η, k⟩ : Pt) ∉ F i →
      ∀ ξ, γ < ξ → ξ < η → (⟨ξ, k + rho2 ξ η⟩ : Pt) ∉ F i := by
    intro η hη i k
    by_cases hk : (⟨η, k⟩ : Pt) ∈ F i
    · obtain ⟨γ, hγ⟩ := exists_lt_of_mem_E hη
      exact ⟨γ, hγ, fun h ↦ absurd hk h⟩
    · obtain ⟨γ, hγ, h⟩ := IsClosed.exists_avoid (hF i) hk hη
      exact ⟨γ, hγ, fun _ ↦ h⟩
  choose c hclt hc using hc
  have hb : ∀ η (hη : η ∈ E), ∃ γ < η, ∀ i k, c η hη i k < γ := by
    intro η hη
    obtain ⟨γ, hγ, h⟩ := exists_bound_of_mem_E hη
      (countable_range fun q : ι × ℤ ↦ c η hη q.1 q.2)
      (by rintro _ ⟨q, rfl⟩; exact hclt η hη q.1 q.2)
    exact ⟨γ, hγ, fun i k ↦ h _ ⟨(i, k), rfl⟩⟩
  choose b hblt hb using hb
  let h : Omega2 → Omega2 := fun η ↦ if hη : η ∈ E then b η hη else η
  have hreg : ∀ x ∈ E, h x < x := fun x hx ↦ by
    simp only [h, hx, ↓reduceDIte]
    exact hblt x hx
  obtain ⟨a, ha⟩ := exists_cofinal_fiber hreg
  refine ⟨a, {η | η ∈ E ∧ h η = a}, fun η hη ↦ hη.1, fun θ ↦ ?_, ?_⟩
  · obtain ⟨η, hηE, hηa, hθη⟩ := ha θ
    exact ⟨η, ⟨hηE, hηa⟩, hθη⟩
  · rintro i η ⟨hηE, hηa⟩ ξ haξ hξη j hj
    by_contra hnot
    have hba : b η hηE = a := by
      simp only [h, hηE, ↓reduceDIte] at hηa
      exact hηa
    have := hc η hηE i (j - rho2 ξ η) hnot ξ
      (lt_of_lt_of_le (hb η hηE i _) (hba ▸ haξ)) hξη
    simp only [sub_add_cancel] at this
    exact this hj

/-- **The pigeonhole triple** (Carvalho–Rodrigues, Lemma 6.8). -/
theorem exists_triple {E' : Set Omega2} (hE' : ∀ θ, ∃ η ∈ E', θ < η) :
    ∃ d : ℕ, ∀ θ, ∃ α ∈ E', ∃ β ∈ E', ∃ γ ∈ E', θ < α ∧ α < β ∧ β < γ ∧
      rho2 α β = rho2 α γ ∧ rho2 β γ = d := by
  by_contra hcon
  push Not at hcon
  choose θ hθ using hcon
  obtain ⟨θs, hθs⟩ := exists_gt_of_countable (countable_range θ)
  obtain ⟨a, haE, ha⟩ := hE' θs
  let S : Set Omega2 := {y | y ∈ E' ∧ a < y}
  have hSunb : ∀ x, ∃ s ∈ S, x < s := fun x ↦ by
    obtain ⟨y, hyE, hy⟩ := hE' (max x a)
    exact ⟨y, ⟨hyE, lt_of_le_of_lt (le_max_right _ _) hy⟩,
      lt_of_le_of_lt (le_max_left _ _) hy⟩
  have hninj : ¬ Function.Injective (fun y : S ↦ rho2 a y.val) := fun hinj ↦
    not_countable_of_unbounded hSunb (Set.countable_coe_iff.mp hinj.countable)
  simp only [Function.Injective, not_forall] at hninj
  obtain ⟨y₁, y₂, hrho, hne⟩ := hninj
  have hne' : y₁.val ≠ y₂.val := fun h ↦ hne (Subtype.ext h)
  have key : ∀ u v : S, u.val < v.val → rho2 a u.val = rho2 a v.val → False := by
    intro u v huv hr
    exact hθ (rho2 u.val v.val) a haE u.val u.property.1 v.val v.property.1
      ((hθs _ ⟨_, rfl⟩).trans ha) u.property.2 huv hr rfl
  rcases lt_or_gt_of_ne hne' with h | h
  · exact key y₁ y₂ h hrho
  · exact key y₂ y₁ h hrho.symm

/-- **Finitely many disjoint big closed sets** (Carvalho–Rodrigues, Lemma 6.9): it is not the
case that for every `n` there are `n` pairwise disjoint big closed sets. -/
theorem not_forall_disjoint_family :
    ¬ ∀ n : ℕ, ∃ F : Fin n → Set Pt, (∀ i, IsClosed (F i)) ∧ (∀ i, Big (F i)) ∧
      Pairwise (Disjoint on F) := by
  intro hall
  choose Fam hcl hbig hdisj using hall
  obtain ⟨γ, E', -, hE'unb, habs⟩ :=
    exists_absorbing (fun q : Σ n, Fin n ↦ Fam q.1 q.2) (fun q ↦ hcl q.1 q.2)
  obtain ⟨d, hd⟩ := exists_triple hE'unb
  have hd1 : 1 ≤ d := by
    obtain ⟨_, _, β, _, γ', _, _, _, hβγ, _, hρ⟩ := hd γ
    rw [← hρ]
    exact one_le_rho2 hβγ
  let F := Fam (d + 1)
  have habsF : ∀ u, ∀ η ∈ E', ∀ ξ, γ ≤ ξ → ξ < η → ∀ j : ℤ,
      (⟨ξ, j⟩ : Pt) ∈ F u → (⟨η, j - rho2 ξ η⟩ : Pt) ∈ F u :=
    fun u ↦ habs ⟨d + 1, u⟩
  -- The chain argument: two of the sets cannot meet a level at heights differing by `m * d`.
  have key : ∀ u v, u ≠ v → ∀ m : ℕ, ∀ η ∈ E', γ ≤ η → ∀ h k : ℤ,
      (⟨η, h⟩ : Pt) ∈ F u → (⟨η, k⟩ : Pt) ∈ F v → h - k = m * d → False := by
    intro u v huv m
    induction m with
    | zero =>
      intro η _ _ h k hh hk hhk
      have : h = k := by simp at hhk; linarith
      subst this
      exact disjoint_left.mp (hdisj (d + 1) huv) hh hk
    | succ m IH =>
      intro η _ hγη h k hh hk hhk
      obtain ⟨α, hαE, β, hβE, γ', hγ'E, hηα, hαβ, hβγ', hρ, hρd⟩ := hd η
      have hγα : γ ≤ α := hγη.trans hηα.le
      have hγβ : γ ≤ β := hγα.trans hαβ.le
      have h1 := habsF u α hαE η hγη hηα h hh
      have h2 := habsF u β hβE α hγα hαβ _ h1
      have h3 := habsF u γ' hγ'E β hγβ hβγ' _ h2
      have k1 := habsF v α hαE η hγη hηα k hk
      have k2 := habsF v γ' hγ'E α hγα (hαβ.trans hβγ') _ k1
      refine IH γ' hγ'E (hγβ.trans hβγ'.le) _ _ h3 k2 ?_
      rw [hρ, hρd]
      push_cast at hhk ⊢
      linarith
  -- Choose a point of each set above `γ`, and push them to a common level `η₀`.
  have hpt : ∀ u, ∃ p ∈ F u, γ < p.o := fun u ↦ hbig (d + 1) u γ
  choose pt hptF hptγ using hpt
  obtain ⟨b, hb⟩ := exists_gt_of_countable (Set.finite_range fun u ↦ (pt u).o).countable
  obtain ⟨η₀, hη₀E, hbη₀⟩ := hE'unb b
  have hlt : ∀ u, (pt u).o < η₀ := fun u ↦ (hb _ ⟨u, rfl⟩).trans hbη₀
  let x : Fin (d + 1) → ℤ := fun u ↦ (pt u).z - rho2 (pt u).o η₀
  have hx : ∀ u, (⟨η₀, x u⟩ : Pt) ∈ F u := fun u ↦
    habsF u η₀ hη₀E (pt u).o (hptγ u).le (hlt u) (pt u).z (by simpa using hptF u)
  have hγη₀ : γ ≤ η₀ := ((hptγ 0).trans (hlt 0)).le
  -- Pigeonhole modulo `d`.
  have hdpos : (0 : ℤ) < d := by exact_mod_cast hd1
  let r : Fin (d + 1) → Fin d := fun u ↦
    ⟨(x u % (d : ℤ)).toNat, by
      have h0 := Int.emod_nonneg (x u) hdpos.ne'
      have h1 := Int.emod_lt_of_pos (x u) hdpos
      omega⟩
  obtain ⟨u, v, huv, hr⟩ := Fintype.exists_ne_map_eq_of_card_lt r (by simp)
  have hmod : x u % (d : ℤ) = x v % (d : ℤ) := by
    have h0 := Int.emod_nonneg (x u) hdpos.ne'
    have h0' := Int.emod_nonneg (x v) hdpos.ne'
    have := congrArg Fin.val hr
    simp only [r] at this
    omega
  obtain ⟨m, hm⟩ : (d : ℤ) ∣ x u - x v :=
    Int.dvd_of_emod_eq_zero (by rw [Int.sub_emod, hmod, sub_self, Int.zero_emod])
  rcases le_or_gt 0 m with hm0 | hm0
  · exact key u v huv m.toNat η₀ hη₀E hγη₀ (x u) (x v) (hx u) (hx v)
      (by rw [hm, Int.toNat_of_nonneg hm0]; ring)
  · exact key v u huv.symm (-m).toNat η₀ hη₀E hγη₀ (x v) (x u) (hx v) (hx u)
      (by rw [Int.toNat_of_nonneg (by omega)]; linarith)

/-- **A core** (Carvalho–Rodrigues, Lemma 6.10): a big closed set with no two disjoint big closed
subsets. -/
theorem exists_core : ∃ Y : Set Pt, IsClosed Y ∧ Big Y ∧
    ∀ H K : Set Pt, IsClosed H → IsClosed K → H ⊆ Y → K ⊆ Y → Disjoint H K →
      Big H → Big K → False := by
  classical
  let P : ℕ → Prop := fun n ↦ ∃ F : Fin n → Set Pt, (∀ i, IsClosed (F i)) ∧
    (∀ i, Big (F i)) ∧ Pairwise (Disjoint on F)
  have hex : ∃ m, ¬ P m := by
    by_contra h
    push Not at h
    exact not_forall_disjoint_family h
  have hP0 : P 0 := ⟨Fin.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0⟩
  have hP1 : P 1 := ⟨fun _ ↦ univ, fun _ ↦ isClosed_univ, fun _ ↦ big_univ,
    fun i j hij ↦ absurd (Subsingleton.elim i j) hij⟩
  obtain ⟨m, hm, hmin⟩ : ∃ m, ¬ P m ∧ ∀ k < m, P k :=
    ⟨Nat.find hex, Nat.find_spec hex, fun k hk ↦ not_not.mp (Nat.find_min hex hk)⟩
  have hm2 : 2 ≤ m := by
    by_contra hlt
    rcases (show m = 0 ∨ m = 1 by omega) with h0 | h1
    · exact hm (h0 ▸ hP0)
    · exact hm (h1 ▸ hP1)
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  have hPn : P n := hmin n (by omega)
  obtain ⟨F, hFc, hFb, hFd⟩ := hPn
  have hn : 0 < n := by omega
  let i₀ : Fin n := ⟨0, hn⟩
  refine ⟨F i₀, hFc i₀, hFb i₀, fun H K hH hK hHY hKY hHK hHb hKb ↦ hm ?_⟩
  let F' : Fin n → Set Pt := fun j ↦ if j = i₀ then K else F j
  have hF'sub : ∀ j, F' j ⊆ F j := fun j ↦ by
    by_cases hj : j = i₀
    · simp only [F', hj, ↓reduceIte]
      exact hKY
    · simp only [F', hj, ↓reduceIte]
      exact subset_rfl
  have hHF' : ∀ j, Disjoint H (F' j) := fun j ↦ by
    by_cases hj : j = i₀
    · simp only [F', hj, ↓reduceIte]
      exact hHK
    · exact ((hFd (Ne.symm hj)).mono_left hHY).mono_right (hF'sub j)
  refine ⟨Fin.cons H F', ?_, ?_, ?_⟩
  · intro i
    refine Fin.cases hH (fun j ↦ ?_) i
    simp only [Fin.cons_succ, F']
    split_ifs
    · exact hK
    · exact hFc j
  · intro i
    refine Fin.cases hHb (fun j ↦ ?_) i
    simp only [Fin.cons_succ, F']
    split_ifs
    · exact hKb
    · exact hFb j
  · intro a c hac
    induction a using Fin.cases with
    | zero =>
      induction c using Fin.cases with
      | zero => exact absurd rfl hac
      | succ j => simpa [Function.onFun] using hHF' j
    | succ i =>
      induction c using Fin.cases with
      | zero => simpa [Function.onFun] using (hHF' i).symm
      | succ j =>
        have hij : i ≠ j := fun h ↦ hac (by rw [h])
        simp only [Function.onFun, Fin.cons_succ]
        exact ((hFd hij).mono_left (hF'sub i)).mono_right (hF'sub j)

/-- **Low points** (a form of Carvalho–Rodrigues, Lemma 6.13): a big closed set has big parts
below every level. -/
theorem big_inter_z_lt {Y : Set Pt} (hY : IsClosed Y) (hbig : Big Y) (n : ℤ) :
    Big (Y ∩ {p | p.z < n}) := by
  obtain ⟨γ, E', -, hE'unb, habs⟩ := exists_absorbing (fun _ : Unit ↦ Y) (fun _ ↦ hY)
  obtain ⟨p₀, hp₀Y, hp₀γ⟩ := hbig γ
  have step : ∀ p ∈ Y, γ ≤ p.o → ∀ θ, ∃ q ∈ Y, γ ≤ q.o ∧ θ < q.o ∧ q.z + 1 ≤ p.z := by
    intro p hpY hγp θ
    obtain ⟨η, hηE, hη⟩ := hE'unb (max p.o θ)
    have hpη : p.o < η := lt_of_le_of_lt (le_max_left _ _) hη
    refine ⟨⟨η, p.z - rho2 p.o η⟩, habs () η hηE p.o hγp hpη p.z (by simpa using hpY),
      hγp.trans hpη.le, lt_of_le_of_lt (le_max_right _ _) hη, ?_⟩
    have := one_le_rho2 hpη
    change p.z - (rho2 p.o η : ℤ) + 1 ≤ p.z
    omega
  have claim : ∀ r : ℕ, ∀ θ, ∃ q ∈ Y, γ ≤ q.o ∧ θ < q.o ∧ q.z + r ≤ p₀.z := by
    intro r
    induction r with
    | zero =>
      intro θ
      obtain ⟨q, hqY, hγq, hθq, hq⟩ := step p₀ hp₀Y hp₀γ.le θ
      exact ⟨q, hqY, hγq, hθq, by push_cast; omega⟩
    | succ r IH =>
      intro θ
      obtain ⟨q, hqY, hγq, _, hq⟩ := IH θ
      obtain ⟨q', hq'Y, hγq', hθq', hq'⟩ := step q hqY hγq θ
      exact ⟨q', hq'Y, hγq', hθq', by push_cast; omega⟩
  intro θ
  obtain ⟨q, hqY, -, hθq, hq⟩ := claim (p₀.z - n + 1).toNat θ
  refine ⟨q, ⟨hqY, ?_⟩, hθq⟩
  change q.z < n
  omega

end TopologyByExample.DowkerAlephTwo

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.DowkerAlephTwo.Space
section _Consolidated_004

/-!
# A Dowker space of cardinality `ℵ₂` in ZFC

Let `Y` be a big closed subset of the walk space on `ω₂ × ℤ` with no two disjoint big closed
subsets (`exists_core`). Then:

* `Y` is normal (`normalSpace_core`): of two disjoint closed subsets one is bounded, and a bounded
  closed set can be separated from any disjoint closed set (`separatedNhds_of_bounded`);
* `Y` is not countably metacompact (`not_countablyMetacompactSpace_core`): the closed sets
  `F n = {y | y.z < -n}` decrease to the empty set; open supersets with empty intersection would
  have closed complements covering `Y`, each disjoint from the big closed set `F n` and hence
  bounded, and countably many bounded sets cannot cover the big set `Y`;
* `Y` is `T₁`, and it has at most `ℵ₂` points.

So `Y` is a Dowker space of cardinality at most `ℵ₂` (`exists_dowkerSpace_card_le_aleph_two`).
The construction and the argument are Carvalho and Rodrigues's; only the Dowker property and the
cardinality bound of their Theorem D are formalized here. Not claimed as new.

## References

* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint, Theorem D, Lemma 6.10, Propositions 6.12 and 6.14 (read
  in full). Formalized following that preprint, with the following departures: normality is
  proved directly from the Lindelöf property of initial pieces instead of through the extension
  of maps into metrizable spaces (Lemma 6.11, Proposition 6.12); the failure of countable
  metacompactness uses decreasing closed sets (the library's
  `exists_open_supersets_of_countablyMetacompactSpace`) instead of Proposition 4.9; the P-space
  property, the character, collectionwise ultranormality and the non-normality of `Y²` are not
  formalized, and only `#Y ≤ ℵ₂` is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Cardinal

namespace TopologyByExample.DowkerAlephTwo

/-- The core: a big closed set with no two disjoint big closed subsets. -/
def core : Set Pt := exists_core.choose

theorem isClosed_core : IsClosed core := exists_core.choose_spec.1

theorem big_core : Big core := exists_core.choose_spec.2.1

theorem core_spec {H K : Set Pt} (hH : IsClosed H) (hK : IsClosed K) (hHY : H ⊆ core)
    (hKY : K ⊆ core) (hHK : Disjoint H K) (hHb : Big H) (hKb : Big K) : False :=
  exists_core.choose_spec.2.2 H K hH hK hHY hKY hHK hHb hKb

theorem isClosed_image_core {A : Set core} (hA : IsClosed A) :
    IsClosed (Subtype.val '' A) :=
  isClosed_core.isClosedMap_subtypeVal A hA

/-- **Normality** of the core. -/
theorem normalSpace_core : NormalSpace core := by
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  have hA' := isClosed_image_core hA
  have hB' := isClosed_image_core hB
  have hAB' : Disjoint (Subtype.val '' A) (Subtype.val '' B) :=
    (disjoint_image_iff Subtype.val_injective).mpr hAB
  have hsep : SeparatedNhds (Subtype.val '' A) (Subtype.val '' B) := by
    by_cases hbA : Big (Subtype.val '' A)
    · by_cases hbB : Big (Subtype.val '' B)
      · exact (core_spec hA' hB' (Subtype.coe_image_subset _ _) (Subtype.coe_image_subset _ _) hAB'
          hbA hbB).elim
      · obtain ⟨β, hβ⟩ := exists_subset_Le_of_not_big hbB
        exact (separatedNhds_of_bounded hB' hA' hAB'.symm hβ).symm
    · obtain ⟨β, hβ⟩ := exists_subset_Le_of_not_big hbA
      exact separatedNhds_of_bounded hA' hB' hAB' hβ
  have h := hsep.preimage (continuous_subtypeVal (p := (· ∈ core)))
  convert h using 1 <;> exact (preimage_image_eq _ Subtype.val_injective).symm

theorem isClosed_z_lt (c : ℤ) : IsClosed {p : Pt | p.z < c} := by
  have h := (isOpen_z_ge c).isClosed_compl
  convert h using 1
  ext p
  simp

/-- **The core is not countably metacompact** (Carvalho–Rodrigues, Proposition 6.14). -/
theorem not_countablyMetacompactSpace_core : ¬ CountablyMetacompactSpace core := by
  intro hcm
  let F : ℕ → Set core := fun n ↦ {y | y.val.z < -(n : ℤ)}
  have hFc : ∀ n, IsClosed (F n) := fun n ↦
    (isClosed_z_lt (-(n : ℤ))).preimage continuous_subtypeVal
  have hFm : Antitone F := fun n m hnm y hy ↦ by
    change y.val.z < -(n : ℤ)
    have : y.val.z < -(m : ℤ) := hy
    have : (n : ℤ) ≤ m := by exact_mod_cast hnm
    omega
  have hF : ⋂ n, F n = ∅ := by
    ext y
    simp only [mem_iInter, mem_empty_iff_false, iff_false, not_forall]
    refine ⟨y.val.z.natAbs, ?_⟩
    change ¬ y.val.z < -(y.val.z.natAbs : ℤ)
    omega
  obtain ⟨G, hGo, hFG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hF
  have hbig : ∀ n, Big (Subtype.val '' F n) := fun n θ ↦ by
    obtain ⟨p, ⟨hpY, hpz⟩, hθp⟩ := big_inter_z_lt isClosed_core big_core (-(n : ℤ)) θ
    exact ⟨p, ⟨⟨p, hpY⟩, hpz, rfl⟩, hθp⟩
  have hbd : ∀ n, ∃ β, Subtype.val '' (G n)ᶜ ⊆ Le β := fun n ↦ by
    by_contra hcon
    have hb : Big (Subtype.val '' (G n)ᶜ) := by
      by_contra hnb
      exact hcon (exists_subset_Le_of_not_big hnb)
    refine core_spec (isClosed_image_core (hGo n).isClosed_compl)
      (isClosed_image_core (hFc n)) (Subtype.coe_image_subset _ _)
      (Subtype.coe_image_subset _ _) ?_ hb (hbig n)
    exact (disjoint_image_iff Subtype.val_injective).mpr
      (disjoint_compl_left.mono_right (hFG n))
  choose β hβ using hbd
  obtain ⟨b, hb⟩ := exists_gt_of_countable (countable_range β)
  obtain ⟨p, hpY, hbp⟩ := big_core b
  have hnot : (⟨p, hpY⟩ : core) ∉ ⋂ n, G n := by
    rw [hG]
    exact notMem_empty _
  simp only [mem_iInter, not_forall] at hnot
  obtain ⟨n, hn⟩ := hnot
  have hle := mem_Le.mp (hβ n ⟨⟨p, hpY⟩, hn, rfl⟩)
  exact absurd (lt_of_le_of_lt hle (hb _ ⟨n, rfl⟩)) (not_lt.mpr hbp.le)

theorem not_countablyParacompactSpace_core : ¬ CountablyParacompactSpace core := fun h ↦
  not_countablyMetacompactSpace_core
    (@countablyMetacompactSpace_of_countablyParacompactSpace _ _ h)

/-- The core is a Dowker space. -/
theorem isDowkerSpace_core : OpenProblems.IsDowkerSpace core :=
  ⟨normalSpace_core, inferInstance, not_countablyParacompactSpace_core⟩

/-- The points of `ω₂ × ℤ` are equivalent to pairs. -/
def ptEquiv : Pt ≃ Omega2 × ℤ where
  toFun p := (p.o, p.z)
  invFun q := ⟨q.1, q.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem mk_pt : #Pt = ℵ_ 2 := by
  rw [Cardinal.mk_congr ptEquiv, mk_prod, lift_id, lift_id, mk_omega2, mk_int]
  have h0 : ℵ₀ ≤ Order.succ (ℵ_ 1 : Cardinal.{0}) := (aleph0_le_aleph 1).trans (Order.le_succ _)
  rw [Cardinal.mul_eq_left h0 h0 aleph0_ne_zero, succ_aleph, one_add_one_eq_two]

theorem mk_core_le : #core ≤ ℵ_ 2 := (mk_set_le core).trans_eq mk_pt

/-- **A ZFC Dowker space of cardinality at most `ℵ₂`** (Carvalho–Rodrigues, Theorem D, preprint).
-/
theorem exists_dowkerSpace_card_le_aleph_two :
    ∃ (X : Type) (_ : TopologicalSpace X), OpenProblems.IsDowkerSpace X ∧ #X ≤ ℵ_ 2 :=
  ⟨core, inferInstance, isDowkerSpace_core, mk_core_le⟩

end TopologyByExample.DowkerAlephTwo

end
end

end _Consolidated_004
