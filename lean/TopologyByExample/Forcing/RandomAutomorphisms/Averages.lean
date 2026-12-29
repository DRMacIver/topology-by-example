/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.CoinMaps
import Mathlib.MeasureTheory.Integral.Indicator

/-!
# Differences which do not depend on a block of coin tosses

A sequence `a` of indices is a block of coin tosses. Adding a set `C` of natural numbers to the
block changes the tosses `a m` for `m ∈ C`.

* `ae_eventually_le`: let `k n` be events depending on the block `a`. Suppose that on a set `X`
  of large measure almost all of these events are not affected if the tosses of another block are
  added to the block `a`. Then almost all of them are nearly independent of the block.
* `ae_exists_finset`: a set of positive measure contains, after a change of finitely many tosses in
  the block, almost every sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing MeasureTheory Filter Set

/-- The property `P` depends only on the coordinates outside `S`. -/
@[expose] def Ignores {α : Type*} (S : Set ZFSet.{u}) (P : (ZFSet.{u} → Bool) → α) : Prop :=
  ∀ x y, (∀ i ∉ S, x i = y i) → P x = P y

open scoped Classical in
/-- Change the tosses `a m` for `m ∈ C`. -/
@[expose] noncomputable def addAt (a : ℕ → ZFSet.{u}) (C : Set ℕ) (x : ZFSet.{u} → Bool)
    (i : ZFSet.{u}) : Bool := x i ^^ decide (∃ m ∈ C, a m = i)

variable {a b : ℕ → ZFSet.{u}} {C D : Set ℕ} {x y : ZFSet.{u} → Bool} {i : ZFSet.{u}}

theorem addAt_of_notMem (h : i ∉ range a) : addAt a C x i = x i := by
  have : ¬ ∃ m ∈ C, a m = i := fun ⟨m, _, hm⟩ ↦ h ⟨m, hm⟩
  simp [addAt, this]

open scoped Classical in
theorem addAt_apply (ha : a.Injective) (m : ℕ) :
    addAt a C x (a m) = (x (a m) ^^ decide (m ∈ C)) := by
  have : (∃ m' ∈ C, a m' = a m) ↔ m ∈ C :=
    ⟨fun ⟨m', hm, h⟩ ↦ ha h ▸ hm, fun h ↦ ⟨m, h, rfl⟩⟩
  simp only [addAt, this]

theorem addAt_comm : addAt a C (addAt a D x) = addAt a D (addAt a C x) := by
  funext i
  simp only [addAt]
  exact Bool.xor_right_comm _ _ _

theorem measurePreserving_addAt (a : ℕ → ZFSet.{u}) (C : Set ℕ) :
    MeasurePreserving (addAt a C) coinMeasure coinMeasure :=
  ⟨measurable_pi_iff.mpr fun i ↦ (Measurable.of_discrete (f := fun b : Bool ↦ b ^^ _)).comp
    (measurable_pi_apply i), map_xor _⟩

/-- **Events which are not affected by the block.** -/
theorem ae_eventually_le (ha : a.Injective) (hb : b.Injective) (hab : ∀ m n, a m ≠ b n)
    {X : Set (ZFSet.{u} → Bool)} (hX : MeasurableSet X) (hXb : Ignores (range b) (· ∈ X))
    {k : ℕ → (ZFSet.{u} → Bool) → Bool} (hk : ∀ n, Measurable (k n))
    (hkb : ∀ n, Ignores (range b) (k n)) {z : ZFSet.{u} → Bool}
    (hz : 49 / 50 ≤ coinMeasure.real {w | merge (range a) (z, w) ∈ X})
    (h : ∀ᵐ w ∂coinMeasure, merge (range a ∪ range b) (z, w) ∈ X →
      addAt a {m | w (b m)} (merge (range a ∪ range b) (z, w)) ∈ X →
        ∀ᶠ n in atTop, k n (addAt a {m | w (b m)} (merge (range a ∪ range b) (z, w))) =
          k n (merge (range a ∪ range b) (z, w))) :
    ∀ᵐ w ∂coinMeasure, merge (range a) (z, w) ∈ X → ∀ᶠ n in atTop,
      coinMeasure.real {w' | k n (merge (range a) (z, w')) ≠ k n (merge (range a) (z, w))} ≤
        1 / 20 := by
  classical
  have hba (n : ℕ) : b n ∉ range a := fun ⟨m, h⟩ ↦ hab m n h
  have h1 := (measurePreserving_merge (range b)).quasiMeasurePreserving.ae h
  filter_upwards [Measure.ae_ae_of_ae_prod h1] with w hw hwX
  -- exchange the two blocks
  let σ : ZFSet.{u} → ZFSet.{u} := fun i ↦
    if h : ∃ m, a m = i then b h.choose else if h : ∃ m, b m = i then a h.choose else i
  have hσa (m : ℕ) : σ (a m) = b m := by
    have h : ∃ m', a m' = a m := ⟨m, rfl⟩
    simp only [σ, h, dite_true]
    exact congrArg b (ha h.choose_spec)
  have hσb (m : ℕ) : σ (b m) = a m := by
    have h : ∃ m', b m' = b m := ⟨m, rfl⟩
    have h' : ¬ ∃ m', a m' = b m := fun ⟨m', h⟩ ↦ hab _ _ h
    simp only [σ, h, h', dite_true, dite_false]
    exact congrArg a (hb h.choose_spec)
  have hσ : Function.Involutive σ := by
    intro i
    by_cases h1 : ∃ m, a m = i
    · obtain ⟨m, rfl⟩ := h1
      rw [hσa, hσb]
    · by_cases h2 : ∃ m, b m = i
      · obtain ⟨m, rfl⟩ := h2
        rw [hσb, hσa]
      · have : σ i = i := by simp only [σ, h1, h2, dite_false]
        rw [this, this]
  let T (v : ZFSet.{u} → Bool) : ZFSet.{u} → Bool := addAt a {m | w (a m)} (v ∘ σ)
  have hT : MeasurePreserving T coinMeasure coinMeasure :=
    (measurePreserving_addAt a _).comp (measurePreserving_comp hσ.injective)
  let Y (v : ZFSet.{u} → Bool) := merge (range a ∪ range b) (z, merge (range b) (w, v))
  have hY (v : ZFSet.{u} → Bool) (i) (hi : i ∉ range b) : Y v i = merge (range a) (z, w) i := by
    by_cases h : i ∈ range a
    · rw [merge_of_mem h]
      exact (merge_of_mem (Or.inl h : i ∈ range a ∪ range b)).trans (merge_of_notMem hi)
    · rw [merge_of_notMem h]
      exact merge_of_notMem (by simp only [mem_union, h, hi, or_self, not_false_eq_true])
  have hbv (v : ZFSet.{u} → Bool) : {m | merge (range b) (w, v) (b m)} = {m | v (b m)} := by
    ext m
    simp only [mem_ofPred_eq, merge_of_mem (mem_range_self m)]
  have hYT (v : ZFSet.{u} → Bool) (i) (hi : i ∉ range b) :
      addAt a {m | v (b m)} (Y v) i = merge (range a) (z, T v) i := by
    by_cases h : i ∈ range a
    · obtain ⟨m, rfl⟩ := h
      rw [addAt_apply ha, hY v _ hi, merge_of_mem (mem_range_self m),
        merge_of_mem (mem_range_self m)]
      change _ = addAt a _ _ _
      rw [addAt_apply ha, Function.comp_apply, hσa]
      simp only [mem_ofPred_eq, Bool.decide_eq_true, Bool.xor_comm]
    · rw [addAt_of_notMem h, hY v i hi, merge_of_notMem h, merge_of_notMem h]
  have hmeas {A : Set ZFSet.{u}} : Measurable fun v : ZFSet.{u} → Bool ↦ merge A (z, v) :=
    (measurePreserving_merge A).measurable.comp measurable_prodMk_left
  let c (n : ℕ) : Bool := k n (merge (range a) (z, w))
  let G : Set (ZFSet.{u} → Bool) := {v | merge (range a) (z, v) ∈ X}
  let B (n : ℕ) : Set (ZFSet.{u} → Bool) := {v | k n (merge (range a) (z, v)) ≠ c n}
  have hG : MeasurableSet G := hmeas hX
  have hB (n : ℕ) : MeasurableSet (B n) :=
    ((hk n).comp hmeas) (t := {c n}ᶜ) .of_discrete
  have h2 : ∀ᵐ v ∂coinMeasure, ∀ᶠ n in atTop, v ∈ T ⁻¹' (G ∩ B n) ↔ v ∈ (∅ : Set _) := by
    filter_upwards [hw] with v hv
    by_cases hvG : T v ∈ G
    · have h3 := hv ((hXb _ _ (hY v)).mpr hwX) (by
        rw [hbv]
        exact (hXb _ _ (hYT v)).mpr hvG)
      filter_upwards [h3] with n hn
      rw [hbv] at hn
      simp only [mem_preimage, mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro _ h
      refine h ?_
      rw [← hkb n _ _ (hYT v)]
      exact hn.trans (hkb n _ _ (hY v))
    · exact .of_forall fun n ↦ by simp [hvG]
  have h3 := tendsto_measure_of_ae_tendsto_indicator_of_isFiniteMeasure atTop MeasurableSet.empty
    (fun n ↦ hT.measurable (hG.inter (hB n))) h2
  rw [measure_empty] at h3
  filter_upwards [h3.eventually_lt_const (show (0 : ENNReal) < ENNReal.ofReal (1 / 100) by simp)]
    with n hn
  rw [hT.measure_preimage (hG.inter (hB n)).nullMeasurableSet] at hn
  have h4 : coinMeasure.real (G ∩ B n) < 1 / 100 :=
    (ENNReal.lt_ofReal_iff_toReal_lt (measure_ne_top _ _)).mp hn
  have h5 : coinMeasure.real Gᶜ ≤ 1 / 50 := by
    rw [probReal_compl_eq_one_sub hG]
    have : 49 / 50 ≤ coinMeasure.real G := hz
    linarith
  calc coinMeasure.real (B n) ≤ coinMeasure.real ((G ∩ B n) ∪ Gᶜ) :=
        measureReal_mono fun v hv ↦ by
          by_cases h : v ∈ G
          exacts [.inl ⟨h, hv⟩, .inr h]
    _ ≤ _ := (measureReal_union_le _ _).trans (by linarith)

/-- A measurable set which is not affected by changes of finitely many tosses has measure `0`
or `1`. -/
private theorem measure_eq_zero_or_one {H : Set (ZFSet.{u} → Bool)} (hH : MeasurableSet H)
    (h : ∀ F : Finset ZFSet.{u}, Ignores (F : Set ZFSet.{u}) (· ∈ H)) :
    coinMeasure H = 0 ∨ coinMeasure H = 1 := by
  by_cases h0 : coinMeasure H = 0
  · exact .inl h0
  refine .inr ?_
  have hbox (s : Finset ZFSet.{u}) (t : ZFSet.{u} → Set Bool) :
      coinMeasure (H ∩ Set.pi s t) = coinMeasure H * coinMeasure (Set.pi s t) := by
    have hs : MeasurableSet (Set.pi (s : Set ZFSet.{u}) t) :=
      .pi s.countable_toSet fun _ _ ↦ .of_discrete
    have := (measurePreserving_merge (s : Set ZFSet.{u})).measure_preimage
      (hH.inter hs).nullMeasurableSet
    rw [← this, ← Measure.prod_prod]
    congr 1
    ext ⟨p, q⟩
    refine and_congr (iff_of_eq (h s _ _ fun i hi ↦ merge_of_notMem hi)) ?_
    exact forall₂_congr fun i hi ↦ by rw [merge_of_mem hi]
  have hν : (coinMeasure H)⁻¹ • coinMeasure.restrict H = coinMeasure := by
    refine eq_coinMeasure fun s t ↦ ?_
    have hs : MeasurableSet (Set.pi (s : Set ZFSet.{u}) t) :=
      .pi s.countable_toSet fun _ _ ↦ .of_discrete
    rw [smul_apply, Measure.restrict_apply hs, inter_comm, hbox, smul_eq_mul, ← mul_assoc,
      ENNReal.inv_mul_cancel h0 (measure_ne_top _ _), one_mul]
    exact coinMeasure_pi t
  have := congrArg (fun ν ↦ ν H) hν
  simp only [smul_apply, Measure.restrict_apply hH, inter_self, smul_eq_mul] at this
  rw [← this, ENNReal.inv_mul_cancel h0 (measure_ne_top _ _)]

/-- A set of positive measure which depends only on a block contains, after a change of finitely
many tosses in the block, almost every sequence. -/
theorem ae_exists_finset (ha : a.Injective) {Y : Set (ZFSet.{u} → Bool)} (hY : MeasurableSet Y)
    (hYa : Ignores (range a)ᶜ (· ∈ Y)) (h0 : coinMeasure Y ≠ 0) :
    ∀ᵐ x ∂coinMeasure, ∃ F : Finset ℕ, addAt a F x ∈ Y := by
  classical
  let H : Set (ZFSet.{u} → Bool) := ⋃ F : Finset ℕ, addAt a F ⁻¹' Y
  have hH : MeasurableSet H := .iUnion fun F ↦ (measurePreserving_addAt a F).measurable hY
  have hsub (E : Finset ZFSet.{u}) (x y : ZFSet.{u} → Bool) (h : ∀ i ∉ E, x i = y i)
      (hx : x ∈ H) : y ∈ H := by
    obtain ⟨F, hF⟩ := mem_iUnion.mp hx
    have hfin : {m | a m ∈ E}.Finite := E.finite_toSet.preimage ha.injOn
    let F' : Finset ℕ := (F ∪ hfin.toFinset).filter
      fun m ↦ (y (a m) ^^ x (a m) ^^ decide (m ∈ F)) = true
    refine mem_iUnion.mpr ⟨F', (hYa _ _ fun i hi ↦ ?_).mp hF⟩
    obtain ⟨m, rfl⟩ := not_notMem.mp hi
    rw [addAt_apply ha, addAt_apply ha]
    have hm : m ∈ F' ↔ (y (a m) ^^ x (a m) ^^ decide (m ∈ F)) = true := by
      simp only [F', Finset.mem_filter, Finset.mem_union, Finite.mem_toFinset, mem_ofPred_eq,
        and_iff_right_iff_imp]
      intro h1
      by_contra! h2
      rw [h _ h2.2] at h1
      simp [h2.1] at h1
    simp only [Finset.mem_coe, hm]
    cases x (a m) <;> cases y (a m) <;> by_cases hF : m ∈ F <;> simp [hF]
  have h1 : coinMeasure H ≠ 0 := fun h ↦ h0 (measure_mono_null
    (fun x hx ↦ mem_iUnion.mpr ⟨∅, by
      have : addAt a (∅ : Finset ℕ) x = x := by
        funext i
        simp [addAt]
      rwa [mem_preimage, this]⟩) h)
  have h2 := (measure_eq_zero_or_one hH fun E x y h ↦ propext
    ⟨hsub E x y h, hsub E y x fun i hi ↦ (h i hi).symm⟩).resolve_left h1
  have h3 := (prob_compl_eq_zero_iff hH).mpr h2
  filter_upwards [compl_mem_ae_iff.mpr h3] with x hx
  exact mem_iUnion.mp (not_notMem.mp hx)

end TopologyByExample.RandomAutomorphisms
