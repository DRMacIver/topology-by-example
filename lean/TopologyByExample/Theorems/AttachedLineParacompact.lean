/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.CutPointExamples
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Paracompactness and line attachments

A locally finite refinement on the zero section extends over a band with
a separate positive radius on each line. Refine the cover on the individual
lines and discard the part of each refinement in the closed band of half
the radius. The resulting second family is locally finite even at the zero
section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Metric

namespace TopologyByExample.AttachedLines

variable {X ι : Type*} [TopologicalSpace X]

/-- The punctured line at any point is open in the space with attached lines. -/
theorem open_punctured (x : X) :
    IsOpen {p : AttachedLines X | p.base = x ∧ p.height ≠ 0} := by
  refine open_iff.mpr ⟨?_, fun y ↦ ?_⟩
  · simp [preimage, zeroSection]
  by_cases h : y = x
  · simpa [preimage, line, h, compl_def] using
      (isClosed_singleton (x := (0 : ℝ))).isOpen_compl
  simp [preimage, line, h]

private theorem locallyFinite_off {r : X → ℝ} (hr : ∀ x, 0 < r x)
    {W : X → ι → Set ℝ} (hW : ∀ x, LocallyFinite (W x)) :
    LocallyFinite fun i ↦ {p : AttachedLines X | p.height ∈ W p.base i ∧
      r p.base < dist p.height 0} := by
  rintro ⟨x, t⟩
  by_cases ht : t = 0
  · subst t
    let B := {p : AttachedLines X | dist p.height 0 < r p.base}
    have ho : IsOpen B := by
      refine open_iff.mpr ⟨?_, fun y ↦ isOpen_ball (x := (0 : ℝ)) (ε := r y)⟩
      have he : zeroSection ⁻¹' B = univ := eq_univ_of_forall fun y ↦ by
        change dist (0 : ℝ) 0 < r y
        rw [dist_self]
        exact hr y
      rw [he]
      exact isOpen_univ
    refine ⟨B, ho.mem_nhds (show dist (0 : ℝ) 0 < r x by simpa using hr x), ?_⟩
    apply finite_empty.subset
    rintro i ⟨y, hy, hw⟩
    exact (not_lt.mpr hy.2.le hw).elim
  obtain ⟨T, hT, hf⟩ := hW x t
  refine ⟨{p | p.base = x ∧ p.height ≠ 0} ∩ height ⁻¹' T,
    Filter.inter_mem ((open_punctured x).mem_nhds ⟨rfl, ht⟩)
      (continuous_height.continuousAt.preimage_mem_nhds hT), hf.subset ?_⟩
  rintro i ⟨p, hp, ⟨he, _⟩, ht⟩
  exact ⟨p.height, (show p.base = x from he) ▸ hp.1, ht⟩

/-- Attaching a real line at each point preserves and reflects paracompactness. -/
theorem paracompactSpace_iff : ParacompactSpace (AttachedLines X) ↔ ParacompactSpace X := by
  refine ⟨fun _ ↦ closedEmbedding.paracompactSpace, fun h ↦ ⟨?_⟩⟩
  intro α U ho hc
  obtain ⟨V, hv, hcov, hf, hsub⟩ := precise_refinement (fun i ↦ zeroSection ⁻¹' U i)
    (fun i ↦ (ho i).preimage continuous_zeroSection) (by rw [← preimage_iUnion, hc, preimage_univ])
  let A (i : α) := U i ∩ base ⁻¹' V i
  have ha (i) : IsOpen (A i) := (ho i).inter ((hv i).preimage continuous_base)
  have hfa : LocallyFinite A :=
    (hf.preimage_continuous continuous_base).subset (fun _ ↦ inter_subset_right)
  have cover (x : X) : zeroSection x ∈ ⋃ i, A i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
    exact mem_iUnion.mpr ⟨i, hsub i hi, hi⟩
  have band (x : X) : ∃ r > 0, ball (0 : ℝ) r ⊆ line x ⁻¹' ⋃ i, A i :=
    Metric.isOpen_iff.mp ((isOpen_iUnion ha).preimage (continuous_line x)) 0 (cover x)
  choose r hr hb using band
  choose W hw hcw hfw hsw using fun x ↦ precise_refinement (fun i ↦ line x ⁻¹' U i)
    (fun i ↦ (ho i).preimage (continuous_line x)) (by rw [← preimage_iUnion, hc, preimage_univ])
  let B (i : α) := {p : AttachedLines X | p.height ∈ W p.base i ∧
    r p.base / 2 < dist p.height 0}
  have hfb : LocallyFinite B := locallyFinite_off (fun x ↦ half_pos (hr x)) hfw
  have hbo (i) : IsOpen (B i) := by
    refine open_iff.mpr ⟨?_, fun x ↦ ?_⟩
    swap
    · change IsOpen (W x i ∩ {t : ℝ | r x / 2 < dist t 0})
      exact (hw x i).inter (isOpen_lt continuous_const (continuous_id.dist continuous_const))
    have he : zeroSection ⁻¹' B i = ∅ := eq_empty_of_forall_notMem fun x hx ↦ by
      have hx' : r x / 2 < dist (0 : ℝ) 0 := hx.2
      rw [dist_self] at hx'
      exact (half_pos (hr x)).not_gt hx'
    rw [he]
    exact isOpen_empty
  refine ⟨α ⊕ α, Sum.elim A B, Sum.rec ha hbo, eq_univ_of_forall ?_, hfa.sumElim hfb, ?_⟩
  · rintro ⟨x, t⟩
    by_cases ht : r x / 2 < dist t 0
    · obtain ⟨i, hi⟩ := mem_iUnion.mp ((hcw x).symm ▸ mem_univ t : t ∈ ⋃ i, W x i)
      exact mem_iUnion.mpr ⟨Sum.inr i, hi, ht⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hb x (show t ∈ ball (0 : ℝ) (r x) from
      lt_of_le_of_lt (le_of_not_gt ht) (half_lt_self (hr x))) : line x t ∈ ⋃ i, A i)
    exact mem_iUnion.mpr ⟨Sum.inl i, hi⟩
  rintro (i | i)
  · exact ⟨i, inter_subset_left⟩
  exact ⟨i, fun p hp ↦ hsw p.base i hp.1⟩

end TopologyByExample.AttachedLines
