/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.Basic
import TopologyByExample.OpenProblems.Resolved.RaySpaces
import TopologyByExample.OpenProblems.Resolved.RayWords
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Tactic

/-!
# Rays with a given remainder in a product of planes

Every nondegenerate continuum `T` in the space of complex sequences is the remainder of a ray in
the product of this space with an interval, where the last coordinate is injective on the ray.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

open scoped NNReal

namespace TopologyByExample.OpenProblems.Resolved.AttachedRays

/-- A path which runs along segments through the points of a sequence. -/
private theorem exists_path {E : Type*} [AddCommGroup E] [Module ℝ E] [MetricSpace E]
    [ContinuousSMul ℝ E] [IsTopologicalAddGroup E]
    (hd : ∀ (a b : E), ∀ s ∈ Icc (0 : ℝ) 1, dist (a + s • (b - a)) a ≤ dist a b) (v : ℕ → E) :
    ∃ γ : ℝ≥0 → E, Continuous γ ∧ (∀ k : ℕ, γ k = v k) ∧
      ∀ t, dist (γ t) (v ⌊t⌋₊) ≤ dist (v ⌊t⌋₊) (v (⌊t⌋₊ + 1)) := by
  let g (k : ℕ) (t : ℝ≥0) : E := v k + ((t : ℝ) - k) • (v (k + 1) - v k)
  have hg (k : ℕ) : Continuous (g k) := by fun_prop
  let γ (t : ℝ≥0) : E := g ⌊t⌋₊ t
  have h0 (k : ℕ) : γ k = v k := by simp [γ, g]
  have hγ (k : ℕ) {t : ℝ≥0} (ht : t ∈ Icc (k : ℝ≥0) (k + 1)) : γ t = g k t := by
    rcases ht.2.lt_or_eq with h | rfl
    · have : ⌊t⌋₊ = k := (Nat.floor_eq_iff zero_le).2 ⟨ht.1, h⟩
      simp only [γ, this]
    · have := h0 (k + 1)
      push_cast at this
      rw [this]; simp [g]
  refine ⟨γ, ?_, h0, fun t ↦ ?_⟩
  · refine LocallyFinite.continuous (f := fun k : ℕ ↦ Icc (k : ℝ≥0) (k + 1)) (fun t ↦ ?_) ?_
      (fun k ↦ isClosed_Icc) fun k ↦ (hg k).continuousOn.congr fun t ht ↦ hγ k ht
    · obtain ⟨N, hN⟩ := exists_nat_gt t
      refine ⟨Iio (N : ℝ≥0), Iio_mem_nhds hN, (finite_Iio N).subset ?_⟩
      rintro k ⟨s, hs, hs'⟩
      exact_mod_cast hs.1.trans_lt hs'
    · refine eq_univ_of_forall fun t ↦ mem_iUnion.2 ⟨⌊t⌋₊, Nat.floor_le zero_le, ?_⟩
      exact (Nat.lt_floor_add_one t).le
  · have h1 : (⌊t⌋₊ : ℝ) ≤ t := by exact_mod_cast Nat.floor_le (zero_le : 0 ≤ t)
    have h2 : (t : ℝ) < ⌊t⌋₊ + 1 := by exact_mod_cast Nat.lt_floor_add_one t
    exact hd _ _ _ ⟨by linarith, by linarith⟩

open PiCountable in
/-- In the metric of a countable product, points of a segment are not further from one end than
the other end. -/
private theorem dist_segment (a b : ℕ → ℂ) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    dist (a + s • (b - a)) a ≤ dist a b := by
  rw [dist_eq_tsum, dist_eq_tsum]
  refine (dist_summable _ _).tsum_le_tsum (fun i ↦ min_le_min_left _ ?_) (dist_summable _ _)
  rw [dist_comm (a i), dist_eq_norm, dist_eq_norm]
  have h : (a + s • (b - a)) i - a i = s • (b i - a i) := by simp
  rw [h, norm_smul, Real.norm_eq_abs, abs_of_nonneg hs.1]
  exact mul_le_of_le_one_left (norm_nonneg _) hs.2

/-- Every nondegenerate continuum of complex sequences is the remainder of a ray whose last
coordinate is injective. -/
public theorem exists_ray {T : Set ((ℕ → ℂ) × ℂ)} (hT : IsCompact T) (hc : IsConnected T)
    (hn : T.Nontrivial) : ∃ D : Set (((ℕ → ℂ) × ℂ) × ℝ), IsCompact D ∧ IsConnected D ∧
      (∀ p ∈ D, p.2 ∈ Icc (-1 : ℝ) 0) ∧ (∀ x, (x, (0 : ℝ)) ∈ D ↔ x ∈ T) ∧
      (∀ s ∈ Ico (-1 : ℝ) 0, ∃ x, (x, s) ∈ D) ∧
      (∀ p ∈ D, ∀ q ∈ D, p.2 = q.2 → p.2 ≠ 0 → p = q) ∧
      ∀ x ∈ T, (x, (0 : ℝ)) ∈ closure (D ∩ {p | p.2 < 0}) := by
  let : MetricSpace (ℕ → ℂ) := PiCountable.metricSpace
  have h1 (a b : (ℕ → ℂ) × ℂ) (s : ℝ) (hs : s ∈ Icc (0 : ℝ) 1) :
      dist (a + s • (b - a)) a ≤ dist a b := by
    refine max_le_max (dist_segment a.1 b.1 hs) ?_
    change dist (a.2 + s • (b.2 - a.2)) a.2 ≤ dist a.2 b.2
    rw [dist_comm a.2, dist_eq_norm, dist_eq_norm, add_sub_cancel_left, norm_smul,
      Real.norm_eq_abs, abs_of_nonneg hs.1]
    exact mul_le_of_le_one_left (norm_nonneg _) hs.2
  have : CompactSpace T := isCompact_iff_compactSpace.1 hT
  have : ConnectedSpace T := isConnected_iff_connectedSpace.1 hc
  obtain ⟨a, ha, b, hb, hab⟩ := hn
  have hD : 0 < dist b a := dist_pos.2 hab.symm
  obtain ⟨p, -, hp2, hp3, -⟩ := RayWords.exists_sequences (X := T)
    (φ := fun x ↦ dist x.val a / dist b a) (by fun_prop) (a := ⟨a, ha⟩) (b := ⟨b, hb⟩) (by simp)
    (div_self hD.ne') one_pos
  obtain ⟨γ, hγ1, hγ2, hγ3⟩ := exists_path h1 fun k ↦ (p id k).val
  have W : RaySpaces.Winds T γ := by
    refine ⟨hγ1, hT, ⟨a, ha⟩, ?_, fun q hq δ hδ ↦ ?_⟩
    · refine squeeze_zero (fun _ ↦ Metric.infDist_nonneg) (fun t ↦
        (Metric.infDist_le_dist_of_mem (p id ⌊t⌋₊).property).trans (hγ3 t)) ?_
      exact (hp2 id).comp tendsto_nat_floor_atTop
    · refine frequently_atTop.2 fun s ↦ ?_
      obtain ⟨m, hm⟩ := exists_nat_ge s
      obtain ⟨k, hk, hk'⟩ := frequently_atTop.1 (hp3 id ⟨q, hq⟩ δ hδ) m
      refine ⟨k, hm.trans (by exact_mod_cast hk), ?_⟩
      rw [hγ2]
      exact hk'
  have hneg (t : ℝ≥0) : -(1 / (1 + (t : ℝ))) < 0 := by
    have := t.coe_nonneg
    exact neg_neg_of_pos (by positivity)
  have hmem {x : ((ℕ → ℂ) × ℂ) × ℝ} : x ∈ RaySpaces.space T γ ↔
      (x.1 ∈ T ∧ x.2 = 0) ∨ ∃ t, RaySpaces.ray γ t = x := .rfl
  refine ⟨RaySpaces.space T γ, W.isCompact_space,
    isConnected_iff_connectedSpace.2 W.connectedSpace, ?_, fun x ↦ ?_, fun s hs ↦ ?_, ?_, ?_⟩
  · rintro x (hx | ⟨t, rfl⟩)
    · rw [show x.2 = 0 from hx.2]
      norm_num
    · refine ⟨neg_le_neg ((div_le_one ?_).2 ?_), (hneg t).le⟩ <;> linarith [t.coe_nonneg]
  · refine hmem.trans ⟨?_, fun h ↦ Or.inl ⟨h, rfl⟩⟩
    rintro (h | ⟨t, ht⟩)
    · exact h.1
    · exact absurd (congrArg Prod.snd ht) (hneg t).ne
  · have h2 : 0 < -s := neg_pos.2 hs.2
    have h3 : (1 : ℝ) ≤ 1 / -s := (one_le_div h2).2 (by linarith [hs.1])
    let t : ℝ≥0 := ⟨1 / -s - 1, by linarith⟩
    refine ⟨γ t, Or.inr ⟨t, Prod.ext rfl ?_⟩⟩
    change -(1 / (1 + (1 / -s - 1))) = s
    rw [add_sub_cancel, one_div_one_div, neg_neg]
  · rintro x (hx | ⟨t, rfl⟩) y (hy | ⟨r, rfl⟩) hxy h0
    · exact (h0 hx.2).elim
    · exact (h0 hx.2).elim
    · exact (h0 (hxy.trans hy.2)).elim
    · have h2 : -(1 / (1 + (t : ℝ))) = -(1 / (1 + (r : ℝ))) := hxy
      rw [neg_inj, one_div, one_div, inv_inj] at h2
      rw [NNReal.eq (add_left_cancel h2)]
  · intro x hx
    have h2 := W.dense_range ⟨(x, 0), Or.inl ⟨hx, rfl⟩⟩
    refine closure_mono ?_ (image_closure_subset_closure_image continuous_subtypeVal
      (mem_image_of_mem Subtype.val h2))
    rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
    exact ⟨Or.inr ⟨t, rfl⟩, hneg t⟩

end TopologyByExample.OpenProblems.Resolved.AttachedRays
