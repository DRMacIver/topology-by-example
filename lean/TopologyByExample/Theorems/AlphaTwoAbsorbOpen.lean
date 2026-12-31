/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaGroupSelection
public import TopologyByExample.Theorems.AlphaGame
import TopologyByExample.Theorems.CoverPairs
import TopologyByExample.Theorems.ParacompactRelative
import TopologyByExample.Theorems.SparseTwin021
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.FrechetAlpha

/-!
# Sequentially open neighbourhoods with compact closure in groups

For a strategically k-Menger group with α₄ the game gives a relatively
compact set absorbing convergence. Sequential closure of its complement
is already sequentially closed by α₄ and translations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Absorber

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

open CoverGames

/-- A sequentially open set containing the identity lies inside a compact set. -/
theorem compact_neighbourhood [T2Space G] [Space .four G] (h : Wins .compact .fin .history G) :
    ∃ U C : Set G, 1 ∈ U ∧ IsSeqClosed Uᶜ ∧ U ⊆ C ∧ IsCompact C := by
  have : AdmitsTopologicalGroupStructure G := ⟨inferInstance, inferInstance⟩
  have : CompletelyRegularSpace G := completelyRegularSpace_of_admitsGroup
  have : LindelofSpace G := menger_lindelof h.selection.point_finite
  obtain ⟨V, hv, hx, he⟩ := relative_absorption h (1 : G)
  let U := (seqClosure Vᶜ)ᶜ
  have hu : (1 : G) ∈ U := by
    rintro ⟨s, hs, ht⟩
    have hf : (range s).Finite := (he _ (converges_range ht)).subset <| by
      rintro _ ⟨n, rfl⟩
      exact ⟨mem_range_self n, hs n⟩
    obtain ⟨n, hn⟩ := hf.isClosed.mem_of_tendsto ht
      (Eventually.of_forall fun _ ↦ mem_range_self _)
    exact hs n (hn.symm ▸ hx (mem_saturation_singleton _))
  refine ⟨U, closure V, hu, ?_, ?_, hv.isCompact_closure_of_paracompact⟩
  · simpa only [U, compl_compl] using isSeqClosed_seqClosure_of_group (Vᶜ : Set G)
  exact (compl_subset_compl.mpr subset_seqClosure |>.trans
    (show Vᶜᶜ ⊆ V from by simp)).trans subset_closure

end TopologyByExample.Alpha.Absorber
