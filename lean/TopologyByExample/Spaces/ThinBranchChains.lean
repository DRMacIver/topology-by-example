/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchKurepa
public import TopologyByExample.Spaces.ThinBranchCalibration

/-!
# The Lindelöf criterion for spaces of initial chains

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

/-- The point belonging to a finite node. -/
def node (B : Set (ℕ → I)) (t : Node I) : Row (chains B) :=
  ⟨initial t, Or.inl (mem_range_self _)⟩

theorem chain_lindelof (h : Thin B) : LindelofSpace (Row (chains B)) := by
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι U ho hc
  choose i hi using fun x ↦ mem_iUnion.mp (hc (mem_univ x))
  choose K hk ht using fun t ↦ isOpen_iff.mp (ho _) _ (hi (node B t))
  obtain ⟨S, hs, he⟩ := calibrate K hk
  let C := {x ∈ B | range x ⊆ S}
  have := (h _ hs).to_subtype
  let f (x : C) : Row (chains B) := ⟨path x, Or.inr (mem_image_of_mem _ x.property.1)⟩
  refine ⟨(i ∘ node B) '' over S ∪ range (i ∘ f),
    ((over_countable hs).image _).union (countable_range _), fun x _ ↦ mem_iUnion₂.mpr ?_⟩
  rcases restrict_chains x.mem S with ⟨t, hts, hy⟩ | ⟨y, hy, hrs, hxy⟩
  · exact ⟨_, Or.inl (mem_image_of_mem _ hts), ht t (hy.mono (he t hts))⟩
  let z : C := ⟨y, hy, hrs⟩
  have hx : x = f z := Row.ext hxy
  exact ⟨_, Or.inr (mem_range_self z), hx.symm ▸ hi (f z)⟩

theorem chain_lindelof_iff :
    LindelofSpace (Row (chains B)) ↔ Thin B :=
  ⟨fun _ ↦ thin_of_lindelof (F := chains B)
    (fun _ hx ↦ Or.inr (mem_image_of_mem _ hx)), chain_lindelof⟩

theorem chain_kurepa_iff : Kurepa (chains B) ↔ Thin B := by
  refine ⟨fun h ↦ thin_of_kurepa h (fun _ hx ↦ Or.inr (mem_image_of_mem _ hx)), ?_⟩
  intro h
  have := chain_lindelof h
  exact traces_of_lindelof

theorem path_kurepa_iff : Kurepa (path '' B) ↔ Thin B := by
  refine ⟨fun h ↦ thin_of_kurepa h (fun _ hx ↦ mem_image_of_mem _ hx), ?_⟩
  exact fun h K hk ↦ (chain_kurepa_iff.mpr h K hk).mono (image_mono subset_union_right)

end TopologyByExample.ThinBranch
