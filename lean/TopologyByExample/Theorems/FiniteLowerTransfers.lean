/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLowerCore
import Mathlib.Order.Preorder.Finite

/-!
# Order and compactness criteria for finite lower hyperspaces

The finite lower hyperspace is T₀ precisely over a T₁ base. Its bounded directed families
then have greatest elements. This characterises when the hyperspace is a d-space and
when it is Scott. We also prove reflection of compactness and preservation of weak
local compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteLower

variable {X : Type*}

/-- The finite lower hyperspace is finite precisely when the base is. -/
theorem finite_iff : Finite (FiniteLower X) ↔ Finite X := by
  refine ⟨fun _ ↦ Finite.of_injective _ one_injective, fun _ ↦ ?_⟩
  exact Finite.of_injective (fun A : FiniteLower X ↦ (A.val : Set X))
    fun _ _ h ↦ FiniteLower.ext (Finset.coe_injective h)

variable [TopologicalSpace X]

/-- Distinguishing singletons from doubletons forces the base to be T₁. -/
theorem t1Space_of_t0Space [T0Space (FiniteLower X)] : T1Space X := by
  classical
  apply t1Space_iff_specializes_imp_eq.mpr
  intro x y h
  have hs : join (one x, one x) ⤳ join (one x, one y) :=
    (specializes_refl (one x) |>.prod (h.map cont_one)).map cont_join
  have he : join (one x, one y) = one x := by
    rw [show join (one x, one x) = one x from FiniteLower.ext (Finset.union_self _)] at hs
    exact (specLE_iff_specializes.mpr hs).antisymm (upward Finset.subset_union_left)
  have hy : y ∈ (join (one x, one y)).val :=
    Finset.mem_union_right _ (Finset.mem_singleton_self _)
  rw [he] at hy
  exact (Finset.mem_singleton.mp hy).symm

/-- A bounded directed family of finite sets has a greatest member. -/
theorem exists_greatest [T1Space X] {D : Set (FiniteLower X)} (hne : D.Nonempty)
    (hd : DirectedOn SpecLE D) {B : Finset X} (hb : ∀ A ∈ D, A.val ⊆ B) :
    ∃ A ∈ D, ∀ C ∈ D, SpecLE C A := by
  classical
  have hf : (val '' D).Finite := B.powerset.finite_toSet.subset (by
    rintro _ ⟨A, ha, rfl⟩
    exact Finset.mem_powerset.mpr (hb A ha))
  obtain ⟨A, ha, hm⟩ := hf.exists_maximalFor' val D hne
  refine ⟨A, ha, fun C hc ↦ ?_⟩
  obtain ⟨G, hg, hag, hcg⟩ := hd A ha C hc
  exact hcg.trans (upward (hm hg (specLE_iff.mp hag)))

/-- The finite lower hyperspace is a d-space exactly over a finite T₁ space. -/
theorem dSpace_iff : DSpace (FiniteLower X) ↔ T1Space X ∧ Finite X := by
  constructor
  · intro h
    have : T0Space (FiniteLower X) := h.t0
    have : T1Space X := t1Space_of_t0Space
    exact ⟨this, not_infinite_iff_finite.mp fun _ ↦ not_dSpace h⟩
  rintro ⟨_, h⟩
  let _ := Fintype.ofFinite X
  refine ⟨inferInstance, fun D hn hd ↦ ?_⟩
  obtain ⟨A, ha, hg⟩ := exists_greatest hn hd (B := Finset.univ)
    (fun _ _ ↦ Finset.subset_univ _)
  exact ⟨A, ⟨hg, fun _ h ↦ h A ha⟩, subset_closure ha⟩

/-- On a discrete base, principal upper sets are finite intersections of open hits. -/
theorem scott_of_discrete [DiscreteTopology X] : ScottTopologySpace (FiniteLower X) where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · refine fun h ↦ ⟨IsOpen.isSaturated h, fun D hn hd A hs ha ↦ ?_⟩
      obtain ⟨B, hb, hg⟩ := exists_greatest hn hd (B := A.val)
        (fun C hc ↦ specLE_iff.mp (hs.1 C hc))
      exact ⟨B, hb, specLE_iff_forall_isOpen.mp (hs.2 B hg) U h ha⟩
    intro h
    apply isOpen_iff_forall_mem_open.mpr
    intro A ha
    refine ⟨⋂ x ∈ A.val, hit {x}, ?_,
      isOpen_biInter_finset (fun x _ ↦ open_hit (isOpen_discrete _)),
      mem_iInter₂.mpr fun x hx ↦ ⟨x, hx, rfl⟩⟩
    intro B hb
    refine isSaturated_iff_forall_specLE.mp h.1 _ ha _ (upward ?_)
    intro x hx
    obtain ⟨y, hy, he⟩ := mem_iInter₂.mp hb x hx
    exact mem_singleton_iff.mp he ▸ hy

/-- Every cover of the base gives a hit cover of the finite lower hyperspace. -/
theorem compactSpace_of_finiteLower [CompactSpace (FiniteLower X)] : CompactSpace X where
  isCompact_univ := by
    refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
    have hh : (univ : Set (FiniteLower X)) ⊆ ⋃ i, hit (U i) := by
      intro A _
      obtain ⟨x, hx⟩ := A.ne
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
      exact mem_iUnion.mpr ⟨i, x, hx, hi⟩
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover _ (fun i ↦ open_hit (ho i)) hh
    refine ⟨s, fun x _ ↦ ?_⟩
    obtain ⟨i, hi, y, hy, he⟩ := mem_iUnion₂.mp (hs (mem_univ (one x)))
    exact mem_iUnion₂.mpr ⟨i, hi, Finset.mem_singleton.mp hy ▸ he⟩

/-- A compact neighbourhood of any element of a finite set gives a compact neighbourhood
of that finite set. -/
theorem weaklyLocallyCompact [WeaklyLocallyCompactSpace X] :
    WeaklyLocallyCompactSpace (FiniteLower X) where
  exists_compact_mem_nhds A := by
    obtain ⟨x, hx⟩ := A.ne
    obtain ⟨C, hc, hm⟩ := WeaklyLocallyCompactSpace.exists_compact_mem_nhds x
    obtain ⟨U, hu, ho, hU⟩ := mem_nhds_iff.mp hm
    refine ⟨saturation (one '' C), IsCompact.saturation (hc.image cont_one),
      mem_of_superset ((open_hit ho).mem_nhds ⟨x, hx, hU⟩) ?_⟩
    rintro B ⟨y, hy, he⟩
    exact mem_saturation_iff.mpr ⟨one y, mem_image_of_mem _ (hu he),
      upward (Finset.singleton_subset_iff.mpr hy)⟩

end TopologyByExample.FiniteLower
