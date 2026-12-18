/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightAttachment
public import TopologyByExample.Operators.Product

/-!
# Regular open neighbourhoods in a right attachment

The trace of a wedge on the open product determines its shadow interval.
The left endpoint is included because the product part of every shadow
neighbourhood extends strictly to the right.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RightAttachment

variable {X : Type*} [TopologicalSpace X]

private theorem plain_trace {U : Set (RightAttachment X)} {A : Set (ℚ × X)}
    (ha : IsRegularOpen A) (hs : plain ⁻¹' U ⊆ A) :
    plain ⁻¹' interior (closure U) ⊆ A := by
  have h := isOpenEmbedding_plain.isOpenMap.preimage_closure_subset_closure_preimage
    (s := U)
  refine (preimage_interior_subset_interior_preimage isOpenEmbedding_plain.continuous).trans
    ((interior_mono (h.trans (closure_mono hs))).trans ?_)
  exact (show interior (closure A) = A from ha).subset

private theorem plain_regular {A : Set (ℚ × X)} (ha : IsRegularOpen A) :
    IsRegularOpen (plain '' A) := by
  have ho := isOpenEmbedding_plain.isOpenMap A ha.isOpen
  have ht : tip ∉ closure (plain '' A) := by
    intro h
    obtain ⟨_, rfl, z, _, hz⟩ := mem_closure_iff.mp h _ open_tip rfl
    cases hz
  refine Subset.antisymm ?_ (interior_maximal subset_closure ho)
  rintro (_ | t | z) h
  · exact (ht (interior_subset h)).elim
  · have hh : IsOpen (interior (closure (plain '' A))) := isOpen_interior
    exact (ht (interior_subset (hh.2 t h).1)).elim
  exact mem_image_of_mem plain (plain_trace ha
    (preimage_image_eq _ isOpenEmbedding_plain.injective).subset h)

variable [Nonempty X]

private theorem tip_regular : IsRegularOpen ({tip} : Set (RightAttachment X)) := by
  have hn : plain ⁻¹' interior (closure ({tip} : Set (RightAttachment X))) ⊆ ∅ :=
    plain_trace isRegularOpen_empty (by simp [preimage])
  refine Subset.antisymm ?_ (interior_maximal subset_closure open_tip)
  rintro (_ | t | z) h
  · exact rfl
  · have hh : IsOpen (interior (closure ({tip} : Set (RightAttachment X)))) := isOpen_interior
    obtain ⟨_, s, hs, _, hp⟩ := hh.2 t h
    obtain ⟨u, hu, hu'⟩ := exists_between hs
    exact (hn (hp (u, Classical.arbitrary X) ⟨hu, hu'⟩)).elim
  exact (hn h).elim

private theorem wedge_regular (q r : ℚ) (hqr : q < r) :
    IsRegularOpen (wedge (X := X) q r) := by
  let A : Set (ℚ × X) := Prod.fst ⁻¹' Ioo q r
  have ha : IsRegularOpen A := by
    change interior (closure (Prod.fst ⁻¹' Ioo q r : Set (ℚ × X))) = _
    rw [← isOpenMap_fst.preimage_closure_eq_closure_preimage continuous_fst,
      ← isOpenMap_fst.preimage_interior_eq_interior_preimage continuous_fst,
      closure_Ioo hqr.ne, interior_Icc]
  have hp : plain ⁻¹' interior (closure (wedge q r)) ⊆ A :=
    plain_trace ha (fun _ hz ↦ plain_mem.mp hz)
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_shadow q r hqr))
  rintro (_ | t | z) h
  · exact tip_mem _ _
  · have hh : IsOpen (interior (closure (wedge (X := X) q r))) := isOpen_interior
    obtain ⟨_, s, hs, _, hv⟩ := hh.2 t h
    have hi : Ioo t s ⊆ Ioo q r :=
      fun u hu ↦ hp (hv (u, Classical.arbitrary X) hu)
    obtain ⟨hl, hr⟩ := (Ioo_subset_Ioo_iff hs).mp hi
    exact shadow_mem.mpr ⟨hl, hs.trans_le hr⟩
  exact plain_mem.mpr (hp h)

/-- Regular open sets in the product, wedges and the tip singleton form a basis. -/
instance semiregular [SemiregularSpace X] : SemiregularSpace (RightAttachment X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  rintro (_ | q | z) V hx hv
  · exact ⟨_, tip_regular, rfl, singleton_subset_iff.mpr hx⟩
  · obtain ⟨ht, r, hr, hs, hp⟩ := hv.2 q hx
    refine ⟨_, wedge_regular q r hr, shadow_mem.mpr ⟨le_rfl, hr⟩, ?_⟩
    rintro _ ((h | ⟨t, hy, rfl⟩) | ⟨w, hw, rfl⟩)
    · exact singleton_subset_iff.mpr ht h
    · exact hs t hy
    exact hp w hw
  obtain ⟨A, ha, hz, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show z ∈ plain ⁻¹' V from hx) hv.1
  exact ⟨_, plain_regular ha, mem_image_of_mem _ hz, image_subset_iff.mpr hs⟩

end TopologyByExample.RightAttachment
