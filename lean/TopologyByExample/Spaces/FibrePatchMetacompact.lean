/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchRefinement
public import TopologyByExample.Theorems.TinyBundle027

/-!
# Countable metacompactness for all labels

Finite initial unions of the closed refinement give complements
of the required open supersets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set TopologicalSpace

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  {M : System Y}
variable [Countable Y] [T2Space Y]

theorem Rich.countably_metacompact (h : M.Rich) : CountablyMetacompactSpace M.Space := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hf ha he
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨W, hw, hp, hc⟩ := h.refinement hf he
  obtain ⟨U, hu, -⟩ := hc (M.point (default, y))
  obtain ⟨u, rfl⟩ := hw.exists_eq_range ⟨U, hu⟩
  let S := fun n ↦ {i | i ≤ n ∧ Disjoint (u i) (F n)}
  let V := fun n ↦ (⋃ i ∈ S n, u i)ᶜ
  have hv (n : ℕ) : IsOpen (V n) := by
    have hs : (S n).Finite := (finite_Iic n).subset fun i hi ↦ hi.1
    exact (hs.isClosed_biUnion fun i _ ↦ (hp _ (mem_range_self i)).1).isOpen_compl
  refine ⟨V, hv, ?_, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · intro n x hx hxu
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxu
    exact disjoint_left.mp hi.2 hxi hx
  obtain ⟨_, ⟨i, rfl⟩, hxi⟩ := hc x
  obtain ⟨j, hj⟩ := (hp _ (mem_range_self i)).2.2
  have ho := mem_iInter.mp hx (max i j)
  exact ho (mem_iUnion₂.mpr
    ⟨i, ⟨le_max_left _ _, hj.mono_right (ha (le_max_right i j))⟩, hxi⟩)

end TopologyByExample.FibrePatches.System
