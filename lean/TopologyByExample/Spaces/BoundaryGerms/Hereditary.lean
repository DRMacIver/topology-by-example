/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Levels
public import TopologyByExample.Theorems.BoundaryGerms.Separable
public import TopologyByExample.Spaces.BoundaryGerms.Obstructions

/-!
# All uncountable closed subsets fail hereditary normality

Each uncountable closed subset contains a countable set
with uncountable ordinary closure. The new points already
at a single higher rank force a separable subspace that is
neither normal nor countably paracompact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

variable (D : Assignment)

theorem obstruction {F : Set D.Layer} (hc : IsClosed F) (hu : ¬ F.Countable) :
    ∃ S ⊆ F, SeparableSpace S ∧ (¬ NormalSpace S) ∧ ¬ CountablyParacompactSpace S := by
  have h : ¬ (D.put ⁻¹' F).Countable := by
    intro h
    refine hu ((h.image D.put).mono ?_)
    exact fun x hx ↦ ⟨D.forget x, hx, rfl⟩
  obtain ⟨T, ht, hs, hd⟩ := exists_countable_dense_subset (D.put ⁻¹' F)
  have hn : ¬ (closure T).Countable := fun hc ↦ h (hc.mono hd)
  have he : T.Nonempty := ne_empty_iff_nonempty.mp fun e ↦ hn (by simp [e])
  obtain ⟨s, rfl⟩ := ht.exists_eq_range he
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range (D.rank ∘ s))
  obtain ⟨α, hα⟩ := exists_gt β
  obtain ⟨E, hE, hsub, hcard⟩ := D.discrete_limits ⟨s, hn⟩ (α := α)
    (fun n ↦ lt_of_le_of_lt (hβ (mem_range_self n)) hα)
  obtain ⟨S, hs', hh⟩ := separable_obstruction (countable_range _) hE hsub hcard
  refine ⟨S, hs'.trans (closure_minimal ?_ hc), hh⟩
  rintro _ ⟨n, rfl⟩
  exact hs (mem_range_self n)

theorem not_completely_normal : ¬ CompletelyNormalSpace D.Layer := by
  have := D.uncountable
  obtain ⟨S, -, -, hn, -⟩ := D.obstruction isClosed_univ not_countable_univ
  exact fun h ↦ hn (completelyNormalSpace_iff_forall_normalSpace.mp h S)

end Assignment

end TopologyByExample.BoundaryGerms
