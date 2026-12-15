/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Upper topology on the lexicographically ordered direct sum of `ω₁` copies of `ℤ`

Take the abelian group `G = ⊕_{α < ω₁} ℤ` of finitely supported functions `ω₁ → ℤ`, ordered by
comparing two distinct elements at the largest ordinal where they differ. Every countable subset
is bounded below by `-e_β` for a sufficiently large `β < ω₁`. Give `G` the upper topology whose
open sets are the up-sets without a least element.

Translations are order isomorphisms and hence autohomeomorphisms, so the space is homogeneous and
has open orbits. Every sequence converges to any lower bound, so the space is sequentially compact
and hence countably compact (and countably metacompact). It is not compact because the open sets
`V_α = {g | ∃ n : ℕ, -n • e_α ≤ g}` cover `G` with no finite subcover. It is not `R₀`, since
`0 ∈ closure {e_1}` while `e_1` has an open neighbourhood omitting `0`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatW2UpperLexSum

/-- The direct sum `⊕_{α < ω₁} ℤ` with the reverse lexicographic order and upper topology. -/
def Space : Type := OmegaOne →₀ ℤ

/-- View a point of `Space` as a finitely supported function `OmegaOne →₀ ℤ`. -/
def toFinsupp (x : Space) : OmegaOne →₀ ℤ := x

/-- View a finitely supported function `OmegaOne →₀ ℤ` as a point of `Space`. -/
def ofFinsupp (f : OmegaOne →₀ ℤ) : Space := f

instance : AddCommGroup Space := inferInstanceAs (AddCommGroup (OmegaOne →₀ ℤ))

/-- The basis element with `1` at coordinate `α` and `0` elsewhere. -/
def unitVec (α : OmegaOne) : Space := Finsupp.single α 1

/-- Strict reverse lexicographic order: compare at the largest differing coordinate. -/
def revLexLt (x y : Space) : Prop :=
  ∃ α : OmegaOne, toFinsupp x α < toFinsupp y α ∧ ∀ β > α, toFinsupp x β = toFinsupp y β

/-- Non-strict reverse lexicographic order. -/
def revLexLe (x y : Space) : Prop := x = y ∨ revLexLt x y

theorem revLexLt_irrefl (x : Space) : ¬ revLexLt x x := by
  rintro ⟨α, hα, -⟩
  exact lt_irrefl _ hα

theorem revLexLt_trans {x y z : Space} (hxy : revLexLt x y) (hyz : revLexLt y z) :
    revLexLt x z := by
  rcases hxy with ⟨α, hα, hαeq⟩
  rcases hyz with ⟨β, hβ, hβeq⟩
  rcases lt_trichotomy α β with hlt | rfl | hgt
  · refine ⟨β, ?_, fun γ hγ ↦ (hαeq γ (hlt.trans hγ)).trans (hβeq γ hγ)⟩
    rw [hαeq β hlt]
    exact hβ
  · exact ⟨α, hα.trans hβ, fun γ hγ ↦ (hαeq γ hγ).trans (hβeq γ hγ)⟩
  · refine ⟨α, ?_, fun γ hγ ↦ (hαeq γ hγ).trans (hβeq γ (hgt.trans hγ))⟩
    rw [← hβeq α hgt]
    exact hα

theorem revLexLt_trichotomy (x y : Space) : revLexLt x y ∨ x = y ∨ revLexLt y x := by
  by_cases hxy : x = y
  · exact Or.inr (Or.inl hxy)
  · have hne : toFinsupp x - toFinsupp y ≠ 0 := sub_ne_zero.mpr hxy
    have hsupp : (toFinsupp x - toFinsupp y).support.Nonempty :=
      Finsupp.support_nonempty_iff.mpr hne
    let α := (toFinsupp x - toFinsupp y).support.max' hsupp
    have hαmem : α ∈ (toFinsupp x - toFinsupp y).support := Finset.max'_mem _ hsupp
    have hαne : toFinsupp x α ≠ toFinsupp y α := by
      rw [Finsupp.mem_support_iff, Finsupp.sub_apply, sub_ne_zero] at hαmem
      exact hαmem
    have hgt : ∀ β > α, toFinsupp x β = toFinsupp y β := by
      intro β hβ
      by_contra hne'
      have hmem : β ∈ (toFinsupp x - toFinsupp y).support := by
        rw [Finsupp.mem_support_iff, Finsupp.sub_apply, sub_ne_zero]
        exact hne'
      exact not_le_of_gt hβ (Finset.le_max' _ β hmem)
    rcases lt_or_gt_of_ne hαne with hlt | hgt'
    · exact Or.inl ⟨α, hlt, hgt⟩
    · exact Or.inr (Or.inr ⟨α, hgt', fun β hβ ↦ (hgt β hβ).symm⟩)

instance : LinearOrder Space where
  le := revLexLe
  lt := revLexLt
  le_refl x := Or.inl rfl
  le_trans x y z hxy hyz := by
    rcases hxy with rfl | hxy
    · exact hyz
    · rcases hyz with rfl | hyz
      · exact Or.inr hxy
      · exact Or.inr (revLexLt_trans hxy hyz)
  lt_iff_le_not_ge x y := by
    constructor
    · intro h
      refine ⟨Or.inr h, ?_⟩
      rintro (rfl | hyx)
      · exact revLexLt_irrefl _ h
      · exact revLexLt_irrefl _ (revLexLt_trans h hyx)
    · rintro ⟨rfl | hxy, hnot⟩
      · exact (hnot (Or.inl rfl)).elim
      · exact hxy
  le_antisymm x y hxy hyx := by
    rcases hxy with rfl | hxy
    · rfl
    · rcases hyx with rfl | hyx
      · rfl
      · exact (revLexLt_irrefl _ (revLexLt_trans hxy hyx)).elim
  le_total x y := by
    rcases revLexLt_trichotomy x y with h | rfl | h
    · exact Or.inl (Or.inr h)
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inr h)
  toDecidableLE := Classical.decRel _

/-- Translation strictly preserves the reverse lexicographic order. -/
theorem add_lt_add_right {x y : Space} (h : x < y) (c : Space) : x + c < y + c := by
  rcases h with ⟨α, hα, heq⟩
  refine ⟨α, ?_, fun β hβ ↦ ?_⟩
  · change toFinsupp x α + toFinsupp c α < toFinsupp y α + toFinsupp c α
    omega
  · change toFinsupp x β + toFinsupp c β = toFinsupp y β + toFinsupp c β
    rw [heq β hβ]

/-- Translation preserves the reverse lexicographic order. -/
theorem add_le_add_right {x y : Space} (h : x ≤ y) (c : Space) : x + c ≤ y + c := by
  rcases h with rfl | h
  · exact le_rfl
  · exact le_of_lt (add_lt_add_right h c)

/-- Every basis vector `unitVec α` is strictly positive. -/
theorem zero_lt_unitVec (α : OmegaOne) : (0 : Space) < unitVec α := by
  refine ⟨α, ?_, fun β hβ ↦ ?_⟩
  · change (0 : ℤ) < Finsupp.single α (1 : ℤ) α
    simp
  · change (0 : ℤ) = Finsupp.single α (1 : ℤ) β
    simp [ne_of_gt hβ]

/-- Adding `-unitVec α` strictly decreases any element. -/
theorem sub_unitVec_lt (x : Space) (α : OmegaOne) : x - unitVec α < x := by
  have h := add_lt_add_right (zero_lt_unitVec α) (x - unitVec α)
  simpa using h

/-- If `β` exceeds the support of `x`, then `-unitVec β < x`. -/
theorem neg_unitVec_lt_of_support_lt {x : Space} {β : OmegaOne}
    (hβ : ∀ α ∈ (toFinsupp x).support, α < β) : -unitVec β < x := by
  refine ⟨β, ?_, fun γ hγ ↦ ?_⟩
  · have hzero : toFinsupp x β = 0 := by
      by_contra hne
      exact lt_irrefl β (hβ β (Finsupp.mem_support_iff.mpr hne))
    change -(Finsupp.single β (1 : ℤ) β) < toFinsupp x β
    simp [hzero]
  · have hzero : toFinsupp x γ = 0 := by
      by_contra hne
      exact not_lt_of_gt hγ (hβ γ (Finsupp.mem_support_iff.mpr hne))
    change -(Finsupp.single β (1 : ℤ) γ) = toFinsupp x γ
    simp [ne_of_gt hγ, hzero]

/-- Every countable family in `Space` has a strict lower bound. -/
theorem exists_lower_bound (u : ℕ → Space) : ∃ m : Space, ∀ n : ℕ, m < u n := by
  have hcnt : (⋃ n : ℕ, ((toFinsupp (u n)).support : Set OmegaOne)).Countable :=
    Set.countable_iUnion fun n ↦ (toFinsupp (u n)).support.countable_toSet
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hcnt
  obtain ⟨β, hβ⟩ := exists_gt γ
  refine ⟨-unitVec β, fun n ↦ neg_unitVec_lt_of_support_lt fun α hα ↦ ?_⟩
  have hle : α ≤ γ := hγ (mem_iUnion.mpr ⟨n, hα⟩)
  exact lt_of_le_of_lt hle hβ

instance : Nonempty Space := ⟨0⟩

instance : Nontrivial Space := ⟨⟨0, unitVec ⊥, ne_of_lt (zero_lt_unitVec ⊥)⟩⟩

/-- The upper topology on `Space`: open sets are up-sets with no least element. -/
instance : TopologicalSpace Space where
  IsOpen U := IsUpperSet U ∧ ∀ x ∈ U, ∃ y ∈ U, y < x
  isOpen_univ := ⟨isUpperSet_univ, fun x _ ↦ ⟨x - unitVec ⊥, trivial, sub_unitVec_lt x ⊥⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun x ⟨hxU, hxV⟩ ↦ ?_⟩
    obtain ⟨y₁, hy₁U, hy₁lt⟩ := hU.2 x hxU
    obtain ⟨y₂, hy₂V, hy₂lt⟩ := hV.2 x hxV
    exact ⟨max y₁ y₂, ⟨hU.1 (le_max_left _ _) hy₁U, hV.1 (le_max_right _ _) hy₂V⟩,
      max_lt hy₁lt hy₂lt⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion fun U hU ↦ (hS U hU).1, fun x ⟨U, hUS, hxU⟩ ↦ ?_⟩
    obtain ⟨y, hyU, hylt⟩ := (hS U hUS).2 x hxU
    exact ⟨y, ⟨U, hUS, hyU⟩, hylt⟩

theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ IsUpperSet U ∧ ∀ x ∈ U, ∃ y ∈ U, y < x :=
  Iff.rfl

/-- Translation by a constant is a homeomorphism of `Space`. -/
def translateHomeomorph (c : Space) : Space ≃ₜ Space where
  toFun x := x + c
  invFun x := x - c
  left_inv x := add_sub_cancel_right x c
  right_inv x := sub_add_cancel x c
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff] at hU ⊢
    refine ⟨fun a b hab ha ↦ hU.1 (add_le_add_right hab c) ha, fun x hx ↦ ?_⟩
    obtain ⟨y, hyU, hylt⟩ := hU.2 (x + c) hx
    refine ⟨y - c, by simpa using hyU, ?_⟩
    have := add_lt_add_right hylt (-c)
    simpa [sub_eq_add_neg] using this
  continuous_invFun := by
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff] at hU ⊢
    refine ⟨fun a b hab ha ↦ ?_, fun x hx ↦ ?_⟩
    · exact hU.1 (by
        dsimp only
        rw [sub_eq_add_neg, sub_eq_add_neg]
        exact add_le_add_right hab (-c)) ha
    · obtain ⟨y, hyU, hylt⟩ := hU.2 (x - c) hx
      refine ⟨y + c, by simpa using hyU, ?_⟩
      have := add_lt_add_right hylt c
      simpa [sub_eq_add_neg] using this

/-- The space is homogeneous by translations, so every orbit is the whole space and hence open. -/
instance openOrbitsSpace : OpenOrbitsSpace Space := by
  constructor
  intro x
  have huniv : {y : Space | ∃ h : Space ≃ₜ Space, h x = y} = Set.univ := by
    ext y
    exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨translateHomeomorph (y - x), by
      change x + (y - x) = y
      abel⟩⟩
  rw [huniv]
  exact isOpen_univ

/-- Every sequence converges to any of its lower bounds, so `Space` is sequentially compact. -/
instance seqCompactSpace : SeqCompactSpace Space := by
  rw [seqCompactSpace_iff]
  intro u _
  obtain ⟨m, hm⟩ := exists_lower_bound u
  refine ⟨m, trivial, id, strictMono_id, ?_⟩
  rw [tendsto_nhds]
  intro U hU hmU
  exact Filter.Eventually.of_forall fun n ↦ hU.1 (le_of_lt (hm n)) hmU

/-- Every countable open cover of `Space` contains `Set.univ`, so `Space` is countably compact. -/
instance countablyCompactSpace : CountablyCompactSpace Space :=
  inferInstance

/-- The space is not compact. -/
theorem not_compactSpace : ¬ CompactSpace Space := by
  intro hc
  let V : OmegaOne → Set Space := fun α ↦ {g : Space | ∃ n : ℕ, -((n : ℤ) • unitVec α) ≤ g}
  have hopen : ∀ α, IsOpen (V α) := by
    intro α
    rw [isOpen_iff]
    refine ⟨fun a b hab ⟨n, hn⟩ ↦ ⟨n, hn.trans hab⟩, fun x ⟨n, hn⟩ ↦ ?_⟩
    refine ⟨-(((n + 1 : ℕ) : ℤ) • unitVec α), ⟨n + 1, le_rfl⟩, lt_of_lt_of_le ?_ hn⟩
    have hsub : -(((n + 1 : ℕ) : ℤ) • unitVec α) = -((n : ℤ) • unitVec α) - unitVec α := by
      push_cast
      rw [add_smul, one_smul]
      abel
    rw [hsub]
    exact sub_unitVec_lt _ α
  have hcov : (⋃ α : OmegaOne, V α) = Set.univ := by
    ext g
    simp only [mem_iUnion, mem_univ, iff_true]
    have hcnt : ((toFinsupp g).support : Set OmegaOne).Countable :=
      (toFinsupp g).support.countable_toSet
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hcnt
    obtain ⟨β, hβ⟩ := exists_gt γ
    refine ⟨β, 1, le_of_lt ?_⟩
    simpa using neg_unitVec_lt_of_support_lt fun α hα ↦ lt_of_le_of_lt (hγ hα) hβ
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V hopen (by rw [hcov])
  have hcnt : (s : Set OmegaOne).Countable := s.countable_toSet
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hcnt
  obtain ⟨β, hβ⟩ := exists_gt γ
  have hmem : -unitVec β ∈ ⋃ α ∈ s, V α := hs (mem_univ _)
  simp only [mem_iUnion, exists_prop] at hmem
  rcases hmem with ⟨α, hαs, n, hn⟩
  have hαlt : α < β := lt_of_le_of_lt (hγ hαs) hβ
  have hlt : -unitVec β < -((n : ℤ) • unitVec α) := by
    refine ⟨β, ?_, fun δ hδ ↦ ?_⟩
    · change -(Finsupp.single β (1 : ℤ) β) < -((n : ℤ) * Finsupp.single α (1 : ℤ) β)
      simp [ne_of_gt hαlt]
    · change -(Finsupp.single β (1 : ℤ) δ) = -((n : ℤ) * Finsupp.single α (1 : ℤ) δ)
      simp [ne_of_gt hδ, ne_of_gt (hαlt.trans hδ)]
  exact not_lt_of_ge hn hlt

/-- The space is not `R₀`, as `0 ∈ closure {e_1}` while `e_1` has an open neighbourhood
omitting `0`. -/
theorem not_r0Space : ¬ R0Space Space := by
  intro hr0
  let α₀ : OmegaOne := ⊥
  obtain ⟨α₁, hα₁⟩ := exists_gt α₀
  let e₀ : Space := unitVec α₀
  let e₁ : Space := unitVec α₁
  have hspec : Specializes e₁ (0 : Space) := by
    rw [specializes_iff_forall_open]
    intro U hU h0U
    exact hU.1 (le_of_lt (zero_lt_unitVec α₁)) h0U
  have hspec_symm : Specializes (0 : Space) e₁ := hspec.symm
  let U : Set Space := {g : Space | ∃ n : ℕ, e₁ - (n : ℤ) • e₀ ≤ g}
  have hUopen : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨fun a b hab ⟨n, hn⟩ ↦ ⟨n, hn.trans hab⟩, fun x ⟨n, hn⟩ ↦ ?_⟩
    refine ⟨e₁ - ((n + 1 : ℕ) : ℤ) • e₀, ⟨n + 1, le_rfl⟩, lt_of_lt_of_le ?_ hn⟩
    have hsub : e₁ - ((n + 1 : ℕ) : ℤ) • e₀ = (e₁ - (n : ℤ) • e₀) - e₀ := by
      push_cast
      rw [add_smul, one_smul]
      abel
    rw [hsub]
    exact sub_unitVec_lt _ α₀
  have he₁U : e₁ ∈ U := ⟨0, by simp⟩
  have h0U : (0 : Space) ∈ U := (specializes_iff_forall_open.mp hspec_symm) U hUopen he₁U
  rcases h0U with ⟨n, hn⟩
  have hpos : (0 : Space) < e₁ - (n : ℤ) • e₀ := by
    refine ⟨α₁, ?_, fun δ hδ ↦ ?_⟩
    · change (0 : ℤ) < Finsupp.single α₁ (1 : ℤ) α₁ - (n : ℤ) * Finsupp.single α₀ (1 : ℤ) α₁
      simp [ne_of_gt hα₁]
    · change (0 : ℤ) = Finsupp.single α₁ (1 : ℤ) δ - (n : ℤ) * Finsupp.single α₀ (1 : ℤ) δ
      simp [ne_of_gt hδ, ne_of_gt (hα₁.trans hδ)]
  exact not_lt_of_ge hn hpos

end TopologyByExample.SatW2UpperLexSum
