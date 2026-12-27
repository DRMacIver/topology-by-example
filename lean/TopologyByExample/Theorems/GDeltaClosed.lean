/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.GDeltaFunctor
public import TopologyByExample.Theorems.GDeltaCover
public import TopologyByExample.Theorems.GDeltaLindelof

/-!
# Closed maps between Gδ modifications

A closed map with compact fibres gives a closed map after Gδ
modification when each fibre still has a Lindelöf topology.
To find a neighbourhood of a fibre, first interpolate by a Gδ set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.GDeltaModification

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A test for the modification of an arbitrary subspace. -/
theorem isLindelof_preimage_iff {S : Set X} :
    IsLindelof (val ⁻¹' S) ↔ LindelofGDeltaModification S := by
  rw [← range_subtypeVal, ← image_univ,
    ← (embedding IsEmbedding.subtypeVal).isLindelof_iff, isLindelof_univ_iff]

/-- Compact sets with Lindelöf modification have basic neighbourhoods
inside each open neighbourhood in the modification. -/
theorem compact_neighbourhood {K : Set X} (hk : IsCompact K) (hl : LindelofGDeltaModification K)
    {U : Set (GDeltaModification X)} (ho : IsOpen U) (hs : val ⁻¹' K ⊆ U) :
    ∃ H : Set X, IsGδ H ∧ K ⊆ H ∧ val ⁻¹' H ⊆ U := by
  choose V hv hx he using fun x : K ↦
    isOpen_iff.mp ho (mk x.val) (hs x.property)
  obtain ⟨I, hi, hc⟩ := (isLindelof_preimage_iff.mpr hl).elim_countable_subcover
    (fun x ↦ val ⁻¹' V x) (fun x ↦ isOpen_preimage (hv x))
    (fun p hp ↦ mem_iUnion.mpr ⟨⟨p.val, hp⟩, hx _⟩)
  have hK : K ⊆ ⋃₀ (V '' I) := by
    intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc (a := mk x) hx)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hi, hxi⟩
  obtain ⟨H, hh, ht, hs⟩ := GDeltaCover.exists_intermediate hk (hi.image V)
    (forall_mem_image.mpr fun x _ ↦ hv x) hK
  refine ⟨H, hh, ht, fun p hp ↦ ?_⟩
  obtain ⟨_, ⟨i, -, rfl⟩, hm⟩ := mem_sUnion.mp (hs hp)
  exact he i hm

/-- Closed maps with compact fibres having Lindelöf modification
remain closed after modifying both spaces. -/
theorem closedMap {f : X → Y} (hf : IsClosedMap f)
    (hk : ∀ y, IsCompact (f ⁻¹' {y}))
    (hl : ∀ y, LindelofGDeltaModification (f ⁻¹' {y})) :
    IsClosedMap (liftMap f) := by
  intro C hc
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun p hp ↦ ?_)
  have hs : val ⁻¹' (f ⁻¹' {p.val}) ⊆ Cᶜ := fun x hx h ↦ hp ⟨x, h, injective hx⟩
  obtain ⟨G, hg, ha, he⟩ := compact_neighbourhood (hk _) (hl _) hc.isOpen_compl hs
  obtain ⟨V, hv, rfl⟩ := hg.eq_iInter_nat
  refine ⟨⋂ n, (f '' (V n)ᶜ)ᶜ, IsGδ.iInter fun n ↦
    (hf _ (hv n).isClosed_compl).isOpen_compl.isGδ, mem_iInter.mpr fun n ↦ ?_, ?_⟩
  · rintro ⟨x, hx, hx'⟩
    exact hx (mem_iInter.mp (ha hx') n)
  rintro _ hp' ⟨x, hx, rfl⟩
  refine he (a := x) (mem_iInter.mpr fun n ↦ ?_) hx
  exact by_contra fun hn ↦
    (mem_iInter.mp (show f x.val ∈ ⋂ n, (f '' (V n)ᶜ)ᶜ from hp') n) ⟨x.val, hn, rfl⟩

omit [TopologicalSpace Y] in
/-- The lifted fibres carry the same modified topology. -/
theorem isLindelof_fibre {f : X → Y} {y : GDeltaModification Y}
    (h : LindelofGDeltaModification (f ⁻¹' {y.val})) :
    IsLindelof (liftMap f ⁻¹' {y}) := by
  have he : liftMap f ⁻¹' {y} = val ⁻¹' (f ⁻¹' {y.val}) := by
    ext x
    exact ⟨fun h ↦ congrArg val h, fun h ↦ injective h⟩
  rw [he]
  exact isLindelof_preimage_iff.mpr h

end TopologyByExample.GDeltaModification
