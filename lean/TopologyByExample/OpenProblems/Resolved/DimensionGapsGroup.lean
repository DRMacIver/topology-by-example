/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsTransfer
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Tactic

/-!
# A metrizable Boolean group with a clopen base

The identity neighborhoods are sets of words admitting short matchings.
The cost tests defined by greedy pairings give a clopen refinement of this
basis. This gives a Boolean group version of Sipacheva's embedding construction.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Pairing


open FreeBoolean TopologicalSpace
open scoped Uniformity Pointwise

namespace Gauge

variable {X : Type} (D : Gauge X)

/-- Shrinking a matching ball preserves inclusion. -/
theorem ball_mono {r t : ℝ} (h : r ≤ t) : D.ball r ⊆ D.ball t := by
  rintro _ ⟨m, e, hm, rfl, he⟩
  exact ⟨m, e, hm, rfl, he.trans_le h⟩

/-- Matching balls form a group filter basis. -/
@[instance_reducible] def basis : GroupFilterBasis (FreeBoolean X) := by
  refine groupFilterBasisOfComm (D.ball '' Ioi 0) ⟨_, 1, one_pos, rfl⟩ ?_ ?_ ?_ ?_
  · rintro _ _ ⟨r, hr, rfl⟩ ⟨s, hs, rfl⟩
    exact ⟨_, ⟨min r s, lt_min hr hs, rfl⟩,
      subset_inter (D.ball_mono (min_le_left _ _)) (D.ball_mono (min_le_right _ _))⟩
  · rintro _ ⟨r, hr, rfl⟩
    exact ⟨0, 0, .nil, rfl, hr⟩
  · rintro _ ⟨r, hr, rfl⟩
    refine ⟨_, ⟨r / 2, half_pos hr, rfl⟩, ?_⟩
    rintro _ ⟨_, ⟨m, e, hm, rfl, he⟩, _, ⟨s, c, hs, rfl, hc⟩, rfl⟩
    exact ⟨_, _, hm.add hs, word_add _ _, by linarith⟩
  · rintro _ ⟨r, hr, rfl⟩
    exact ⟨_, ⟨r, hr, rfl⟩, fun g hg ↦ show g⁻¹ ∈ D.ball r by rwa [inv_eq_self]⟩

/-- Translated balls describe all neighborhoods. -/
theorem mem_nhds (g : FreeBoolean X) (U : Set (FreeBoolean X)) :
    U ∈ @nhds _ D.basis.topology g ↔
    ∃ r, 0 < r ∧ ∀ k ∈ D.ball r, g * k ∈ U := by
  rw [(D.basis.nhds_hasBasis g).mem_iff]
  constructor
  · rintro ⟨_, ⟨r, hr, rfl⟩, hs⟩
    exact ⟨r, hr, fun k hk ↦ hs ⟨k, hk, rfl⟩⟩
  · rintro ⟨r, hr, hs⟩
    exact ⟨_, ⟨r, hr, rfl⟩, image_subset_iff.mpr fun _ hk ↦ hs _ hk⟩

/-- The matching topology is metrizable. -/
theorem metrizable : @MetrizableSpace (FreeBoolean X) D.basis.topology := by
  let _ := D.basis.topology
  have : IsTopologicalGroup (FreeBoolean X) := D.basis.isTopologicalGroup
  have : T2Space (FreeBoolean X) := by
    refine (D.basis.t2Space_iff_sInter_subset rfl).mpr ?_
    intro g hg
    obtain ⟨r, hr, hs⟩ := D.safe_exists (support g).val
    obtain ⟨_, _, hm⟩ := perturb hs (show g ∈ D.ball r from hg _ ⟨r, hr, rfl⟩)
    have h := hm.card_le
    rw [FreeBoolean.mul_self, support_one] at h
    simpa using h
  have : (𝓝 (1 : FreeBoolean X)).IsCountablyGenerated := by
    have hb : (𝓝 (1 : FreeBoolean X)).HasBasis (fun _ : ℕ ↦ True)
        (fun n ↦ D.ball ((1 / 2) ^ n)) := by
      constructor
      intro U
      rw [D.mem_nhds]
      simp only [one_mul, true_and]
      constructor
      · rintro ⟨r, hr, h⟩
        obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hr (by norm_num : (1 / 2 : ℝ) < 1)
        exact ⟨n, fun k hk ↦ h k (D.ball_mono hn.le hk)⟩
      · rintro ⟨n, h⟩
        exact ⟨_, by positivity, fun _ hk ↦ h hk⟩
    exact hb.isCountablyGenerated
  let _ : UniformSpace (FreeBoolean X) := IsTopologicalGroup.rightUniformSpace _
  have : IsUniformGroup (FreeBoolean X) := isUniformGroup_of_commGroup
  have : (𝓤 (FreeBoolean X)).IsCountablyGenerated := IsUniformGroup.uniformity_countably_generated
  exact UniformSpace.metrizableSpace

/-- The greedy tests are clopen at every threshold. -/
theorem clopen (r : ℝ) : @IsClopen _ D.basis.topology (D.cut r) := by
  let _ := D.basis.topology
  constructor
  · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro g hg
    obtain ⟨s, hs, hsafe⟩ := D.safe_exists (support g).val
    refine (D.mem_nhds _ _).mpr ⟨s, hs, fun k hk ↦ ?_⟩
    obtain ⟨b, -, hm⟩ := perturb hsafe hk
    rintro ⟨c, hc, h⟩
    obtain ⟨d, hd, h'⟩ := hm.down (support _).nodup hsafe h
    exact hg ⟨d, hd.trans_lt hc, h'⟩
  · rw [isOpen_iff_mem_nhds]
    rintro g ⟨c, hc, h⟩
    obtain ⟨s, hs, hsafe⟩ := D.safe_exists (support g).val
    refine (D.mem_nhds _ _).mpr ⟨min s ((r - c) / 8), lt_min hs (by linarith), fun k hk ↦ ?_⟩
    obtain ⟨m, e, hn, rfl, he⟩ := hk
    obtain ⟨b, hb, hm⟩ := (hn.moves (lt_min_iff.mp he).1.le _).reduce (support g).nodup hsafe
    rw [word_add, word_support] at hm
    obtain ⟨d, hd, h'⟩ := hm.up (support _).nodup hsafe h
    exact ⟨d, by linarith [(lt_min_iff.mp he).2], h'⟩

/-- The matching topology has a clopen base. -/
theorem zeroDim : @ZeroDimensionalSpace (FreeBoolean X) D.basis.topology := by
  let _ := D.basis.topology
  have : IsTopologicalGroup (FreeBoolean X) := D.basis.isTopologicalGroup
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun g U hg hu ↦ ?_
  obtain ⟨r, hr, h⟩ := (D.mem_nhds _ _).mp (hu.mem_nhds hg)
  refine ⟨(fun k ↦ g * k) ⁻¹' D.cut r, (D.clopen r).preimage
    (continuous_const.mul continuous_id), ?_, fun k hk ↦ ?_⟩
  · change g * g ∈ D.cut r
    rw [FreeBoolean.mul_self]
    exact ⟨0, hr, .nil⟩
  · have := h (g * k) (D.cut_subset _ hk)
    rwa [← mul_assoc, FreeBoolean.mul_self, one_mul] at this

end Gauge
end TopologyByExample.OpenProblems.Resolved.Pairing
