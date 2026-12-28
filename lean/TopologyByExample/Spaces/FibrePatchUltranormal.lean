/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchRefinement
public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.Order.Disjointed

/-!
# Clopen separation for regular labels

Disjointizing the clopen refinement of the two complements gives
the required clopen separation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set TopologicalSpace Filter Topology

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  {M : System Y}
variable [Countable Y] [T2Space Y] [RegularSpace Y]

theorem Rich.ultranormal (h : M.Rich) : UltranormalSpace M.Space := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  constructor
  intro A B ha hb hd
  let F := fun n : ℕ ↦ if n % 2 = 0 then A else B
  have hf (n : ℕ) : IsClosed (F n) := by unfold F; split <;> assumption
  have hE : ⋂ n, F n = ∅ := eq_empty_of_forall_notMem fun x hx ↦
    disjoint_left.mp hd (mem_iInter.mp hx 0) (mem_iInter.mp hx 1)
  obtain ⟨W, hw, hp, hc⟩ := h.refinement hf hE
  obtain ⟨U, hu, -⟩ := hc (M.point (default, y))
  obtain ⟨u, rfl⟩ := hw.exists_eq_range ⟨U, hu⟩
  have ho (n : ℕ) : IsOpen (disjointed u n) := by
    rw [disjointed_apply, Finset.sup_eq_iSup]
    exact ((hp _ (mem_range_self n)).2.1 inferInstance).sdiff
      (isClosed_biUnion_finset fun i _ ↦ (hp _ (mem_range_self i)).1)
  have hv (x : M.Space) : ∃ n, x ∈ disjointed u n := by
    rw [← mem_iUnion, iUnion_disjointed]
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨i, hi⟩
  let V := ⋃ n, ⋃ (_ : Disjoint (u n) B), disjointed u n
  refine ⟨V, ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
    isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ho n⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hi⟩ := hv x
    refine mem_of_superset ((ho i).mem_nhds hi) fun y hy hy' ↦ ?_
    obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp hy'
    by_cases h : i = j
    · exact hx (mem_iUnion₂.mpr ⟨i, h.symm ▸ hj, hi⟩)
    exact disjoint_left.mp (disjoint_disjointed u h) hy hj'
  · intro x hx
    obtain ⟨i, hi⟩ := hv x
    obtain ⟨n, hn⟩ := (hp _ (mem_range_self i)).2.2
    refine mem_iUnion₂.mpr ⟨i, ?_, hi⟩
    unfold F at hn
    split at hn
    · exact (disjoint_left.mp hn (disjointed_le u i hi) hx).elim
    exact hn
  intro y hy hV
  obtain ⟨n, hn, hm⟩ := mem_iUnion₂.mp hV
  exact disjoint_left.mp hn (disjointed_le u n hm) hy

end TopologyByExample.FibrePatches.System
