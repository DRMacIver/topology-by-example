/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxBaire
public import TopologyByExample.Spaces.BranchBoxLevels
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Local countability, weak Lindelöfness and convergent sequences in branch powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open Cardinal

variable (A : Set Branch)

theorem not_locally_countable : ¬LocallyCountableSpace (Space A) := by
  intro h
  have := LocallyCountableSpace.of_embedding (closed_pack A 0).isEmbedding
  have hle := mk_le_aleph0_iff.mpr (LocallyCountableSpace.countable (X := Branch))
  rw [branches] at hle
  exact aleph0_lt_continuum.not_ge hle

theorem sequence : HasNontrivialConvergentSequence (Space A) := by
  let f : ℕ → Branch := fun n i ↦ if i = n then 1 else 0
  have hi : Injective f := by
    intro n m e
    by_contra h
    have := congrFun e n
    simp [f, h] at this
  have hc : Tendsto f atTop (𝓝 0) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    simp [f, hn.ne]
  exact ⟨_, _, (closed_pack A 0).injective.comp hi,
    (continuous_pack A 0).continuousAt.tendsto.comp hc⟩

theorem not_weakly_lindelof : ¬WeaklyLindelofSpace (Space A) := by
  intro h
  let U : floorSet A → Set (Space A) := fun x ↦ {x.val} ∪ (floorSet A)ᶜ
  have ho (x : floorSet A) : IsOpen (U x) :=
    (isolated A x.property).union (floor_clopen A).isClosed.isOpen_compl
  have hc (x : Space A) : ∃ i, x ∈ U i := by
    by_cases hx : x ∈ floorSet A
    · exact ⟨⟨x, hx⟩, Or.inl rfl⟩
    exact ⟨⟨base A 0, fun _ ↦ rfl⟩, Or.inr hx⟩
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim U ho hc
  have he : s = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hm⟩ := hd.inter_open_nonempty _ (isolated A x.property)
      (singleton_nonempty _)
    obtain ⟨z, hz, hzy⟩ := mem_iUnion₂.mp hm
    obtain rfl := mem_singleton_iff.mp hy
    have : x = z := Subtype.ext (hzy.resolve_right (not_not_intro x.property))
    exact this.symm ▸ hz
  rw [he] at hs
  exact aleph0_lt_continuum.not_ge ((floor_large A).trans
    (mk_le_aleph0_iff.mpr (countable_univ_iff.mp hs)))

end TopologyByExample.BranchBox
