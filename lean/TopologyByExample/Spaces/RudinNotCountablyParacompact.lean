/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinCone
public import TopologyByExample.Theorems.Paracompactness

/-!
# Rudin's space is not countably paracompact

Every sequence of open neighbourhoods of the decreasing closed tails has a
common point. The point is obtained by bounding the countably many cones in
the first stratum. This proves the obstruction in Section II of Rudin's paper.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Any sequence of open neighbourhoods of Rudin's decreasing closed tails has
nonempty intersection. -/
theorem iInter_open_closedTail_nonempty (U : ℕ → Set Space)
    (hU : ∀ n, IsOpen (U n)) (hDU : ∀ n, closedTail n ⊆ U n) :
    (⋂ n, U n).Nonempty := by
  classical
  choose f hf hcone using fun n ↦ exists_cone_of_closedTail (hU n) n (hDU n)
  obtain ⟨x, hx, hfx⟩ := exists_stratum_above (n := 1) le_rfl
    (ι := ℕ) (by simp) (fun i k ↦ ordinal ((f i).coord k)) (by
      intro i k hk
      simpa only [top, ordinal_coordinate] using ordinal_lt_ordinal.2 ((hf i).2 k hk))
  refine ⟨x, mem_iInter.2 fun n ↦ hcone n x hx (fun k hk ↦ ?_)⟩
  exact ordinal_lt_ordinal.1 (hfx n k hk)

/-- **Rudin's obstruction.** The space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  intro h
  let := h
  obtain ⟨U, hUo, hDU, -, hcl⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
      isClosed_closedTail closedTail_antitone iInter_closedTail
  obtain ⟨x, hx⟩ := iInter_open_closedTail_nonempty U hUo hDU
  have hxcl : x ∈ ⋂ n, closure (U n) := mem_iInter.2 fun n ↦ subset_closure (mem_iInter.1 hx n)
  simp only [hcl, mem_empty_iff_false] at hxcl

end TopologyByExample.RudinDowker
