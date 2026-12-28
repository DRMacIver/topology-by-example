/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SparseTwin006
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.Baire.BaireMeasurable
import TopologyByExample.Theorems.BaireSouslin
import TopologyByExample.Theorems.Consolidated.GeneralLayer029

/-!
# Splitting the members of an analytic filter

An upward closed family of sets of natural numbers, any two members of which have infinite
intersection, is meagre if it has the Baire property. The members of a meagre upward closed family
meet almost all intervals of a suitable interval partition, so that they are all split by one set of
natural numbers. This is a classical theorem of Jalali-Naini and Talagrand. It follows that every
countable Borel omega-cover of a Polish space is the disjoint union of two omega-covers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.AnalyticSplitting

/-- The homeomorphism of the Cantor space that changes all coordinates from `n` on. -/
def flip (n : ℕ) : (ℕ → Bool) ≃ₜ (ℕ → Bool) where
  toFun v i := if i < n then v i else !v i
  invFun v i := if i < n then v i else !v i
  left_inv v := by
    ext i
    by_cases h : i < n <;> simp [h]
  right_inv v := by
    ext i
    by_cases h : i < n <;> simp [h]
  continuous_toFun := continuous_pi fun i ↦ by
    by_cases h : i < n
    · simpa [h] using continuous_apply i
    · simp only [h, ite_false]
      exact continuous_of_discreteTopology.comp (continuous_apply i)
  continuous_invFun := continuous_pi fun i ↦ by
    by_cases h : i < n
    · simpa [h] using continuous_apply i
    · simp only [h, ite_false]
      exact continuous_of_discreteTopology.comp (continuous_apply i)

theorem flip_apply (n : ℕ) (v : ℕ → Bool) (i : ℕ) :
    flip n v i = if i < n then v i else !v i := rfl

/-- A family with the Baire property any two members of which have infinite intersection is
meagre. -/
theorem isMeagre_of_infinite_inter {F : Set (ℕ → Bool)} (hF : BaireMeasurableSet F)
    (hinf : ∀ a ∈ F, ∀ b ∈ F, {n | a n = true ∧ b n = true}.Infinite) : IsMeagre F := by
  obtain ⟨u, hu, hFu⟩ := hF.residualEq_isOpen
  rcases u.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · filter_upwards [hFu] with v hv hvF
    exact hv.mp hvF
  exfalso
  obtain ⟨_, ⟨y, n, rfl⟩, hxy, hyu⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hx hu
  have hE : {v | v ∈ F ↔ v ∈ u} ∈ residual (ℕ → Bool) := by
    filter_upwards [hFu] with v hv
    exact hv
  have hE' : flip n ⁻¹' {v | v ∈ F ↔ v ∈ u} ∈ residual (ℕ → Bool) :=
    tendsto_residual_of_isOpenMap (flip n).continuous (flip n).isOpenMap hE
  obtain ⟨v, hv, hv1, hv2⟩ := (dense_of_mem_residual (inter_mem hE hE')).inter_open_nonempty _
    (PiNat.isOpen_cylinder (fun _ ↦ Bool) y n) ⟨x, hxy⟩
  have hv' : flip n v ∈ PiNat.cylinder y n := by
    rw [PiNat.mem_cylinder_iff] at hv ⊢
    intro i hi
    rw [flip_apply, ite_eq_left hi, hv i hi]
  refine hinf v (hv1.mpr (hyu hv)) _ (hv2.mpr (hyu hv')) ((finite_Iio n).subset fun i hi ↦ ?_)
  by_contra hn
  have h2 := hi.2
  rw [flip_apply, ite_eq_right (show ¬i < n from hn), hi.1] at h2
  exact absurd h2 (by decide)

/-- The members of an upward closed family with the Baire property, any two members of which have
infinite intersection, meet almost all intervals of one interval partition. -/
theorem exists_intervals {F : Set (ℕ → Bool)} (hF : BaireMeasurableSet F)
    (hup : ∀ a ∈ F, ∀ b : ℕ → Bool, (∀ n, a n = true → b n = true) → b ∈ F)
    (hinf : ∀ a ∈ F, ∀ b ∈ F, {n | a n = true ∧ b n = true}.Infinite) :
    ∃ s : ℕ → ℕ, StrictMono s ∧
      ∀ a ∈ F, ∀ᶠ k in atTop, ∃ i, s k ≤ i ∧ i < s (k + 1) ∧ a i = true := by
  classical
  obtain ⟨s, hs, -, q, hq⟩ := OpenProblems.Solutions.TbeOp1756.exists_B_of_isMeagre
    (isMeagre_of_infinite_inter hF hinf)
  refine ⟨s, hs, fun a ha ↦ ?_⟩
  let b (i : ℕ) : Bool :=
    if ∃ k, (∀ j, s k ≤ j → j < s (k + 1) → a j ≠ true) ∧ s k ≤ i ∧ i < s (k + 1) then q i
    else a i
  have hb : b ∈ F := hup a ha b fun i hi ↦ by
    have : ¬∃ k, (∀ j, s k ≤ j → j < s (k + 1) → a j ≠ true) ∧ s k ≤ i ∧ i < s (k + 1) :=
      fun ⟨k, hk, h1, h2⟩ ↦ hk i h1 h2 hi
    simp only [b, ite_eq_right this, hi]
  filter_upwards [hq hb] with k ⟨i, h1, h2, hi⟩
  by_contra! hk
  exact hi (ite_eq_left ⟨k, hk, h1, h2⟩)

/-- Two intervals of an interval partition with a common element are equal. -/
theorem interval_unique {s : ℕ → ℕ} (hs : StrictMono s) {i k l : ℕ} (h1 : s k ≤ i)
    (h2 : i < s (k + 1)) (h3 : s l ≤ i) (h4 : i < s (l + 1)) : k = l := by
  have h5 := hs.lt_iff_lt.mp (h1.trans_lt h4)
  have h6 := hs.lt_iff_lt.mp (h3.trans_lt h2)
  omega

/-- The union of the intervals with even index splits every set that meets almost all
intervals. -/
theorem split_of_intervals {s : ℕ → ℕ} (hs : StrictMono s) {A : Set ℕ}
    (hA : ∀ᶠ k in atTop, ∃ i, s k ≤ i ∧ i < s (k + 1) ∧ i ∈ A) :
    {i | (∃ k, s (2 * k) ≤ i ∧ i < s (2 * k + 1)) ∧ i ∈ A}.Infinite ∧
      {i | (¬∃ k, s (2 * k) ≤ i ∧ i < s (2 * k + 1)) ∧ i ∈ A}.Infinite := by
  obtain ⟨K, hK⟩ := eventually_atTop.mp hA
  constructor
  · refine infinite_of_not_bddAbove fun ⟨M, hM⟩ ↦ ?_
    obtain ⟨i, h1, h2, hi⟩ := hK (2 * (K + (M + 1))) (by omega)
    have h3 := hM (show i ∈ _ from ⟨⟨_, h1, h2⟩, hi⟩)
    have h4 : 2 * (K + (M + 1)) ≤ i := (hs.id_le _).trans h1
    omega
  · refine infinite_of_not_bddAbove fun ⟨M, hM⟩ ↦ ?_
    obtain ⟨i, h1, h2, hi⟩ := hK (2 * (K + (M + 1)) + 1) (by omega)
    have h3 := hM (show i ∈ _ from ⟨fun ⟨k, h3, h4⟩ ↦ by
      have := interval_unique hs h1 h2 h3 h4
      omega, hi⟩)
    have h4 : 2 * (K + (M + 1)) + 1 ≤ i := (hs.id_le _).trans h1
    omega

open SelectionPrinciples

/-- An omega-family of proper sets is an omega-cover. -/
theorem isOmegaCover_of {X : Type} {𝒰 : Set (Set X)} (hu : univ ∉ 𝒰)
    (h : ∀ F : Finset X, ∃ U ∈ 𝒰, (↑F : Set X) ⊆ U) : IsOmegaCover 𝒰 := by
  refine ⟨⟨?_, fun x ↦ ?_, hu⟩, h⟩
  · obtain ⟨U, hU, -⟩ := h ∅
    exact ⟨U, hU⟩
  · obtain ⟨U, hU, hx⟩ := h {x}
    exact ⟨U, hU, hx (by simp)⟩

/-- For a countable omega-cover of a Polish space by Borel sets there are an enumeration without
repetitions and an interval partition such that every finite set lies in a member with index in
almost every interval. -/
theorem intervals_of_polish {X : Type} [TopologicalSpace X] [PolishSpace X] [MeasurableSpace X]
    [BorelSpace X] {𝒰 : Set (Set X)} (h : IsOmegaCover 𝒰) (hc : 𝒰.Countable)
    (hb : ∀ U ∈ 𝒰, MeasurableSet U) :
    ∃ U : ℕ → Set X, Function.Injective U ∧ range U = 𝒰 ∧ ∃ s : ℕ → ℕ, StrictMono s ∧
      ∀ F : Finset X, ∀ᶠ k in atTop, ∃ i, s k ≤ i ∧ i < s (k + 1) ∧ (↑F : Set X) ⊆ U i := by
  classical
  have : Countable 𝒰 := hc.to_subtype
  have : Infinite 𝒰 := h.infinite.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ 𝒰) := nonempty_equiv_of_countable
  let U (n : ℕ) : Set X := e n
  have hUinj : Function.Injective U := Subtype.val_injective.comp e.injective
  have hU (n) : U n ∈ 𝒰 := (e n).property
  have hsurj {V} (hV : V ∈ 𝒰) : ∃ n, U n = V :=
    (e.surjective ⟨V, hV⟩).imp fun n hn ↦ congrArg Subtype.val hn
  let G (k : ℕ) : Set ((Fin k → X) × (ℕ → Bool)) :=
    {p | ∀ i, (∀ j, p.1 j ∈ U i) → p.2 i = true}
  have hG (k) : MeasurableSet (G k) := by
    have : G k = ⋂ i, (⋂ j, (fun p : (Fin k → X) × (ℕ → Bool) ↦ p.1 j) ⁻¹' U i)ᶜ ∪
        (fun p : (Fin k → X) × (ℕ → Bool) ↦ p.2 i) ⁻¹' {true} := by
      ext p
      simp only [G, mem_ofPred_eq, mem_iInter, mem_union, mem_compl_iff, mem_preimage,
        mem_singleton_iff, imp_iff_not_or]
    rw [this]
    refine MeasurableSet.iInter fun i ↦ .union (.compl (.iInter fun j ↦ ?_)) ?_
    · exact ((measurable_pi_apply j).comp measurable_fst) (hb _ (hU i))
    · exact ((measurable_pi_apply i).comp measurable_snd) (measurableSet_singleton true)
  let F : Set (ℕ → Bool) := ⋃ k, Prod.snd '' G k
  have hF : AnalyticSet F := AnalyticSet.iUnion fun k ↦ (hG k).analyticSet_image measurable_snd
  have hmem {c : ℕ → Bool} : c ∈ F ↔ ∃ t : Finset X, ∀ i, (↑t : Set X) ⊆ U i → c i = true := by
    simp only [F, mem_iUnion]
    constructor
    · rintro ⟨k, ⟨x, c⟩, hx, rfl⟩
      exact ⟨Finset.univ.image x, fun i hi ↦ hx i fun j ↦ hi (by simp)⟩
    · rintro ⟨t, ht⟩
      refine ⟨t.card, ⟨fun j ↦ t.equivFin.symm j, c⟩, fun i hi ↦ ht i fun y hy ↦ ?_, rfl⟩
      simpa using hi (t.equivFin ⟨y, hy⟩)
  have hfin (t : Finset X) : {n | (↑t : Set X) ⊆ U n}.Infinite := by
    intro hf
    obtain ⟨V, ⟨hV, hVn⟩, ht⟩ := h.finite_subset_avoid t (hf.image U)
    obtain ⟨n, rfl⟩ := hsurj hV
    exact hVn ⟨n, ht, rfl⟩
  obtain ⟨s, hs, hB⟩ := exists_intervals (baireMeasurableSet_of_analytic hF)
    (fun a ha b hab ↦ by
      obtain ⟨t, ht⟩ := hmem.mp ha
      exact hmem.mpr ⟨t, fun i hi ↦ hab i (ht i hi)⟩)
    (fun a ha b hb ↦ by
      obtain ⟨t, ht⟩ := hmem.mp ha
      obtain ⟨t', ht'⟩ := hmem.mp hb
      refine (hfin (t ∪ t')).mono fun n hn ↦ ?_
      rw [mem_ofPred_eq, Finset.coe_union, union_subset_iff] at hn
      exact ⟨ht n hn.1, ht' n hn.2⟩)
  refine ⟨U, hUinj, Subset.antisymm (range_subset_iff.mpr hU) fun V hV ↦ hsurj hV, s, hs,
    fun t ↦ ?_⟩
  simpa using
    hB (fun n ↦ decide ((↑t : Set X) ⊆ U n)) (hmem.mpr ⟨t, fun i hi ↦ by simpa using hi⟩)

/-- A countable omega-cover of a Polish space by Borel sets splits into two families which contain
every finite set infinitely often. -/
theorem split_of_polish {X : Type} [TopologicalSpace X] [PolishSpace X] [MeasurableSpace X]
    [BorelSpace X] {𝒰 : Set (Set X)} (h : IsOmegaCover 𝒰) (hc : 𝒰.Countable)
    (hb : ∀ U ∈ 𝒰, MeasurableSet U) :
    ∃ 𝒰₁ 𝒰₂ : Set (Set X), Disjoint 𝒰₁ 𝒰₂ ∧ 𝒰₁ ∪ 𝒰₂ = 𝒰 ∧
      (∀ F : Finset X, {U ∈ 𝒰₁ | (↑F : Set X) ⊆ U}.Infinite) ∧
      ∀ F : Finset X, {U ∈ 𝒰₂ | (↑F : Set X) ⊆ U}.Infinite := by
  obtain ⟨U, hUinj, rfl, s, hs, hF⟩ := intervals_of_polish h hc hb
  have hpart (t : Finset X) := split_of_intervals hs (A := {i | (↑t : Set X) ⊆ U i}) (hF t)
  let B : Set ℕ := {i | ∃ k, s (2 * k) ≤ i ∧ i < s (2 * k + 1)}
  refine ⟨U '' B, U '' Bᶜ, (disjoint_image_iff hUinj).mpr disjoint_compl_right, ?_,
    fun t ↦ ?_, fun t ↦ ?_⟩
  · rw [← image_union, union_compl_self, image_univ]
  · refine ((hpart t).1.image hUinj.injOn).mono ?_
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨mem_image_of_mem U hn.1, hn.2⟩
  · refine ((hpart t).2.image hUinj.injOn).mono ?_
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨mem_image_of_mem U hn.1, hn.2⟩

end TopologyByExample.OpenProblems.Resolved.AnalyticSplitting
