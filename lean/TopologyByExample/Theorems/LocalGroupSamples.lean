/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupBuffer
import TopologyByExample.Theorems.LocalGroupWeight
import Mathlib.Topology.UrysohnsLemma

/-!
# Finite samples of smoothed word weights

A finite family of translates suffices to detect a drop across a step of a short
word. The number of samples is independent of the word length, because the first
differences have a common modulus of continuity on compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open MeasureTheory Set Topology Filter
open scoped Pointwise

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem exists_samples {K L X : Set G} (hk : IsCompact K)
    (hl : IsCompact L) (hx : IsCompact X) (η : C(G, ℝ)) {ε : ℝ} (he : 0 < ε) :
    ∃ s : Finset G, ∀ a ∈ K, ∀ x ∈ X, ∃ t ∈ s, ∀ y ∈ L,
      |η (a * y) - η (t * x * y)| ≤ ε := by
  obtain ⟨V, hv, hu⟩ := uniform_translate K L hk hl η he
  let W (t : G) := {p : G × G | p.1⁻¹ * (t * p.2) ∈ interior V}
  have ho (t : G) : IsOpen (W t) :=
    isOpen_interior.preimage (continuous_fst.inv.mul (continuous_const.mul continuous_snd))
  have hc : K ×ˢ X ⊆ ⋃ t, W t := by
    rintro ⟨a, x⟩ _
    refine mem_iUnion.mpr ⟨a * x⁻¹, ?_⟩
    change a⁻¹ * (a * x⁻¹ * x) ∈ interior V
    rw [inv_mul_cancel_right, inv_mul_cancel]
    exact mem_interior_iff_mem_nhds.mpr hv
  obtain ⟨s, hs⟩ := (hk.prod hx).elim_finite_subcover W ho hc
  refine ⟨s, fun a ha x hX ↦ ?_⟩
  obtain ⟨t, ht, hm⟩ := mem_iUnion₂.mp (hs (show (a, x) ∈ K ×ˢ X from ⟨ha, hX⟩))
  refine ⟨t, ht, fun y hy ↦ ?_⟩
  simpa only [mul_inv_cancel_left] using hu a ha (a⁻¹ * (t * x)) (interior_subset hm) y hy

variable [T2Space G] [FirstCountableTopology G]

/-- Continuity of the average in the group variable, by compact domination. -/
public theorem continuous_average [MeasurableSpace G] [BorelSpace G]
    (μ : Measure G) [Measure.IsHaarMeasure μ] {D : Set G} (hc : IsCompact D)
    {η : C(G, ℝ)} (hη : ∀ x, η x ∈ Icc (0 : ℝ) 1)
    {ψ : G → ℝ} {N : ℝ} (hm : Measurable ψ) (hb : ∀ y, ψ y ∈ Icc 0 N)
    (hs : ∀ y ∉ D, ψ y = 0) : Continuous (average μ η ψ) := by
  have hi : Integrable (D.indicator fun _ ↦ N) μ :=
    (integrableOn_const hc.measure_lt_top.ne).integrable_indicator hc.measurableSet
  refine continuous_of_dominated (F := fun a y ↦ η (a * y) * ψ y) ?_ ?_ hi ?_
  · intro a
    exact (((η.continuous.comp (continuous_const.mul continuous_id)).measurable).mul
      hm).aestronglyMeasurable
  · intro a
    refine Eventually.of_forall fun y ↦ ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hη _).1 (hb _).1)]
    by_cases hy : y ∈ D
    · rw [indicator_of_mem hy]
      exact (mul_le_of_le_one_left (hb _).1 (hη _).2).trans (hb y).2
    rw [indicator_of_notMem hy, hs y hy, mul_zero]
  exact Eventually.of_forall fun _ ↦
    (η.continuous.comp (continuous_id.mul continuous_const)).mul continuous_const

variable [LocallyCompactSpace G]

/-- If the n-fold products in Q stay in B, there is a continuous function whose
values on finitely many translates detect a generator escaping K in at most mn
powers. The translates are chosen before n and Q. -/
public theorem exists_sampled_trapping {X B R K : Set G} (hX : IsCompact X)
    (hB : IsCompact B) (hb : B ∈ 𝓝 (1 : G)) (hR : IsOpen R) (hBR : B ⊆ R)
    (hK : IsCompact K) (h1 : 1 ∈ K) (hRK : R * (B * B)⁻¹ ⊆ K) (m : ℕ) :
    ∃ s : Finset G, ∀ Q : Set G, 1 ∈ Q → (∀ q ∈ Q, q⁻¹ ∈ Q) →
      ∀ n : ℕ, 0 < n → Q ^ n ⊆ B → ∃ φ : C(G, ℝ), ∀ x ∈ X, ∀ q ∈ Q,
        (∀ t ∈ s, φ (t * x) = φ (t * (x * q))) → q ∈ powerSet K (m * n) := by
  let _ : MeasurableSpace G := borel G
  have : BorelSpace G := ⟨rfl⟩
  let μ : Measure G := Measure.haar
  obtain ⟨η, he, hout, _, hη⟩ := exists_continuous_one_zero_of_isCompact hB
    hR.isClosed_compl (disjoint_compl_right_iff_subset.mpr hBR)
  let D := B * B
  let L := B * D
  have hD : IsCompact D := hB.mul hB
  have hL : IsCompact L := hB.mul hD
  have h1B : (1 : G) ∈ B := mem_of_mem_nhds hb
  have hBD : B ⊆ D := subset_mul_right _ h1B
  have hDL : D ⊆ L := subset_mul_right _ h1B
  have hpos : 0 < μ.real (interior B) := ENNReal.toReal_pos
    (μ.measure_pos_of_mem_nhds (interior_mem_nhds.mpr hb)).ne'
    ((measure_mono interior_subset).trans_lt hB.measure_lt_top).ne
  obtain ⟨ε, hε, hbound⟩ : ∃ ε : ℝ, 0 < ε ∧ m * μ.real L * ε < μ.real (interior B) := by
    have hnn : 0 ≤ (m : ℝ) * μ.real L := by positivity
    refine ⟨_, div_pos hpos (add_pos_of_nonneg_of_pos hnn zero_lt_one), ?_⟩
    rw [← mul_div_assoc, div_lt_iff₀ (add_pos_of_nonneg_of_pos hnn zero_lt_one)]
    nlinarith
  obtain ⟨s, hsample⟩ := exists_samples hK hL hX η hε
  refine ⟨s, fun Q hQ hsym n hn hsub ↦ ?_⟩
  obtain ⟨ψ, hm, hw, hp, hs, hd⟩ := exists_word_weight Q B hQ hsym hsub
  let φ : C(G, ℝ) := ⟨average μ η ψ, continuous_average μ hD hη hm hw hs⟩
  have hbase := (average_bounds μ hD hBD hη he hm hw hs hp).1
  have hz (a : G) (ha : a ∉ K) : φ a = 0 := by
    have h (y : G) : η (a * y) * ψ y = 0 := by
      by_cases hy : y ∈ D
      · apply mul_eq_zero.mpr
        left
        by_contra h
        apply ha
        have hr := mul_mem_mul (show a * y ∈ R from by
          by_contra hnot
          exact h (hout hnot)) (inv_mem_inv.mpr hy)
        rw [mul_inv_cancel_right] at hr
        exact hRK hr
      rw [hs _ hy, mul_zero]
    change average μ η ψ a = 0
    simp only [average, h, integral_zero]
  refine ⟨φ, fun x hx q hq hval j hj ↦ ?_⟩
  have hstep (a : G) (ha : a ∈ K) : φ a - φ (a * q) ≤ μ.real L * ε := by
    obtain ⟨t, ht, hu⟩ := hsample a ha x hx
    have hqB := hsub (subset_pow hQ hn.ne' hq)
    have hi := average_increment μ hD hL hDL (fun y hy ↦ mul_mem_mul hqB hy) hη
      hm hw hs (hd _ (hsym q hq)) hu
    change |(φ (a * q) - φ a) - (φ (t * x * q) - φ (t * x))| ≤ _ at hi
    rw [mul_assoc t, hval t ht, sub_self, sub_zero] at hi
    exact (abs_sub_le_iff.mp hi).2
  have hlt : j * (μ.real L * ε) < φ 1 := by
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hj) (by positivity)) ?_
    apply lt_of_lt_of_le _ hbase
    rw [Nat.cast_mul]
    convert mul_lt_mul_of_pos_right hbound (Nat.cast_pos.mpr hn) using 1
    ring
  exact trap_words {q} K h1 φ (by positivity) (fun a ha _ h ↦ by
    rw [mem_singleton_iff.mp h]
    exact hstep a ha) hz j hlt (pow_mem_pow (mem_singleton q))

end TopologyByExample.LocalGroup
