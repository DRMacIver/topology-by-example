/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCompactMarkers

/-!
# An exact criterion for markers on compact Hausdorff spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Markers

variable {Y L : Type} [TopologicalSpace Y] {p : Y}

theorem hit [T1Space Y] (M : Markers p L) {x : Y} (hx : x ≠ p) :
    ∃ l, x ∈ M.patch l := by
  obtain ⟨F, hf⟩ := M.detects _ ((isClosed_singleton (x := x)).isOpen_compl.mem_nhds
    (show p ∈ ({x} : Set Y)ᶜ from Ne.symm hx))
  by_contra! h
  exact hf x (fun l _ ↦ h l) rfl

theorem puncture [T1Space Y] [CompactSpace Y] (M : Markers p L) :
    MetacompactSpace ↥({p}ᶜ : Set Y) := by
  classical
  let Z : Set Y := {p}ᶜ
  have hk (l) : IsCompact ((Subtype.val : Z → Y) ⁻¹' closure (M.patch l)) := by
    refine IsInducing.subtypeVal.isCompact_preimage' isClosed_closure.isCompact ?_
    rw [Subtype.range_val]
    intro y hy (he : y = p)
    subst y
    obtain ⟨_, hn, hm⟩ := mem_closure_iff_nhds.mp hy _ (M.away l)
    exact hn hm
  constructor
  intro U ho hc
  have hh : ⋃ u : U, u.val = univ := by rw [← sUnion_eq_iUnion]; exact hc
  choose F hf using fun l ↦ (hk l).elim_finite_subcover (fun u : U ↦ u.val)
    (fun u ↦ ho _ u.property) (by rw [hh]; exact subset_univ _)
  let g (l) (u : U) := u.val ∩ Subtype.val ⁻¹' M.patch l
  let V := ⋃ l, g l '' (F l : Set U)
  refine ⟨V, fun v hv ↦ ?_, eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_, fun v hv ↦ ?_⟩
  · obtain ⟨l, u, _, rfl⟩ := mem_iUnion.mp hv
    exact (ho _ u.property).inter ((M.isOpen l).preimage continuous_subtypeVal)
  · obtain ⟨l, hl⟩ := hit M (x := z.val) z.property
    obtain ⟨u, hu, hm⟩ := mem_iUnion₂.mp (hf l (show z ∈ Subtype.val ⁻¹' closure (M.patch l)
      from subset_closure hl))
    exact mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨l, u, hu, rfl⟩, hm, hl⟩
  · have ht := (M.finite z.val).biUnion fun l _ ↦ (F l).finite_toSet.image (g l)
    refine (ht.preimage
      (show Function.Injective (Subtype.val : V → _) from Subtype.val_injective).injOn).subset ?_
    rintro ⟨v, hv⟩ hz
    obtain ⟨l, u, hu, rfl⟩ := mem_iUnion.mp hv
    exact mem_iUnion₂.mpr ⟨l, hz.2, u, hu, rfl⟩
  obtain ⟨l, u, _, rfl⟩ := mem_iUnion.mp hv
  exact ⟨u.val, u.property, inter_subset_left⟩

theorem compact_iff [T2Space Y] [CompactSpace Y] [Infinite L] :
    Nonempty (Markers p L) ↔ Based p L ∧ MetacompactSpace ↥({p}ᶜ : Set Y) := by
  refine ⟨fun ⟨M⟩ ↦ ⟨M.based, M.puncture⟩, fun h ↦ ?_⟩
  obtain ⟨_, ⟨M⟩⟩ := of_puncture h.2
  exact M.shrink h.1

end Markers

end TopologyByExample.WeakProduct
