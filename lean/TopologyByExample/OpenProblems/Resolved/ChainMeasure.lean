/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Couplings
public import TopologyByExample.OpenProblems.Resolved.TowerCH
public import Mathlib.MeasureTheory.Measure.Prod

/-!
# Measurable chains modulo finite sets, and selections from them

A measurable family of sets of natural numbers that is a chain modulo finite sets has, for each
probability measure on its index space, a countable subfamily that is almost surely coinitial. Hence
one member of each of countably many sequences of Borel sets with this kind of traces can be
selected so that almost every point is in almost all of them. Together with the refinements of
couplings that avoid null sets this gives selections that work for all points of a refinement.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter MeasureTheory
open scoped ENNReal Topology

namespace TopologyByExample.OpenProblems.Resolved.RandomTowers

variable {Ω : Type*} [MeasurableSpace Ω]

theorem measurableSet_finite_sdiff {α : Type*} [MeasurableSpace α] {φ ψ : α → Set ℕ}
    (hφ : ∀ m, MeasurableSet {x | m ∈ φ x}) (hψ : ∀ m, MeasurableSet {x | m ∈ ψ x}) :
    MeasurableSet {x | (φ x \ ψ x).Finite} := by
  have h : {x | (φ x \ ψ x).Finite} =
      ⋃ N : ℕ, ⋂ m, ⋂ _ : N < m, ({x | m ∈ φ x} ∩ {x | m ∈ ψ x}ᶜ)ᶜ := by
    ext x
    simp only [mem_ofPred_eq, finite_iff_bddAbove, mem_iUnion, mem_iInter]
    refine exists_congr fun N ↦ forall_congr' fun m ↦ ?_
    exact ⟨fun h hm hm' ↦ (h hm').not_gt hm, fun h hm ↦ not_lt.mp fun h' ↦ h h' hm⟩
  rw [h]
  exact .iUnion fun N ↦ .iInter fun m ↦ .iInter fun _ ↦ ((hφ m).inter (hψ m).compl).compl

/-- A measurable chain modulo finite sets has a countable subfamily that is almost surely
coinitial. -/
theorem exists_coinitial (μ : Measure Ω) [IsProbabilityMeasure μ] {K : Set Ω}
    (hKm : MeasurableSet K) (hK : ∀ᵐ x ∂μ, x ∈ K) {φ : Ω → Set ℕ}
    (hφ : ∀ m, MeasurableSet {x | m ∈ φ x})
    (hc : ∀ x ∈ K, ∀ y ∈ K, (φ x \ φ y).Finite ∨ (φ y \ φ x).Finite) :
    ∃ D ⊆ K, D.Countable ∧ ∀ᵐ x ∂μ, ∃ d ∈ D, (φ d \ φ x).Finite := by
  by_contra hcon
  let L (D : Set Ω) : Set Ω := {x ∈ K | ∀ d ∈ D, ¬(φ d \ φ x).Finite}
  have hLm (D) (hD : D.Countable) : MeasurableSet (L D) := by
    have : L D = K ∩ ⋂ d ∈ D, {x | (φ d \ φ x).Finite}ᶜ := by
      ext x
      simp [L]
    rw [this]
    exact hKm.inter (.biInter hD fun d _ ↦
      (measurableSet_finite_sdiff (fun m ↦ .const _) hφ).compl)
  have hL0 (D) (hDK : D ⊆ K) (hD : D.Countable) : μ (L D) ≠ 0 := by
    intro h0
    refine hcon ⟨D, hDK, hD, ?_⟩
    filter_upwards [hK, measure_eq_zero_iff_ae_notMem.mp h0] with x hx hxL
    by_contra h
    exact hxL ⟨hx, fun d hd hf ↦ h ⟨d, hd, hf⟩⟩
  let I := {D : Set Ω // D ⊆ K ∧ D.Countable}
  have : Nonempty I := ⟨⟨∅, empty_subset _, countable_empty⟩⟩
  obtain ⟨w, -, hw, hwm⟩ := exists_seq_tendsto_sInf (range_nonempty fun D : I ↦ μ (L D))
    (OrderBot.bddBelow _)
  choose u huw using hwm
  have hu : Tendsto (fun n ↦ μ (L (u n))) atTop (𝓝 (⨅ D : I, μ (L D))) := by
    rw [← sInf_range]
    exact hw.congr fun n ↦ (huw n).symm
  let E : I := ⟨⋃ n, (u n).val, iUnion_subset fun n ↦ (u n).property.1,
    countable_iUnion fun n ↦ (u n).property.2⟩
  have hE (D : I) : μ (L E) ≤ μ (L D) := by
    refine le_trans (ge_of_tendsto' hu fun n ↦ measure_mono fun x hx ↦ ⟨hx.1, fun d hd ↦ ?_⟩)
      (iInf_le _ D)
    exact hx.2 d (mem_iUnion_of_mem n hd)
  have hnull (y) (hy : y ∈ L E) : μ {x ∈ L E | (φ y \ φ x).Finite} = 0 := by
    let D : I := ⟨insert y E, insert_subset hy.1 E.property.1, E.property.2.insert y⟩
    have hsub : L D ⊆ L E := fun x hx ↦ ⟨hx.1, fun d hd ↦ hx.2 d (mem_insert_of_mem y hd)⟩
    have h1 : {x ∈ L E | (φ y \ φ x).Finite} = L E \ L D := by
      ext x
      refine ⟨fun hx ↦ ⟨hx.1, fun h ↦ h.2 y (mem_insert y _) hx.2⟩, fun hx ↦ ⟨hx.1, ?_⟩⟩
      by_contra h
      refine hx.2 ⟨hx.1.1, fun d hd ↦ ?_⟩
      rcases hd with rfl | hd
      · exact h
      · exact hx.1.2 d hd
    rw [h1, measure_sdiff hsub (hLm _ D.property.2).nullMeasurableSet (measure_ne_top _ _)]
    exact tsub_eq_zero_of_le (hE D)
  let T : Set (Ω × Ω) := {p | p.1 ∈ L E ∧ p.2 ∈ L E ∧ (φ p.1 \ φ p.2).Finite}
  have hEm := hLm E E.property.2
  have hTm : MeasurableSet T :=
    (measurable_fst hEm).inter ((measurable_snd hEm).inter
      (measurableSet_finite_sdiff (fun m ↦ measurable_fst (hφ m)) fun m ↦ measurable_snd (hφ m)))
  have hT : (μ.prod μ) T = 0 := by
    refine (Measure.measure_prod_null hTm).mpr (.of_forall fun y ↦ ?_)
    by_cases hy : y ∈ L E
    · exact measure_mono_null (t := {x ∈ L E | (φ y \ φ x).Finite})
        (fun x (hx : (y, x) ∈ T) ↦ ⟨hx.2.1, hx.2.2⟩) (hnull y hy)
    · exact measure_mono_null (fun x (hx : (y, x) ∈ T) ↦ (hy hx.1).elim) measure_empty
  have hT' : (μ.prod μ) (Prod.swap ⁻¹' T) = 0 := by
    rwa [← Measure.map_apply measurable_swap hTm, Measure.prod_swap]
  have hprod : (μ.prod μ) (L E ×ˢ L E) = 0 := by
    refine measure_mono_null (fun p hp ↦ ?_) (measure_union_null hT hT')
    rcases hc p.1 hp.1.1 p.2 hp.2.1 with h | h
    · exact .inl ⟨hp.1, hp.2, h⟩
    · exact .inr ⟨hp.2, hp.1, h⟩
  rw [Measure.prod_prod, mul_self_eq_zero] at hprod
  exact hL0 E E.property.1 E.property.2 hprod

/-- If the terms of each of countably many sequences of measurable sets eventually contain almost
every point, along given infinite sets of indices and for countably many conditions at the same
time, then one term of each sequence can be selected such that almost every point satisfies almost
all of the conditions. -/
theorem exists_ae_selection (μ : Measure Ω) [IsFiniteMeasure μ] {κ : Type*} [Countable κ]
    {W : κ → ℕ → ℕ → Set Ω} (hW : ∀ c n m, MeasurableSet (W c n m)) {P : ℕ → Set ℕ}
    (hP : ∀ n, (P n).Infinite)
    (h : ∀ᵐ x ∂μ, ∀ c n, ∀ᶠ m in atTop, m ∈ P n → x ∈ W c n m) {Q : ℕ → ℕ → Prop}
    (hQ : ∀ n, ∀ᶠ m in atTop, m ∈ P n → Q n m) :
    ∃ f : ℕ → ℕ, (∀ n, Q n (f n)) ∧ ∀ᵐ x ∂μ, ∀ c, ∀ᶠ n in atTop, x ∈ W c n (f n) := by
  obtain ⟨i, hi⟩ := exists_injective_nat κ
  obtain ⟨δ, hδ, hδs⟩ := ENNReal.exists_pos_sum_of_countable (one_ne_zero (α := ℝ≥0∞)) ℕ
  have hlim (c n) : Tendsto (fun M ↦ μ (⋃ m, ⋃ _ : M ≤ m ∧ m ∈ P n, (W c n m)ᶜ)) atTop (𝓝 0) := by
    have h1 := tendsto_measure_iInter_atTop (μ := μ)
      (s := fun M ↦ ⋃ m, ⋃ _ : M ≤ m ∧ m ∈ P n, (W c n m)ᶜ)
      (fun M ↦ (MeasurableSet.iUnion fun m ↦ .iUnion fun _ ↦ (hW c n m).compl).nullMeasurableSet)
      (fun M M' hM ↦ iUnion_mono fun m ↦ iUnion_mono' fun hm ↦ ⟨⟨hM.trans hm.1, hm.2⟩, subset_rfl⟩)
      ⟨0, measure_ne_top _ _⟩
    refine h1.trans_eq ?_
    rw [measure_eq_zero_iff_ae_notMem.mpr]
    filter_upwards [h] with x hx hx'
    obtain ⟨M, hM⟩ := eventually_atTop.mp (hx c n)
    obtain ⟨m, hm⟩ := mem_iUnion.mp (mem_iInter.mp hx' M)
    obtain ⟨hm, hxm⟩ := mem_iUnion.mp hm
    exact hxm (hM m hm.1 hm.2)
  have hsel (n) : ∃ m, Q n m ∧ ∀ c, i c ≤ n → μ (W c n m)ᶜ ≤ δ n := by
    have h1 : ∀ᶠ M in atTop, ∀ c ∈ i ⁻¹' Iic n, μ (⋃ m, ⋃ _ : M ≤ m ∧ m ∈ P n, (W c n m)ᶜ) ≤ δ n :=
      (eventually_all_finite ((finite_Iic n).preimage hi.injOn)).mpr fun c _ ↦
        (hlim c n).eventually_le_const (by exact_mod_cast hδ n)
    obtain ⟨M₀, hM₀⟩ := (hQ n).exists_forall_of_atTop
    obtain ⟨M, hM, hMM⟩ := (h1.and (eventually_ge_atTop M₀)).exists
    obtain ⟨m, hm, hMm⟩ := (hP n).exists_gt M
    exact ⟨m, hM₀ m (hMM.trans hMm.le) hm, fun c hc ↦ (measure_mono
      (subset_iUnion₂ (s := fun m (_ : M ≤ m ∧ m ∈ P n) ↦ (W c n m)ᶜ) m ⟨hMm.le, hm⟩)).trans
        (hM c hc)⟩
  choose f hfQ hf using hsel
  refine ⟨f, hfQ, ae_all_iff.mpr fun c ↦ ?_⟩
  have h1 := ae_eventually_notMem (μ := μ)
    (s := fun n ↦ if i c ≤ n then (W c n (f n))ᶜ else ∅) (ne_top_of_le_ne_top
      (hδs.trans ENNReal.one_lt_top).ne (tsum_le_tsum fun n ↦ by
        split_ifs with hn
        · exact hf n c hn
        · simp))
  filter_upwards [h1] with x hx
  filter_upwards [hx, eventually_ge_atTop (i c)] with n h2 h3
  simpa [h3] using h2

/-- The sequence with prescribed first terms. -/
def patch (v : List (ℕ × ℕ)) (x : ℕ → ℕ × ℕ) : ℕ → ℕ × ℕ := fun j ↦
  if h : j < v.length then v[j] else x j

theorem patch_eventually (v : List (ℕ × ℕ)) (x : ℕ → ℕ × ℕ) :
    ∀ᶠ j in atTop, patch v x j = x j := by
  filter_upwards [eventually_ge_atTop v.length] with j hj
  exact dite_eq_right hj.not_gt

theorem exists_patch {x y : ℕ → ℕ × ℕ} (h : ∀ᶠ j in atTop, x j = y j) : ∃ v, patch v y = x := by
  obtain ⟨J, hJ⟩ := eventually_atTop.mp h
  refine ⟨(List.range J).map x, funext fun j ↦ ?_⟩
  rcases lt_or_ge j J with hj | hj
  · simp [patch, hj]
  · simp [patch, hj.not_gt, hJ j hj]

/-- For a matrix of Borel sets whose rows have traces that form chains of infinite sets modulo
finite sets, on the points of a coupling and a countable set, there is a selection of one set from
each row such that all points of a refinement and of the countable set are in almost all of the
selected sets. -/
theorem Coupling.exists_refines_selection (A : Coupling) {U : ℕ → ℕ → Set (ℕ → ℕ × ℕ)}
    (hU : ∀ n m, MeasurableSet (U n m)) {X : Set (ℕ → ℕ × ℕ)} (hX : X.Countable)
    (hinf : ∀ n, ∀ x ∈ X ∪ A.points, {m | x ∈ U n m}.Infinite)
    (hch : ∀ n, ∀ x ∈ X ∪ A.points, ∀ y ∈ X ∪ A.points,
      ({m | x ∈ U n m} \ {m | y ∈ U n m}).Finite ∨ ({m | y ∈ U n m} \ {m | x ∈ U n m}).Finite) :
    ∃ B : Coupling, B.Refines A ∧ ∃ f : ℕ → ℕ, ∀ x ∈ X ∪ B.points,
      ∀ᶠ n in atTop, x ∈ U n (f n) := by
  classical
  let K : Set (ℕ → ℕ × ℕ) := {e | ∀ l, e l ∈ letters l}
  have hKm : MeasurableSet K := by
    have : K = ⋂ l, (fun e ↦ e l) ⁻¹' (letters l : Set (ℕ × ℕ)) := by
      ext e
      simp [K]
    rw [this]
    exact .iInter fun l ↦ measurable_pi_apply l (Finset.measurableSet _)
  let R (v : List (ℕ × ℕ)) (e : ℕ → ℕ × ℕ) : ℕ → ℕ × ℕ :=
    patch v fun j ↦ comp (A.letter j) (e (A.lev j))
  have hRm (v) : Measurable (R v) := measurable_pi_iff.mpr fun j ↦ by
    have h1 : Measurable fun s : ℕ × ℕ ↦
      if h : j < v.length then v[j] else comp (A.letter j) s := .of_discrete
    exact h1.comp (measurable_pi_apply (A.lev j))
  have hRA (v) (e) (he : e ∈ K) : R v e ∈ A.points :=
    points_congr (patch_eventually v _) ⟨e, he, .of_forall fun _ ↦ rfl⟩
  choose D hDK hD hDc using fun n v ↦ exists_coinitial coin hKm ae_mem_letters
    (φ := fun e ↦ {m | R v e ∈ U n m}) (fun m ↦ hRm v (hU n m))
    fun e he e' he' ↦ hch n _ (.inr (hRA v e he)) _ (.inr (hRA v e' he'))
  let Y (n : ℕ) : Set (ℕ → ℕ × ℕ) := X ∪ ⋃ v, R v '' D n v
  have hYs (n) : Y n ⊆ X ∪ A.points := union_subset_union_right _ (iUnion_subset fun v ↦
    image_subset_iff.mpr fun e he ↦ hRA v e (hDK n v he))
  have hPex (n) : ∃ P : Set ℕ, P.Infinite ∧ ∀ y ∈ Y n, (P \ {m | y ∈ U n m}).Finite := by
    have : Countable (Y n) := (hX.union (countable_iUnion fun v ↦ (hD n v).image _)).to_subtype
    obtain ⟨P, hP, h⟩ := TowerRecursion.exists_pseudointersection
      (fun y : Y n ↦ {m | y.val ∈ U n m}) (fun y ↦ hinf n _ (hYs n y.property))
      fun y z ↦ hch n _ (hYs n y.property) _ (hYs n z.property)
    exact ⟨P, hP, fun y hy ↦ h ⟨y, hy⟩⟩
  choose P hP hPY using hPex
  have hev {S : Set ℕ} {n : ℕ} (h : (P n \ S).Finite) : ∀ᶠ m in atTop, m ∈ P n → m ∈ S := by
    filter_upwards [Nat.cofinite_eq_atTop ▸ h.compl_mem_cofinite] with m hm hmP
    by_contra hmS
    exact hm ⟨hmP, hmS⟩
  have := hX.to_subtype
  obtain ⟨i, hi⟩ := exists_injective_nat X
  obtain ⟨f, hfX, hf⟩ := exists_ae_selection coin (κ := List (ℕ × ℕ))
    (W := fun v n m ↦ R v ⁻¹' U n m) (fun v n m ↦ hRm v (hU n m)) hP
    (by
      refine ae_all_iff.mpr fun v ↦ ae_all_iff.mpr fun n ↦ ?_
      filter_upwards [hDc n v] with e he
      obtain ⟨d, hd, hde⟩ := he
      refine hev (S := {m | R v e ∈ U n m}) (((hPY n (R v d) (.inr (mem_iUnion.mpr
        ⟨v, mem_image_of_mem _ hd⟩))).union hde).subset fun m hm ↦ ?_)
      by_cases h : R v d ∈ U n m
      · exact .inr ⟨h, hm.2⟩
      · exact .inl ⟨hm.1, h⟩)
    (Q := fun n m ↦ ∀ x : X, i x ≤ n → x.val ∈ U n m) fun n ↦ by
      have h1 := (eventually_all_finite ((finite_Iic n).preimage hi.injOn)).mpr
        fun (x : X) _ ↦ hev (hPY n x (.inl x.property))
      filter_upwards [h1] with m hm hmP x hx
      exact hm x hx hmP
  obtain ⟨B, hB, hBf⟩ := A.exists_refines_avoiding (ae_iff.mp hf)
  refine ⟨B, hB, f, ?_⟩
  rintro x (hx | hx)
  · filter_upwards [eventually_ge_atTop (i ⟨x, hx⟩)] with n hn
    exact hfX n ⟨x, hx⟩ hn
  · obtain ⟨e, he, -, hxe⟩ := hBf x hx
    obtain ⟨v, rfl⟩ := exists_patch hxe
    exact not_not.mp he v

end TopologyByExample.OpenProblems.Resolved.RandomTowers
