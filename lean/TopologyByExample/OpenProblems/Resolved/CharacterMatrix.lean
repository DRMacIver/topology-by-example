/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GenericCharacters
public import TopologyByExample.OpenProblems.Resolved.GraphSubgroups
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A matrix of characters with many cluster points

Let `I` be a well-ordered set whose proper initial segments have size at most `ℵ₁`, and let
`u α : J → ℤ^(I)`, `α ∈ I`, be functions on a directed set `J` of size at most `ℵ₁`. Under
Martin's axiom for `ℵ₁` dense sets there are characters `χ η`, `η ∈ I`, of the free abelian group
on `I` such that for each `α` for which `u α` only uses basis elements below `α` and leaves every
point, the basis element `α` is a cluster point of `u α` in the topology given by the characters.
The entries of the matrix `(χ η β)` with `β < η` are chosen generically at stage `η`; those with
`η ≤ β` are chosen at stage `β`, as a cluster point in the compact power of the circle.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CharacterMatrix

open GenericCharacters

variable {I J : Type} [LinearOrder I]

/-- The matrix coded by a sequence of pairs of a row and a column. -/
def entry (M : I → (I → UnitAddCircle) × (I → UnitAddCircle)) (η β : I) : UnitAddCircle :=
  if β < η then (M η).1 β else (M β).2 η

/-- The character given by a row of the matrix. -/
def chi (M : I → (I → UnitAddCircle) × (I → UnitAddCircle)) (η : I) (g : I →₀ ℤ) :
    UnitAddCircle := ev (entry M η) g

/-- The characters with indices in `F` take almost the same value at `g` and at the basis
element `α`. -/
def Near (M : I → (I → UnitAddCircle) × (I → UnitAddCircle)) (F : Finset I) (n : ℕ)
    (g : I →₀ ℤ) (α : I) : Prop := ∀ η ∈ F, ‖chi M η g - entry M η α‖ < 1 / ((n : ℝ) + 1)

variable {M M' : I → (I → UnitAddCircle) × (I → UnitAddCircle)}

theorem entry_congr {ξ η β : I} (h : ∀ i ≤ ξ, M i = M' i) (hη : η ≤ ξ) (hβ : β ≤ ξ) :
    entry M η β = entry M' η β := by
  unfold entry
  rw [h η hη, h β hβ]

theorem chi_congr {ξ η : I} (h : ∀ i ≤ ξ, M i = M' i) (hη : η ≤ ξ) {g : I →₀ ℤ}
    (hg : ∀ β, ξ < β → g β = 0) : chi M η g = chi M' η g :=
  ev_congr fun β hβ ↦ entry_congr h hη (not_lt.1 fun h' ↦ hβ (hg β h'))

theorem near_congr {ξ α : I} (h : ∀ i ≤ ξ, M i = M' i) {F : Finset I} (hF : ∀ η ∈ F, η ≤ ξ) {n : ℕ}
    {g : I →₀ ℤ} (hg : ∀ β, ξ < β → g β = 0) (hα : α ≤ ξ) : Near M F n g α ↔ Near M' F n g α :=
  forall₂_congr fun η hη ↦ by rw [chi_congr h (hF η hη) hg, entry_congr h (hF η hη) hα]

variable [Preorder J]

/-- The function number `α` uses only earlier basis elements and leaves every point. -/
def Valid (u : I → J → I →₀ ℤ) (α : I) : Prop :=
  (∀ j β, α ≤ β → u α j β = 0) ∧ ∀ a, ∀ᶠ j in atTop, u α j ≠ a

/-- The requirements at stage `ξ`. -/
structure Good (u : I → J → I →₀ ℤ) (g : I → I →₀ ℤ) (ξ : I)
    (M : I → (I → UnitAddCircle) × (I → UnitAddCircle)) : Prop where
  col : Valid u ξ → ∀ F : Finset I, (∀ η ∈ F, η ≤ ξ) → ∀ n : ℕ,
    ∃ᶠ j in atTop, Near M F n (u ξ j) ξ
  row : ∀ α < ξ, Valid u α → ∀ F : Finset I, (∀ η ∈ F, η < ξ) → ∀ n : ℕ,
    ∃ᶠ j in atTop, Near M F n (u α j) α ∧
      ‖chi M ξ (u α j) - entry M ξ α‖ < 1 / ((n : ℝ) + 1)
  sep : (∀ β, ξ ≤ β → g ξ β = 0) → g ξ ≠ 0 → chi M ξ (g ξ) ≠ 0

variable {u : I → J → I →₀ ℤ} {g : I → I →₀ ℤ}

theorem Good.congr {ξ : I} (h : ∀ i ≤ ξ, M i = M' i) (hM : Good u g ξ M) : Good u g ξ M' := by
  refine ⟨fun hv F hF n ↦ (hM.col hv F hF n).mono fun j hj ↦ ?_, fun α hα hv F hF n ↦
    (hM.row α hα hv F hF n).mono fun j hj ↦ ?_, fun hb h0 ↦ ?_⟩
  · exact (near_congr h hF (fun β hβ ↦ hv.1 j β hβ.le) le_rfl).1 hj
  · have hb : ∀ β, ξ < β → u α j β = 0 := fun β hβ ↦ hv.1 j β (hα.trans hβ).le
    rw [← chi_congr h le_rfl hb, ← entry_congr h le_rfl hα.le]
    exact ⟨(near_congr h (fun η hη ↦ (hF η hη).le) hb hα.le).1 hj.1, hj.2⟩
  · rw [← chi_congr h le_rfl fun β hβ ↦ hb β hβ.le]
    exact hM.sep hb h0

theorem frequently_near {α : I} (hv : Valid u α) (F : Finset I) (hα : Good u g α M)
    (hF : ∀ η ∈ F, Good u g η M) (n : ℕ) : ∃ᶠ j in atTop, Near M F n (u α j) α := by
  classical
  by_cases h : ∀ η ∈ F, η ≤ α
  · exact hα.col hv F h n
  · push Not at h
    obtain ⟨η₀, hη₀, hlt⟩ := h
    have hm := F.max'_mem ⟨η₀, hη₀⟩
    have hαm := hlt.trans_le (F.le_max' η₀ hη₀)
    refine ((hF _ hm).row α hαm hv (F.erase (F.max' ⟨η₀, hη₀⟩)) (fun η hη ↦ ?_) n).mono
      fun j hj η hη ↦ ?_
    · exact lt_of_le_of_ne (F.le_max' η (Finset.mem_of_mem_erase hη)) (Finset.ne_of_mem_erase hη)
    · by_cases he : η = F.max' ⟨η₀, hη₀⟩
      · rw [he]; exact hj.2
      · exact hj.1 η (Finset.mem_erase.2 ⟨he, hη⟩)

variable [IsDirectedOrder J] [Nonempty J]

/-- The step of the recursion. -/
theorem exists_good (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hI : ∀ i : I, #(Iio i) ≤ ℵ₁)
    (hJ : #J ≤ ℵ₁) (ξ : I) (hM : ∀ i < ξ, Good u g i M) :
    ∃ X, Good u g ξ (Function.update M ξ X) := by
  classical
  let T : Type := {α : Iio ξ // Valid u α.val} × Finset (Iio ξ) × ℕ × J
  have h01 : (ℵ₀ : Cardinal.{0}) ≤ ℵ₁ := aleph0_lt_aleph_one.le
  have hT : #T ≤ (ℵ₁ : Cardinal.{0}) := by
    have h1 : #{α : Iio ξ // Valid u α.val} ≤ (ℵ₁ : Cardinal.{0}) :=
      (mk_subtype_le _).trans (hI ξ)
    have h2 : #(Finset (Iio ξ)) ≤ (ℵ₁ : Cardinal.{0}) := by
      rcases finite_or_infinite (Iio ξ) with h | h
      · exact mk_le_aleph0.trans h01
      · rw [mk_finset_of_infinite]; exact hI ξ
    have h3 : #ℕ ≤ (ℵ₁ : Cardinal.{0}) := mk_nat.trans_le h01
    simp only [T, mk_prod, lift_id]
    exact mul_le_of_le h01 h1 (mul_le_of_le h01 h2 (mul_le_of_le h01 h3 hJ))
  let emb : Finset (Iio ξ) → Finset I := fun F ↦ F.map (Function.Embedding.subtype _)
  have hemb (F : Finset (Iio ξ)) : ∀ η ∈ emb F, η < ξ := fun η hη ↦ by
    obtain ⟨a, -, rfl⟩ := Finset.mem_map.1 hη
    exact a.property
  let Y : T → Set (I →₀ ℤ) := fun t ↦
    {a | ∃ i, t.2.2.2 ≤ i ∧ Near M (emb t.2.1) t.2.2.1 (u t.1.val i) t.1.val ∧ u t.1.val i = a}
  obtain ⟨r, hr, hrs⟩ := exists_generic h01 hMA hT Y (fun t ↦ t.1.val)
    (fun t ↦ 1 / ((t.2.2.1 : ℝ) + 1)) (by
      rintro ⟨⟨α, hv⟩, F, n, j⟩ hfin
      have h1 := frequently_near hv (emb F) (hM _ α.property)
        (fun η hη ↦ hM η (hemb F η hη)) n
      have h2 : ∀ᶠ i in atTop, ∀ a ∈ Y (⟨α, hv⟩, F, n, j), u α i ≠ a :=
        (eventually_all_finite hfin).2 fun a _ ↦ hv.2 a
      obtain ⟨i, h3, h4, h5⟩ := (h1.and_eventually (h2.and (eventually_ge_atTop j))).exists
      exact h4 _ ⟨i, h5, h3, rfl⟩ rfl)
    (by
      rintro ⟨⟨α, hv⟩, F, n, j⟩ _ ⟨i, -, -, rfl⟩
      exact hv.1 i α le_rfl)
    (fun t ↦ by positivity) (g ξ)
  let M₁ := Function.update M ξ (r, 0)
  let v : J → I → UnitAddCircle := fun j η ↦ chi M₁ η (u ξ j)
  obtain ⟨y, hy⟩ := exists_clusterPt_of_compactSpace (map v atTop)
  let M₂ := Function.update M ξ (r, y)
  have hne {i : I} (hi : i < ξ) (X) : Function.update M ξ X i = M i :=
    Function.update_of_ne hi.ne _ _
  have e1 {η β : I} (hη : η ≤ ξ) (hβ : β < ξ) : entry M₁ η β = entry M₂ η β := by
    unfold entry
    rcases hη.eq_or_lt with rfl | h
    · rw [ite_eq_left hβ, ite_eq_left hβ]; simp [M₁, M₂]
    · simp only [M₁, M₂, hne h, hne hβ]
  have e2 {η : I} (hη : η ≤ ξ) : entry M₂ η ξ = y η := by
    unfold entry
    rw [ite_eq_right hη.not_gt]; simp [M₂]
  have e3 {β : I} (hβ : β < ξ) : entry M₂ ξ β = r β := by
    unfold entry
    rw [ite_eq_left hβ]; simp [M₂]
  have e4 {η : I} (hη : η ≤ ξ) {a : I →₀ ℤ} (ha : ∀ β, ξ ≤ β → a β = 0) :
      chi M₁ η a = chi M₂ η a :=
    ev_congr fun β hβ ↦ e1 hη (not_le.1 fun h ↦ hβ (ha β h))
  have e5 {a : I →₀ ℤ} (ha : ∀ β, ξ ≤ β → a β = 0) : chi M₂ ξ a = ev r a :=
    ev_congr fun β hβ ↦ e3 (not_le.1 fun h ↦ hβ (ha β h))
  refine ⟨(r, y), fun hv F hF n ↦ ?_, fun α hα hv F hF n ↦ ?_, fun hb h0 ↦ ?_⟩
  · have hnh : {z : I → UnitAddCircle | ∀ η ∈ F, ‖z η - y η‖ < 1 / ((n : ℝ) + 1)} ∈ 𝓝 y := by
      have : {z : I → UnitAddCircle | ∀ η ∈ F, ‖z η - y η‖ < 1 / ((n : ℝ) + 1)} =
          ⋂ η ∈ F, {z | ‖z η - y η‖ < 1 / ((n : ℝ) + 1)} := by ext z; simp
      rw [this]
      refine (Filter.biInter_finset_mem F).2 fun η _ ↦ IsOpen.mem_nhds
        (isOpen_lt ((continuous_apply η).sub continuous_const).norm continuous_const) ?_
      simp only [mem_ofPred_eq, sub_self, norm_zero]
      positivity
    refine (mapClusterPt_iff_frequently.1 hy _ hnh).mono fun j hj η hη ↦ ?_
    have := hj η hη
    change ‖chi M₂ η (u ξ j) - entry M₂ η ξ‖ < _
    rw [← e4 (hF η hη) (hv.1 j), e2 (hF η hη)]
    exact this
  · refine frequently_atTop.2 fun j ↦ ?_
    let F' : Finset (Iio ξ) := F.subtype (· ∈ Iio ξ)
    obtain ⟨_, ⟨i, hji, hnear, rfl⟩, hi⟩ := hr (⟨⟨α, hα⟩, hv⟩, F', n, j)
    have hb : ∀ β, ξ ≤ β → u α i β = 0 := fun β hβ ↦ hv.1 i β (hα.le.trans hβ)
    refine ⟨i, hji, fun η hη ↦ ?_, ?_⟩
    · have h1 := hnear η (Finset.mem_map.2 ⟨⟨η, hF η hη⟩, Finset.mem_subtype.2 hη, rfl⟩)
      have hηξ := hF η hη
      have h2 : chi M₂ η (u α i) = chi M η (u α i) := by
        refine ev_congr fun β hβ ↦ ?_
        have hβ' : β < ξ := not_le.1 fun h ↦ hβ (hb β h)
        unfold entry
        simp only [M₂, hne hηξ, hne hβ']
      have h3 : entry M₂ η α = entry M η α := by
        unfold entry
        simp only [M₂, hne hηξ, hne hα]
      change ‖chi M₂ η (u α i) - entry M₂ η α‖ < _
      rw [h2, h3]
      exact h1
    · change ‖chi M₂ ξ (u α i) - entry M₂ ξ α‖ < _
      rw [e5 hb, e3 hα]
      exact hi
  · change chi M₂ ξ (g ξ) ≠ 0
    rw [e5 hb]
    exact hrs h0

/-- **The matrix.** -/
theorem exists_matrix [WellFoundedLT I] (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (hI : ∀ i : I, #(Iio i) ≤ ℵ₁) (hJ : #J ≤ ℵ₁) (u : I → J → I →₀ ℤ) (g : I → I →₀ ℤ) :
    ∃ M : I → (I → UnitAddCircle) × (I → UnitAddCircle),
      (∀ α, Valid u α → ∀ (F : Finset I) (n : ℕ), ∃ᶠ j in atTop, Near M F n (u α j) α) ∧
      ∀ ξ, (∀ β, ξ ≤ β → g ξ β = 0) → g ξ ≠ 0 → chi M ξ (g ξ) ≠ 0 := by
  classical
  obtain ⟨M, hM⟩ := GraphSubgroups.exists_recursion
    (fun ξ M X ↦ Good u g ξ (Function.update M ξ X))
    (fun ξ M M' X h hX ↦ hX.congr fun i hi ↦ by
      rcases hi.eq_or_lt with rfl | hi
      · simp
      · rw [Function.update_of_ne hi.ne, Function.update_of_ne hi.ne, h i hi])
    fun ξ M hM ↦ exists_good hMA hI hJ ξ fun i hi ↦ by simpa using hM i hi
  have hM' : ∀ ξ, Good u g ξ M := fun ξ ↦ by simpa using hM ξ
  exact ⟨M, fun α hv F n ↦ frequently_near hv F (hM' α) (fun η _ ↦ hM' η) n,
    fun ξ ↦ (hM' ξ).sep⟩

end TopologyByExample.OpenProblems.Resolved.CharacterMatrix
