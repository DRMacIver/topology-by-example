/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoverReduction
public import TopologyByExample.Theorems.ClosedLindelof

/-!
# Bounding the Lindelöf degree using a closed map

One infinite bound on the Lindelöf degrees of the target and
all fibres of a closed map bounds the degree of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A common degree bound on the fibres and target of a closed map
also bounds the degree of the domain. -/
theorem lindelofDegree_le_of_closedMap {f : X → Y} (hf : IsClosedMap f)
    {κ : Cardinal.{u}} (hy : lindelofDegree Y ≤ κ)
    (hl : ∀ y, lindelofDegree (f ⁻¹' {y}) ≤ κ) : lindelofDegree X ≤ κ := by
  have hκ := (aleph0_le_lindelofDegree _).trans hy
  refine (lindelofDegree_le_iff hκ).mpr fun U ho hc ↦ ?_
  have fibre (y : Y) : ∃ V ⊆ U, #V ≤ κ ∧ f ⁻¹' {y} ⊆ ⋃₀ V := by
    let F := f ⁻¹' {y}
    let W := fun i : U ↦ (Subtype.val : F → X) ⁻¹' i.val
    have hw : (⋃ i, W i) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨A, ha, hx⟩ := mem_sUnion.mp (hc.symm.subset (mem_univ x.val))
      exact mem_iUnion.mpr ⟨⟨A, ha⟩, hx⟩
    obtain ⟨I, hi, he⟩ := exists_indexed_subcover_of_lindelofDegree_le (hl y) (U := W)
      (fun i ↦ (ho i.val i.property).preimage continuous_subtypeVal) hw
    refine ⟨Subtype.val '' I, Subtype.coe_image_subset _ _,
      mk_image_le.trans (by simpa using hi), fun x hx ↦ ?_⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (he.symm.subset (mem_univ (⟨x, hx⟩ : F)))
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hi, hxi⟩
  choose V hv hm hs using fibre
  let W := fun y ↦ (f '' (⋃₀ V y)ᶜ)ᶜ
  have hw (y) : IsOpen (W y) :=
    (hf _ (isOpen_sUnion fun _ h ↦ ho _ (hv y h)).isClosed_compl).isOpen_compl
  have hd : (⋃ y, W y) = univ := by
    refine eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, ?_⟩
    rintro ⟨x, hx, he⟩
    exact hx (hs y he)
  obtain ⟨D, he, hd⟩ := exists_indexed_subcover_of_lindelofDegree_le hy hw hd
  refine ⟨⋃ y : D, V y.val, iUnion_subset fun _ ↦ hv _,
    mk_iUnion_le_of_bounds hκ (by simpa using he) (fun _ ↦ hm _), eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hd.symm.subset (mem_univ (f x)))
  have hxy : x ∈ ⋃₀ V y := by_contra fun h ↦ hx ⟨x, h, rfl⟩
  exact sUnion_mono (subset_iUnion (fun z : D ↦ V z.val) ⟨y, hy⟩) hxy

/-- A closed map with Lindelöf fibres transfers a bound from the target. -/
theorem lindelofDegree_le_of_lindelof_fibres {f : X → Y} (hf : IsClosedMap f)
    (hl : ∀ y, IsLindelof (f ⁻¹' {y})) : lindelofDegree X ≤ lindelofDegree Y :=
  lindelofDegree_le_of_closedMap hf le_rfl fun y ↦
    (lindelofDegree_eq_aleph0_iff.mpr (isLindelof_iff_lindelofSpace.mp (hl y))).trans_le
      (aleph0_le_lindelofDegree _)

/-- Multiplying a P-space by a Lindelöf factor does not increase its degree. -/
theorem lindelofDegree_prod_le_of_pSpace (X Y : Type u) [TopologicalSpace X]
    [TopologicalSpace Y] [LindelofSpace X] [PSpace Y] :
    lindelofDegree (X × Y) ≤ lindelofDegree Y := by
  refine lindelofDegree_le_of_lindelof_fibres PSpace.closedMap_snd fun y ↦ ?_
  have he : Prod.snd ⁻¹' {y} = range (fun x : X ↦ (x, y)) := by
    ext z
    exact ⟨fun h ↦ ⟨z.1, Prod.ext rfl (Eq.symm h)⟩,
      by rintro ⟨x, rfl⟩; rfl⟩
  rw [he, ← image_univ]
  exact isLindelof_univ.image (continuous_id.prodMk continuous_const)

end TopologyByExample.Cardinals
