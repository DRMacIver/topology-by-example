/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PerfectMetacompact
public import TopologyByExample.Spaces.KatetovSubspace

/-!
# Countable metacompactness of Katětov's subspace

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.KatetovSubspace

/-- Katětov's subspace is countably metacompact for every free ultrafilter parameter. -/
theorem countablyMetacompactSpace {v : Ultrafilter ℕ} (hv : (v : Filter ℕ) ≤ cofinite) :
    CountablyMetacompactSpace (KatetovSubspace v) := by
  apply countablyMetacompactSpace_of_closed_discrete_countable_compl
    (D := {x : KatetovSubspace v | x.val ∉ range pure})
    isOpen_setOf_mem_range_pure.isClosed_compl
  · refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun x hx ↦ ?_
    obtain ⟨r, hr, hrx⟩ : ∃ r, Irrational r ∧ point v r = x.val :=
      (mem_katetovSet.1 x.property).resolve_left fun ⟨k, hk⟩ ↦ hx ⟨k, hk.symm⟩
    refine ⟨Subtype.val ⁻¹' {u | range (code r) ∈ u},
      (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, ?_⟩
    ext y
    refine ⟨fun ⟨hy, hyp⟩ ↦ Subtype.ext ((eq_of_mem_of_notMem_range_pure hv hy hyp).trans hrx),
      ?_⟩
    rintro rfl
    exact ⟨by simp [← hrx, range_code_mem], hx⟩
  · apply (countable_range (nat v)).mono
    intro x hx
    have hx' : x.val ∈ range pure := not_not.mp hx
    obtain ⟨k, hk⟩ := hx'
    exact ⟨k, Subtype.ext hk⟩

/-- The canonical Katětov subspace is countably metacompact. -/
theorem countablyMetacompactSpace_hyperfilter :
    CountablyMetacompactSpace (KatetovSubspace (hyperfilter ℕ)) :=
  countablyMetacompactSpace hyperfilter_le_cofinite

end TopologyByExample.KatetovSubspace
