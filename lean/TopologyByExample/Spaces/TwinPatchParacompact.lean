/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchCover
public import TopologyByExample.Theorems.SparseTwin059

/-!
# Countable paracompactness of rich patch systems

A finite initial segment of a clopen refinement gives a clopen
expansion of each member of a decreasing sequence of closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.System

open Set

variable {M : System}

theorem paracompact_of_refinements
    (h : ∀ F : ℕ → Set M.Space, (∀ n, IsClosed (F n)) → Antitone F →
      ⋂ n, F n = ∅ → M.Refines F) : CountablyParacompactSpace M.Space := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hf ha he
  obtain ⟨W, hw, hp, hc⟩ := h F hf ha he
  obtain ⟨U, hu, -⟩ := hc (M.point default)
  obtain ⟨u, rfl⟩ := hw.exists_eq_range ⟨U, hu⟩
  let S := fun n ↦ {i | i ≤ n ∧ Disjoint (u i) (F n)}
  let V := fun n ↦ (⋃ i ∈ S n, u i)ᶜ
  have hv (n : ℕ) : IsClopen (V n) := by
    have hs : (S n).Finite := (finite_Iic n).subset fun i hi ↦ hi.1
    exact (hs.isClopen_biUnion fun i _ ↦ (hp _ (mem_range_self i)).1).compl
  refine ⟨V, fun n ↦ (hv n).2, ?_, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · intro n x hx hxu
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxu
    exact disjoint_left.mp hi.2 hxi hx
  obtain ⟨_, ⟨i, rfl⟩, hxi⟩ := hc x
  obtain ⟨j, hj⟩ := (hp _ (mem_range_self i)).2
  have ho := mem_iInter.mp hx (max i j)
  rw [(hv _).1.closure_eq] at ho
  exact ho (mem_iUnion₂.mpr
    ⟨i, ⟨le_max_left _ _, hj.mono_right (ha (le_max_right i j))⟩, hxi⟩)

theorem Rich.countably_paracompact (h : M.Rich) : CountablyParacompactSpace M.Space :=
  paracompact_of_refinements fun _ hf ha he ↦ clopen_cover hf he (h.decreasing ha hf he)

theorem Refinement.countably_paracompact (h : M.Refinement) :
    CountablyParacompactSpace M.Space :=
  paracompact_of_refinements fun F hf _ he ↦ h F hf he

end TopologyByExample.TwinPatches.System
