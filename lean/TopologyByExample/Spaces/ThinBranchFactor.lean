/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchDegree
public import TopologyByExample.Spaces.ThinBranchProjection
public import TopologyByExample.Spaces.NarrowPFactor

/-!
# Real factorization is equivalent to thinness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP NarrowP
open scoped symmDiff

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

/-- A first countable Hausdorff image sees only a countable alphabet. -/
theorem Thin.controls (h : Thin B) {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y]
    [T1Space Y] {f : Space B → Y} (hf : Continuous f) :
    ∃ S : Set I, S.Countable ∧ ∀ x, f x = f (projection S x) := by
  have := lindelof_iff.mpr h
  choose L hl hs using fun x ↦ alphabet_nhds
    ((PSpace.isOpen_fiber hf (f x)).mem_nhds (show x ∈ f ⁻¹' {f x} from rfl))
  obtain ⟨D, hd, hc⟩ := isLindelof_univ.elim_countable_subcover
    (fun x ↦ box x (over (L x))) (fun x ↦ (box_clopen x (over_countable (hl x))).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_box⟩)
  let S := ⋃ x ∈ D, L x
  refine ⟨S, hd.biUnion fun x _ ↦ hl x, fun x ↦ ?_⟩
  obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp (hc (mem_univ x))
  have ha : projection S x ∈ box y (over (L y)) := by
    intro t ht
    have ht' : t ∈ over S := over_mono (fun _ h ↦ mem_biUnion hy h) ht
    exact ⟨fun hm ↦ (he t ht).mp hm.1, fun hm ↦ ⟨(he t ht).mpr hm, ht'⟩⟩
  exact (show f x = f y from hs y he).trans (Eq.symm (hs y ha))

theorem Thin.factor (h : Thin B) : RFactorizableGroup (Space B) := by
  intro f hf
  obtain ⟨S, hs, he⟩ := h.controls hf
  let p := projection (B := B) S
  have : Countable p.range := h.countable_projection hs
  have : PSpace p.range := PSpace.subtype (Set.range p)
  have : DiscreteTopology p.range := PSpace.discreteTopology_of_countable
  exact ⟨_, inferInstance, inferInstance, p.rangeRestrict, fun z ↦ f z.val, inferInstance,
    inferInstance, inferInstance, (continuous_projection S).subtype_mk _,
    p.rangeRestrict_surjective, hf.comp continuous_subtypeVal, he⟩

theorem thin_of_narrow (h : IsNarrow (Space B)) : Thin B := by
  intro S hs
  let U := box (1 : Space B) (over S)
  obtain ⟨C, hc, ht⟩ := h U (box_clopen _ (over_countable hs)).isOpen mem_box
  apply le_aleph0_iff_set_countable.mp
  apply (found hs (C := C) _).trans hc.le_aleph0
  intro x
  obtain ⟨c, hC, hx⟩ := ht x
  apply subset_closure
  refine mem_iUnion₂.mpr ⟨c, hC, fun t h ↦ ?_⟩
  have hn : t ∉ c.val ∆ x.val := fun hm ↦ (hx t h).mp hm
  rw [mem_symmDiff] at hn
  tauto

theorem factor_iff : RFactorizableGroup (Space B) ↔ Thin B :=
  ⟨fun h ↦ thin_of_narrow (narrow_of_factor h), Thin.factor⟩

theorem narrow_iff : IsNarrow (Space B) ↔ Thin B :=
  ⟨thin_of_narrow, fun h ↦ narrow_of_factor h.factor⟩

end TopologyByExample.ThinBranch
