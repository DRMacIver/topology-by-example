/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.StarCovering

/-!
# Star selections in locally countable spaces

Pass to a refinement by countable open sets. A countable selection
from this cover gives a countable selection of points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.StarCover

variable {X : Type*} [TopologicalSpace X]

/-- Locally countable star-Lindelöf spaces are strongly star-Lindelöf. -/
theorem StarLindelof.strongly_of_locallyCountable [LocallyCountableSpace X]
    (h : StarLindelof X) : StronglyStarLindelof X := by
  intro C ho he
  let B := {V : Set X | IsOpen V ∧ V.Countable ∧ ∃ U ∈ C, V ⊆ U}
  have hb : ⋃₀ B = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨U, hu, hx⟩ := covered he x
    obtain ⟨W, hw, hc⟩ := LocallyCountableSpace.out x
    obtain ⟨V, hs, hv, hm⟩ := mem_nhds_iff.mp (Filter.inter_mem hw ((ho _ hu).mem_nhds hx))
    exact mem_sUnion.mpr ⟨V, ⟨hv, hc.mono (hs.trans inter_subset_left), U, hu,
      hs.trans inter_subset_right⟩, hm⟩
  obtain ⟨S, hs, hc, hh⟩ := h B (fun _ hv ↦ hv.1) hb
  refine ⟨⋃₀ S, Countable.sUnion (show S.Countable from hc) (fun _ hv ↦ (hs hv).2.1),
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨V, hv, hx, y, hy, hz⟩ := mem_star.mp (hh.symm.subset (mem_univ x))
  obtain ⟨U, hu, hs⟩ := hv.2.2
  exact mem_star.mpr ⟨U, hu, hs hx, y, hy, hs hz⟩

end TopologyByExample.StarCover
