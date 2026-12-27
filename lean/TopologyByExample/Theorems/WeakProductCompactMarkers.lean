/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCharacter
public import TopologyByExample.Theorems.Metacompactness

/-!
# Point-finite covers of a punctured compact space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Markers

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y] {p : Y}

/-- A metacompact puncture supplies open markers at the deleted point. -/
theorem of_puncture (h : MetacompactSpace ↥({p}ᶜ : Set Y)) :
    ∃ L : Type, Nonempty (Markers p L) := by
  let Z : Set Y := {p}ᶜ
  choose U V ho hv hx hp hd using fun z : Z ↦
    t2_separation (show z.val ≠ p from z.property)
  let W (z : Z) : Set Z := Subtype.val ⁻¹' U z
  obtain ⟨B, hb, hc, hf, hs⟩ := MetacompactSpace.pointFinite_refinement (range W)
    (forall_mem_range.mpr fun z ↦ (ho z).preimage continuous_subtypeVal)
    (by rw [sUnion_range]; exact eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨z, hx z⟩)
  let P (v : B) := Subtype.val '' v.val
  have hop : IsOpen Z := isClosed_singleton.isOpen_compl
  have hP (v : B) : IsOpen (P v) := hop.isOpenMap_subtypeVal _ (hb _ v.property)
  have ha (v : B) : (P v)ᶜ ∈ 𝓝 p := by
    obtain ⟨_, ⟨z, rfl⟩, he⟩ := hs _ v.property
    refine mem_of_superset ((hv z).mem_nhds (hp z)) ?_
    rintro _ ht ⟨y, hy, rfl⟩
    exact disjoint_left.mp (hd z) (he hy) ht
  have he (y) (hy : y ∈ Z) : y ∈ ⋃ v, P v := by
    obtain ⟨w, hw, hm⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (⟨y, hy⟩ : Z))
    exact mem_iUnion.mpr ⟨⟨w, hw⟩, ⟨y, hy⟩, hm, rfl⟩
  refine ⟨B, ⟨⟨P, hP, ha, fun y ↦ ?_, fun N hn ↦ ?_⟩⟩⟩
  · by_cases hy : y = p
    · subst y
      exact Set.finite_empty.subset fun v hm ↦ (mem_of_mem_nhds (ha v) hm).elim
    refine (hf ⟨y, hy⟩).subset ?_
    rintro v ⟨z, hz, hzy⟩
    exact (Subtype.ext hzy : z = ⟨y, hy⟩) ▸ hz
  obtain ⟨F, hF⟩ := isOpen_interior.isClosed_compl.isCompact.elim_finite_subcover P hP
    (show (interior N)ᶜ ⊆ ⋃ v, P v from
      fun y hy ↦ he y (fun ht ↦ hy ((show y = p from ht).symm ▸ mem_interior_iff_mem_nhds.mpr hn)))
  refine ⟨F, fun y hy ↦ interior_subset ?_⟩
  by_contra h
  obtain ⟨v, hv, hm⟩ := mem_iUnion₂.mp (hF h)
  exact hy v hv hm

end Markers

end TopologyByExample.WeakProduct
