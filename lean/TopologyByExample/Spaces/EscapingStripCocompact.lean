/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Separation.Regular

/-!
# The cocompact topology on a locally compact Hausdorff space

The compact sets of the cocompact topology are exactly the closed sets
of the original topology. The cocompact topology is locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Escaping

/-- A copy of a Hausdorff space with the cocompact topology.
The topology and its Hausdorff proof index the copy so that instance search can
recover both when the underlying type carries several topologies. -/
structure Dual (X : Type) [TopologicalSpace X] [T2Space X] where
  /-- The corresponding point in the original space. -/
  val : X

namespace Dual

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- Change from the original to the cocompact topology. -/
def wrap : X ≃ Dual X := ⟨Dual.mk, Dual.val, fun _ ↦ rfl, fun _ ↦ rfl⟩

private theorem old_open {U : Set (Dual X)} (h : U = ∅ ∨ IsCompact (wrap ⁻¹' Uᶜ)) :
    IsOpen (wrap ⁻¹' U) := by
  rcases h with rfl | h
  · exact isOpen_empty
  exact isClosed_compl_iff.mp h.isClosed

/-- Nonempty open sets have compact complements. -/
instance : TopologicalSpace (Dual X) where
  IsOpen U := U = ∅ ∨ IsCompact (wrap ⁻¹' Uᶜ)
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hu hv := by
    rcases hu with rfl | hu
    · exact Or.inl (empty_inter _)
    rcases hv with rfl | hv
    · exact Or.inl (inter_empty _)
    exact Or.inr (by rw [compl_inter, preimage_union]; exact hu.union hv)
  isOpen_sUnion S h := by
    rcases (⋃₀ S).eq_empty_or_nonempty with he | ⟨x, U, hu, hx⟩
    · exact Or.inl he
    have ho : IsOpen (wrap ⁻¹' ⋃₀ S) := by
      rw [sUnion_eq_biUnion, preimage_iUnion]
      exact isOpen_iUnion fun V ↦ by
        rw [preimage_iUnion]
        exact isOpen_iUnion fun hv ↦ old_open (h V hv)
    have hc := (h U hu).resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hx⟩)
    exact Or.inr (hc.of_isClosed_subset ho.isClosed_compl
      (preimage_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))))

/-- The identity from the original topology to the cocompact one is continuous. -/
theorem continuous : Continuous (wrap (X := X)) :=
  ⟨fun _ h ↦ old_open h⟩

/-- A compact set in the original topology becomes closed. -/
theorem closed {A : Set X} (h : IsCompact A) : IsClosed (wrap.symm ⁻¹' A) :=
  isOpen_compl_iff.mp (Or.inr (by rw [compl_compl]; exact h))

/-- Singletons are compact in the original topology. -/
instance : T1Space (Dual X) where
  t1 x := by
    have he : wrap.symm ⁻¹' ({wrap.symm x} : Set X) = {x} := by
      ext y
      exact wrap.symm.injective.eq_iff
    rw [← he]
    exact closed (isCompact_singleton (x := wrap.symm x))

/-- Every original closed set is compact for the cocompact topology. -/
theorem compact {A : Set X} (h : IsClosed A) : IsCompact (wrap.symm ⁻¹' A) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨∅, empty_subset _⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show wrap x ∈ wrap.symm ⁻¹' A from hx))
  have hk : IsCompact (wrap ⁻¹' (U i)ᶜ) :=
    (ho i).resolve_left (ne_empty_iff_nonempty.mpr ⟨_, hi⟩)
  have hs : IsCompact (wrap.symm ⁻¹' A \ U i) := by
    have hm := (hk.inter_left h).image continuous
    rw [Equiv.image_eq_preimage_symm] at hm
    exact hm
  obtain ⟨F, hf⟩ := hs.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨insert i F, fun y hy ↦ ?_⟩
  by_cases hu : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self .., hu⟩
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hf ⟨hy, hu⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hm⟩

variable [LocallyCompactSpace X]

/-- A compact set for the cocompact topology is originally closed.
At an exterior point intersect finitely many compact neighbourhoods. -/
theorem of_compact {A : Set (Dual X)} (h : IsCompact A) : IsClosed (wrap ⁻¹' A) := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  choose L hl hm hs using fun y : A ↦ exists_compact_subset
    (isOpen_compl_singleton (x := wrap.symm y.val)) (show x ∈ {wrap.symm y.val}ᶜ from
      fun he ↦ hx (show wrap x ∈ A from (show x = wrap.symm y.val from he).symm ▸ y.property))
  let U (y : A) := (wrap.symm ⁻¹' L y)ᶜ
  have hc : A ⊆ ⋃ y, U y :=
    fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, fun h ↦ hs _ h rfl⟩
  obtain ⟨F, hf⟩ := h.elim_finite_subcover U (fun y ↦ (closed (hl y)).isOpen_compl) hc
  refine mem_of_superset ((biInter_mem F.finite_toSet).mpr fun y _ ↦
    mem_interior_iff_mem_nhds.mp (hm y)) ?_
  intro z hz hz'
  obtain ⟨y, hy, hn⟩ := mem_iUnion₂.mp (hf hz')
  exact hn (mem_iInter₂.mp hz y hy)

/-- Compact subsets for the cocompact topology are precisely the original closed sets. -/
theorem compact_iff {A : Set X} : IsCompact (wrap.symm ⁻¹' A) ↔ IsClosed A :=
  ⟨fun h ↦ of_compact h, compact⟩

/-- Local compactness passes to the cocompact topology. -/
instance : LocallyCompactSpace (Dual X) where
  local_compact_nhds x U hu := by
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    have hk : IsCompact (wrap ⁻¹' Vᶜ) :=
      ho.resolve_left (ne_empty_iff_nonempty.mpr ⟨_, hx⟩)
    obtain ⟨L, hl, hs, hm⟩ := exists_compact_between hk
      (isOpen_compl_singleton (x := wrap.symm x)) (fun y hy he ↦ hy (he.symm ▸ hx))
    refine ⟨_, mem_of_superset ((closed hl).isOpen_compl.mem_nhds (x := x) ?_) ?_,
      ?_, compact (isOpen_interior (s := L)).isClosed_compl⟩
    · exact fun h ↦ hm h rfl
    · exact fun y h hi ↦ h (show wrap.symm y ∈ L from interior_subset hi)
    exact fun _ h ↦ hv (by_contra fun hn ↦ h (hs hn))

end Dual

end TopologyByExample.Escaping
