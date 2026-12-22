/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Baire.Lemmas

/-!
# An increasing union of Euclidean spaces with small closed sets

Let `X` be the union of the spaces `ℝⁿ`, and let the closed sets be `X` and the closed subsets of
the spaces `ℝⁿ`.

* A finite union of proper closed sets is proper, so the space is hyperconnected.
* It is the union of the nowhere dense closed sets `ℝⁿ`, so it is not a Baire space.
* Two points of an open set are joined by a parabola in the plane through a new coordinate
  direction. The parabola avoids the closed complement of the open set and is an arc.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.ArcUnionNonBaire

/-- The real sequences whose terms vanish from some index on. -/
@[ext]
structure Space where
  /-- The terms of the sequence. -/
  val : ℕ → ℝ
  /-- The terms vanish from some index on. -/
  property : ∃ n, ∀ i, n ≤ i → val i = 0

/-- The sequences vanishing from the index `n` on. -/
def level (n : ℕ) : Set Space := {x | ∀ i, n ≤ i → x.val i = 0}

theorem level_mono {m n : ℕ} (h : m ≤ n) : level m ⊆ level n := fun _ hx i hi ↦ hx i (h.trans hi)

/-- Nonempty open sets are the traces of open sets of the product whose complement lies in one of
the levels. -/
instance : TopologicalSpace Space where
  IsOpen W := W = ∅ ∨ (∃ V : Set (ℕ → ℝ), IsOpen V ∧ Space.val ⁻¹' V = W) ∧ ∃ n, Wᶜ ⊆ level n
  isOpen_univ := Or.inr ⟨⟨univ, isOpen_univ, rfl⟩, 0, by simp⟩
  isOpen_inter := by
    rintro A B (rfl | ⟨⟨V, hV, rfl⟩, n, hn⟩) (rfl | ⟨⟨V', hV', rfl⟩, m, hm⟩)
    · exact Or.inl (inter_self _)
    · exact Or.inl (empty_inter _)
    · exact Or.inl (inter_empty _)
    · refine Or.inr ⟨⟨V ∩ V', hV.inter hV', rfl⟩, max n m, ?_⟩
      rw [compl_inter]
      exact union_subset (hn.trans (level_mono (le_max_left _ _)))
        (hm.trans (level_mono (le_max_right _ _)))
  isOpen_sUnion S hS := by
    by_cases h : ∃ W ∈ S, W ≠ ∅
    · obtain ⟨W, hW, hne⟩ := h
      obtain ⟨-, n, hn⟩ := (hS W hW).resolve_left hne
      refine Or.inr ⟨?_, n, (compl_subset_compl.mpr (subset_sUnion_of_mem hW)).trans hn⟩
      have h (A : S) : ∃ V : Set (ℕ → ℝ), IsOpen V ∧ Space.val ⁻¹' V = A.val := by
        rcases hS A A.property with h | h
        · exact ⟨∅, isOpen_empty, h.symm⟩
        · exact h.1
      choose V hV hVS using h
      refine ⟨⋃ A, V A, isOpen_iUnion hV, ?_⟩
      rw [preimage_iUnion, sUnion_eq_iUnion]
      exact iUnion_congr hVS
    · push Not at h
      exact Or.inl (sUnion_eq_empty.mpr h)

theorem isOpen_iff {W : Set Space} : IsOpen W ↔ W = ∅ ∨
    (∃ V : Set (ℕ → ℝ), IsOpen V ∧ Space.val ⁻¹' V = W) ∧ ∃ n, Wᶜ ⊆ level n := Iff.rfl

/-- The point with a single nonzero term, equal to one. -/
def unit (n : ℕ) : Space :=
  ⟨Pi.single n 1, n + 1, fun i hi ↦ Pi.single_eq_of_ne (by omega) 1⟩

theorem unit_notMem (n : ℕ) : unit n ∉ level n := fun h ↦ by
  have := h n le_rfl
  simp [unit] at this

instance : PreirreducibleSpace Space := by
  refine ⟨fun A B hA hB hA' hB' ↦ ?_⟩
  rw [univ_inter] at hA' hB' ⊢
  obtain ⟨-, n, hn⟩ := (isOpen_iff.mp hA).resolve_left hA'.ne_empty
  obtain ⟨-, m, hm⟩ := (isOpen_iff.mp hB).resolve_left hB'.ne_empty
  refine ⟨unit (max n m), ?_, ?_⟩
  · by_contra h
    exact unit_notMem _ (level_mono (le_max_left n m) (hn h))
  · by_contra h
    exact unit_notMem _ (level_mono (le_max_right n m) (hm h))

theorem isOpen_compl_level (n : ℕ) : IsOpen (level n)ᶜ := by
  refine isOpen_iff.mpr (Or.inr ⟨⟨{x : ℕ → ℝ | ∀ i, n ≤ i → x i = 0}ᶜ, ?_, rfl⟩, n,
    (compl_compl _).subset⟩)
  rw [isOpen_compl_iff]
  have h : {x : ℕ → ℝ | ∀ i, n ≤ i → x i = 0} = ⋂ i, ⋂ (_ : n ≤ i), {x | x i = 0} := by
    ext x; simp
  rw [h]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const

theorem not_baireSpace : ¬ BaireSpace Space := by
  intro _
  have hd := dense_iInter_of_isOpen_nat isOpen_compl_level fun n ↦
    (isOpen_compl_level n).dense ⟨unit n, unit_notMem n⟩
  have : Nonempty Space := ⟨unit 0⟩
  obtain ⟨x, hx⟩ := hd.nonempty
  obtain ⟨n, hn⟩ := x.property
  exact mem_iInter.mp hx n hn

/-- The parabola through two points in a coordinate direction. -/
def curve (x y : Space) (m : ℕ) (t : I) : Space :=
  ⟨fun i ↦ (1 - t.val) * x.val i + t.val * y.val i + if i = m then t.val * (1 - t.val) else 0, by
    obtain ⟨a, ha⟩ := x.property
    obtain ⟨b, hb⟩ := y.property
    refine ⟨max (max a b) (m + 1), fun i hi ↦ ?_⟩
    have h : i ≠ m := by omega
    simp [ha i (by omega), hb i (by omega), h]⟩

theorem continuous_curve_val (x y : Space) (m : ℕ) :
    Continuous fun t ↦ (curve x y m t).val := by
  refine continuous_pi fun i ↦ ?_
  by_cases h : i = m <;> simp only [curve, h, ite_true, ite_false, add_zero] <;> fun_prop

/-- The parabola through distinct points is an arc. -/
theorem isClosedEmbedding_curve {x y : Space} (hxy : x ≠ y) {m : ℕ} (hx : x ∈ level m)
    (hy : y ∈ level m) : IsClosedEmbedding (curve x y m) := by
  refine .of_continuous_injective_isClosedMap ?_ ?_ ?_
  · refine continuous_def.mpr fun W hW ↦ ?_
    rcases isOpen_iff.mp hW with rfl | ⟨⟨V, hV, rfl⟩, -⟩
    · exact isOpen_empty
    · exact hV.preimage (continuous_curve_val x y m)
  · obtain ⟨i, hi⟩ := Function.ne_iff.mp fun h : x.val = y.val ↦ hxy (Space.ext h)
    have him : i < m := by
      by_contra h
      exact hi ((hx i (not_lt.mp h)).trans (hy i (not_lt.mp h)).symm)
    intro s t hst
    have h : (curve x y m s).val i = (curve x y m t).val i :=
      congrArg (fun z : Space ↦ z.val i) hst
    simp only [curve, him.ne, ite_false, add_zero] at h
    have h' : (s.val - t.val) * (y.val i - x.val i) = 0 := by linear_combination h
    exact Subtype.ext (sub_eq_zero.mp ((mul_eq_zero.mp h').resolve_right
      (sub_ne_zero.mpr (Ne.symm hi))))
  · intro C hC
    refine isOpen_compl_iff.mp (isOpen_iff.mpr (Or.inr ⟨?_, m + 1, ?_⟩))
    · refine ⟨((fun t ↦ (curve x y m t).val) '' C)ᶜ,
        (hC.isCompact.image (continuous_curve_val x y m)).isClosed.isOpen_compl, ?_⟩
      ext z
      refine not_congr (exists_congr fun t ↦ and_congr_right fun _ ↦ ?_)
      exact Space.ext_iff.symm
    · rw [compl_compl]
      rintro _ ⟨t, -, rfl⟩ i hi
      simp only [curve]
      have h : i ≠ m := by omega
      simp [hx i (by omega), hy i (by omega), h]

theorem curve_notMem_level {x y : Space} {m : ℕ} (hx : x ∈ level m) (hy : y ∈ level m) {t : I}
    (h₀ : t ≠ 0) (h₁ : t ≠ 1) : curve x y m t ∉ level m := by
  intro h
  have h := h m le_rfl
  simp only [curve, hx m le_rfl, hy m le_rfl, ite_true, mul_zero, zero_add] at h
  rcases mul_eq_zero.mp h with h | h
  · exact h₀ (Subtype.ext h)
  · exact h₁ (Subtype.ext (sub_eq_zero.mp h).symm)

/-- Every open set is arc connected. -/
theorem arcConnectedSpace {W : Set Space} (hW : IsOpen W) : ArcConnectedSpace W := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨-, n, hn⟩ := (isOpen_iff.mp hW).resolve_left (ne_empty_iff_nonempty.mpr ⟨_, x.property⟩)
  obtain ⟨a, ha⟩ := x.val.property
  obtain ⟨b, hb⟩ := y.val.property
  let m := max n (max a b)
  have hx : x.val ∈ level m := fun i hi ↦ ha i (by simp only [m] at hi; omega)
  have hy : y.val ∈ level m := fun i hi ↦ hb i (by simp only [m] at hi; omega)
  have h₀ : curve x.val y.val m 0 = x.val := Space.ext (funext fun i ↦ by simp [curve])
  have h₁ : curve x.val y.val m 1 = y.val := Space.ext (funext fun i ↦ by simp [curve])
  have hmem (t : I) : curve x.val y.val m t ∈ W := by
    by_cases ht₀ : t = 0
    · rw [ht₀, h₀]; exact x.property
    by_cases ht₁ : t = 1
    · rw [ht₁, h₁]; exact y.property
    by_contra h
    exact curve_notMem_level hx hy ht₀ ht₁ (level_mono (le_max_left _ _) (hn h))
  have he := (isClosedEmbedding_curve (fun h ↦ hxy (Subtype.ext h)) hx hy).isEmbedding
  exact ⟨⟨⟨fun t ↦ ⟨_, hmem t⟩, he.continuous.subtype_mk _⟩, Subtype.ext h₀, Subtype.ext h₁⟩,
    he.codRestrict W hmem⟩

instance : LocallyArcConnectedSpace Space :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, arcConnectedSpace hU⟩⟩

/-- A hyperconnected, extremally disconnected, locally arc connected space need not be a Baire
space. -/
theorem exists_hyperconnected_locallyArcConnected_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), PreirreducibleSpace X ∧ ExtremallyDisconnected X ∧
      LocallyArcConnectedSpace X ∧ ¬ BaireSpace X :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.ArcUnionNonBaire
