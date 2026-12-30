/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.ConeMap
public import TopologyByExample.Theorems.ConeSquare.Zero

/-!
# The apex of a cone on a contractible compactum is a Z-point

Replace the part below a small positive radius by a copy of the base at
that radius. The contraction of the base makes the replacement well
defined at the apex and keeps the boundary fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open Metric TopologicalSpace
namespace ConeMap

variable {K X : Type*} [TopologicalSpace K] [CompactSpace K] [MetricSpace X]
    {v : X} (c : ConeMap K v)

private theorem thin {ε : ℝ} (hε : 0 < ε) :
    ∃ a : I, 0 < a ∧ ∀ z, z.1 ≤ a → dist v (c.point z) < ε := by
  let U := {z | dist v (c.point z) < ε}
  have ho : IsOpen U := isOpen_lt (continuous_const.dist c.continuous) continuous_const
  have h : {0} ×ˢ (univ : Set K) ⊆ U := by
    intro z hz
    exact (show dist v (c.point z) < ε by rw [(c.apex _).mpr hz.1, dist_self]; exact hε)
  obtain ⟨u, w, hu, -, hz, hk, hb⟩ := generalized_tube_lemma isCompact_singleton
    isCompact_univ ho h
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp (hu.mem_nhds (hz (mem_singleton 0)))
  let a : I := ⟨min (δ / 2) 1, le_min (half_pos hδ).le zero_le_one, min_le_right _ _⟩
  refine ⟨a, lt_min (half_pos hδ) zero_lt_one, fun z ht ↦ hb ⟨hd ?_, hk (mem_univ _)⟩⟩
  rw [mem_ball, Subtype.dist_eq, Real.dist_eq, Icc.coe_zero, sub_zero,
    abs_of_nonneg z.1.property.1]
  exact lt_of_le_of_lt (le_trans ht (min_le_left _ _)) (half_lt_self hδ)

private theorem cutoff {a : I} (ha : 0 < a) :
    ∃ t : I → I, Continuous t ∧ t 0 = 1 ∧ ∀ x, a ≤ x → t x = 0 := by
  have ha' : 0 < (a : ℝ) := ha
  let f := fun x : I ↦ (⟨min 1 ((x : ℝ) / a), le_min zero_le_one
    (div_nonneg x.property.1 ha'.le), min_le_left _ _⟩ : I)
  have hf : Continuous f :=
    (continuous_const.min (continuous_subtypeVal.div_const _)).subtype_mk _
  have he : f 0 = 0 := Subtype.ext (by
    change min 1 ((0 : ℝ) / a) = 0
    rw [zero_div, min_eq_right zero_le_one])
  exact ⟨unitInterval.symm ∘ f, unitInterval.continuous_symm.comp hf,
    (congrArg unitInterval.symm he).trans unitInterval.symm_zero, fun x hx ↦
      (congrArg unitInterval.symm (show f x = 1 from
        Subtype.ext (min_eq_left ((one_le_div ha').mpr hx)))).trans unitInterval.symm_one⟩

include c in
private theorem avoid [ContractibleSpace K] {ε : ℝ} (hε : 0 < ε) :
    ∃ f : X → X, Continuous f ∧ (∀ x, f x ≠ v) ∧ ∀ x, dist x (f x) < ε := by
  obtain ⟨a, ha, hsmall⟩ := c.thin (half_pos hε)
  obtain ⟨t, ht, ht0, ht1⟩ := cutoff ha
  obtain ⟨k, ⟨H⟩⟩ := id_nullhomotopic K
  let g := fun z : I × K ↦ (max a z.1, H (t z.1, z.2))
  have hg : Continuous g := (continuous_const.max continuous_fst).prodMk
    (H.continuous.comp ((ht.comp continuous_fst).prodMk continuous_snd))
  have he (z w : I × K) (h : c.point z = c.point w) : (c.point ∘ g) z = (c.point ∘ g) w := by
    rcases (c.eq_iff z w).mp h with rfl | ⟨hz, hw⟩
    · rfl
    · simp only [comp_apply, g, hz, hw, ht0, H.apply_one, ContinuousMap.const_apply]
  obtain ⟨f, hf, h⟩ := descend c.continuous c.onto (c.continuous.comp hg) he
  refine ⟨f, hf, fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨z, rfl⟩ := c.onto x
    rw [h, comp_apply, Ne, c.apex]
    exact (lt_of_lt_of_le ha (le_max_left _ _)).ne'
  · obtain ⟨z, rfl⟩ := c.onto x
    rw [h, comp_apply]
    rcases le_total a z.1 with hz | hz
    · have he' : g z = z := Prod.ext (max_eq_right hz) (by
        change H (t z.1, z.2) = z.2
        rw [ht1 _ hz, H.apply_zero]
        rfl)
      rwa [he', dist_self]
    · refine (dist_triangle _ v _).trans_lt ((add_lt_add ?_ ?_).trans_eq (add_halves ε))
      · rw [dist_comm]
        exact hsmall _ hz
      · exact hsmall _ (max_eq_left hz).le

end ConeMap

/-- The apex of a compact metrizable cone on a contractible compact
space is a Z-point. -/
theorem ConeMap.apex_isZ {K X : Type*} [TopologicalSpace K] [CompactSpace K]
    [TopologicalSpace X] [MetrizableSpace X] [ContractibleSpace K]
    {v : X} (c : ConeMap K v) : Unknot.IsZSet ({v} : Set X) := by
  let := metrizableSpaceMetric X
  have : CompactSpace X := c.onto.compactSpace c.continuous
  exact (z_iff_uniform isClosed_singleton).mpr fun _ h ↦ c.avoid h

end TopologyByExample.ConeSquare
