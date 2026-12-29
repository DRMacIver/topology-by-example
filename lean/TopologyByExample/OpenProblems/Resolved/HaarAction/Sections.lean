/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HaarAction.Mass
import Mathlib.Tactic

/-!
# Measuring closed sections

The measure on a compact set of each section of a closed relation
varies upper semicontinuously. Complementary closed relations with
null overlaps therefore give continuous functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology MeasureTheory
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.HaarAction

open MeasureTheory.Measure

variable {H X : Type} [TopologicalSpace H] [T2Space H] [MeasurableSpace H] [BorelSpace H]
  [TopologicalSpace X] (μ : Measure H) [Regular μ]
  {A B : Set (H × X)} {K : Set H}

/-- The section of the relation at x. -/
def slice (A : Set (H × X)) (x : X) : Set H := {h | (h, x) ∈ A}

omit [T2Space H] [MeasurableSpace H] [BorelSpace H] in
theorem slice_closed (ha : IsClosed A) (x : X) : IsClosed (slice A x) :=
  ha.preimage (continuous_id.prodMk continuous_const)

/-- Measure of a section inside a fixed compact set. -/
def score (K : Set H) (A : Set (H × X)) (x : X) : ℝ := μ.real (K ∩ slice A x)

omit [BorelSpace H] in
theorem score_upper (hk : IsCompact K) (ha : IsClosed A)
    (x : X) {r : ℝ} (hr : score μ K A x < r) : ∀ᶠ y in 𝓝 x, score μ K A y < r := by
  have hf := (hk.inter_right (slice_closed ha x)).measure_lt_top (μ := μ)
  have hr0 : 0 < r := lt_of_le_of_lt measureReal_nonneg hr
  have ht : μ (K ∩ slice A x) < ENNReal.ofReal r := by
    rwa [← ENNReal.toReal_lt_toReal hf.ne ENNReal.ofReal_ne_top, ENNReal.toReal_ofReal hr0.le]
  obtain ⟨U, hs, ho, hm⟩ := (K ∩ slice A x).exists_isOpen_lt_of_lt _ ht
  have he : (K \ U) ×ˢ {x} ⊆ Aᶜ := by
    rintro ⟨h, _⟩ ⟨⟨hk', hu⟩, rfl⟩
    exact fun hax ↦ hu (hs ⟨hk', hax⟩)
  obtain ⟨_, V, -, hv, hw, hx, hsub⟩ := generalized_tube_lemma
    (hk.diff ho) isCompact_singleton ha.isOpen_compl he
  filter_upwards [hv.mem_nhds (hx (mem_singleton x))] with y hy
  have hs' : K ∩ slice A y ⊆ U := by
    intro h hh
    by_contra hn
    exact hsub (mk_mem_prod (hw ⟨hh.1, hn⟩) hy) hh.2
  refine (measureReal_mono hs' (hm.trans_le le_top).ne).trans_lt ?_
  rw [← ENNReal.toReal_ofReal hr0.le]
  exact (ENNReal.toReal_lt_toReal (hm.trans_le le_top).ne ENNReal.ofReal_ne_top).mpr hm

theorem score_continuous (hk : IsCompact K) (ha : IsClosed A) (hb : IsClosed B)
    (hcover : ∀ x, slice A x ∪ slice B x = univ)
    (hnull : ∀ x, μ ((K ∩ slice A x) ∩ (K ∩ slice B x)) = 0) :
    Continuous (score μ K A) := by
  have he (x : X) : score μ K A x + score μ K B x = μ.real K := by
    unfold score
    rw [← measureReal_union₀ (hk.isClosed.inter (slice_closed hb x)).nullMeasurableSet
      (show AEDisjoint μ (K ∩ slice A x) (K ∩ slice B x) from hnull x)
      (hk.inter_right (slice_closed ha x)).measure_lt_top.ne
      (hk.inter_right (slice_closed hb x)).measure_lt_top.ne,
      ← inter_union_distrib_left, hcover, inter_univ]
  rw [continuous_iff_continuousAt]
  intro x
  refine tendsto_order.mpr ⟨fun a h ↦ ?_, fun b h ↦ score_upper μ hk ha x h⟩
  filter_upwards [score_upper μ hk hb x (r := μ.real K - a) (by linarith [he x])] with y hy
  linarith [he y]

variable [Group H] [IsTopologicalGroup H] [LocallyCompactSpace H] [IsMulLeftInvariant μ]

omit [T2Space H] [TopologicalSpace X] [LocallyCompactSpace H] in
theorem score_translate (hk : IsCompact K) {x y : X} {a : H}
    (h : slice A y = a • slice A x) :
    score μ K A y ≤ score μ K A x + μ.real (a⁻¹ • K \ K) := by
  let C := a⁻¹ • K \ K
  have he : a⁻¹ • (K ∩ slice A y) ⊆ K ∩ slice A x ∪ C := by
    rw [h, smul_set_inter, inv_smul_smul]
    exact fun z hz ↦ (em (z ∈ K)).elim (fun h ↦ Or.inl ⟨h, hz.2⟩) fun h ↦ Or.inr ⟨hz.1, h⟩
  have hc : μ C < ⊤ := (measure_mono (show C ⊆ a⁻¹ • K from sdiff_subset)).trans_lt
    (hk.smul _).measure_lt_top
  have hf : μ (K ∩ slice A x) < ⊤ :=
    (measure_mono inter_subset_left).trans_lt hk.measure_lt_top
  unfold score
  rw [show μ.real (K ∩ slice A y) = μ.real (a⁻¹ • (K ∩ slice A y)) by
    simp only [Measure.real, measure_smul]]
  exact (measureReal_mono he (measure_union_lt_top hf hc).ne).trans (measureReal_union_le _ _)

omit [TopologicalSpace X] in
theorem score_small (hk : IsCompact K) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ a in 𝓝 (1 : H), ∀ x y, slice A y = a • slice A x →
      |score μ K A y - score μ K A x| < ε := by
  have ht : Tendsto (fun a : H ↦ μ.real (a • K \ K)) (𝓝 1) (𝓝 0) := by
    simpa only [ENNReal.toReal_zero, Measure.real, Function.comp_def] using
      (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp
        (tendsto_measure_smul_sdiff_isCompact_isClosed (μ := μ) hk hk.isClosed)
  have hi : Tendsto (Inv.inv : H → H) (𝓝 1) (𝓝 1) := by
    simpa using (continuous_inv (G := H)).tendsto 1
  filter_upwards [ht (Iio_mem_nhds hε), (ht.comp hi) (Iio_mem_nhds hε)] with a ha hb x y h
  change μ.real (a • K \ K) < ε at ha
  change μ.real (a⁻¹ • K \ K) < ε at hb
  have h' : slice A x = a⁻¹ • slice A y := by rw [h, inv_smul_smul]
  have h1 := score_translate μ hk h
  have h2 := score_translate μ hk h'
  rw [inv_inv] at h2
  exact abs_lt.mpr ⟨by linarith, by linarith⟩

end TopologyByExample.OpenProblems.Resolved.HaarAction
