/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinPartitionSequence
public import TopologyByExample.Spaces.RudinNotCountablyParacompact
public import TopologyByExample.Theorems.DowkerInterval

/-!
# Collectionwise normality and the Dowker property

The good cells in the transfinite partitions give pairwise disjoint open
expansions of any discrete family. The two-member case gives normality, whereas
the earlier closed-tail obstruction shows that the product with the unit
interval is not normal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

variable {ι : Type*} (H : ι → Set Space) (hH : IsDiscreteFamily H)

/-- The union of all good partition cells meeting one member of the family. -/
def goodNeighbourhood (i : ι) : Set Space :=
  ⋃ a : Index 0, ⋃ x : ↥(⋃ j, H j),
    ⋃ (_ : GoodCell H ((partitionSequence H hH a).cell x)),
    ⋃ (_ : (((partitionSequence H hH a).cell x) ∩ H i).Nonempty),
      (partitionSequence H hH a).cell x

/-- The expansion of a family member is open. -/
theorem isOpen_goodNeighbourhood (i : ι) : IsOpen (goodNeighbourhood H hH i) :=
  isOpen_iUnion fun a ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun _ ↦ (partitionSequence H hH a).isOpen x

/-- Every member is contained in its expansion. -/
theorem subset_goodNeighbourhood (i : ι) : H i ⊆ goodNeighbourhood H hH i := by
  intro x hx
  let y : ↥(⋃ j, H j) := ⟨x, mem_iUnion.2 ⟨i, hx⟩⟩
  obtain ⟨a, ha⟩ := exists_good_partition_cell H hH y
  have hy := (partitionSequence H hH a).mem y
  exact mem_iUnion.2 ⟨a, mem_iUnion.2 ⟨y, mem_iUnion.2 ⟨ha,
    mem_iUnion.2 ⟨⟨x, hy, hx⟩, hy⟩⟩⟩⟩

/-- Intersecting good cells cannot be assigned to different members. -/
theorem good_cells_same_member {a b : Index 0} (x y : ↥(⋃ j, H j))
    (hxgood : GoodCell H ((partitionSequence H hH a).cell x))
    (hygood : GoodCell H ((partitionSequence H hH b).cell y)) {i j : ι}
    (hxi : (((partitionSequence H hH a).cell x) ∩ H i).Nonempty)
    (hyj : (((partitionSequence H hH b).cell y) ∩ H j).Nonempty)
    (hint : (((partitionSequence H hH a).cell x) ∩
      ((partitionSequence H hH b).cell y)).Nonempty) : i = j := by
  have ordered {a b : Index 0} (hab : a ≤ b) (x y : ↥(⋃ j, H j))
      (hg : GoodCell H ((partitionSequence H hH a).cell x)) {i j : ι}
      (hi : (((partitionSequence H hH a).cell x) ∩ H i).Nonempty)
      (hj : (((partitionSequence H hH b).cell y) ∩ H j).Nonempty)
      (he : (((partitionSequence H hH a).cell x) ∩
        ((partitionSequence H hH b).cell y)).Nonempty) : i = j := by
    rcases partitionSequence_subset_or_disjoint H hH hab x y with hsub | hd
    · exact hg i j hi (hj.mono (inter_subset_inter_left _ hsub))
    · obtain ⟨z, hza, hzb⟩ := he
      exact False.elim (disjoint_left.1 hd hza hzb)
  rcases le_total a b with hab | hba
  · exact ordered hab x y hxgood hxi hyj hint
  · exact (ordered hba y x hygood hyj hxi (by simpa only [inter_comm] using hint)).symm

/-- The expansions of distinct family members are disjoint. -/
theorem pairwiseDisjoint_goodNeighbourhood :
    Pairwise (fun i j ↦ Disjoint (goodNeighbourhood H hH i) (goodNeighbourhood H hH j)) := by
  intro i j hij
  rw [disjoint_left]
  intro z hzi hzj
  obtain ⟨a, hz⟩ := mem_iUnion.1 hzi
  obtain ⟨x, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hxgood, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hxi, hzx⟩ := mem_iUnion.1 hz
  obtain ⟨b, hz⟩ := mem_iUnion.1 hzj
  obtain ⟨y, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hygood, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hyj, hzy⟩ := mem_iUnion.1 hz
  exact hij (good_cells_same_member H hH x y hxgood hygood hxi hyj ⟨z, hzx, hzy⟩)

include hH in
/-- **Rudin's collectionwise-normality theorem.** Every discrete family admits
pairwise disjoint open expansions. In particular this holds for every discrete
family of closed subsets, with no restriction on its index cardinality. -/
theorem collectionwise_normal :
    ∃ U : ι → Set Space, (∀ i, IsOpen (U i)) ∧ (∀ i, H i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) :=
  ⟨goodNeighbourhood H hH, isOpen_goodNeighbourhood H hH,
    subset_goodNeighbourhood H hH, pairwiseDisjoint_goodNeighbourhood H hH⟩

instance : NormalSpace Space where
  normal A B hA hB hAB := by
    let H : Bool → Set Space := fun i ↦ if i then B else A
    have hpair : Pairwise (fun i j ↦ Disjoint (H i) (H j)) := by
      intro i j hij
      cases i <;> cases j
      · exact False.elim (hij rfl)
      · exact hAB
      · exact hAB.symm
      · exact False.elim (hij rfl)
    have hclosed : ∀ J : Set Bool, IsClosed (⋃ i ∈ J, H i) := by
      intro J
      have h : IsClosed (⋃ i : J, H i.val) := isClosed_iUnion_of_finite (fun i ↦ by
        cases i.val <;> assumption)
      simpa only [iUnion_subtype] using h
    have hdisc := isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion hpair hclosed
    obtain ⟨U, hUo, hHU, hUU⟩ := collectionwise_normal H hdisc
    exact ⟨U false, U true, hUo false, hUo true, hHU false, hHU true,
      hUU (by decide : false ≠ true)⟩

/-- The product of Rudin's normal Hausdorff space with the unit interval is not normal. -/
theorem not_normalSpace_prod_unitInterval : ¬NormalSpace (Space × unitInterval) :=
  TopologyByExample.not_normalSpace_prod_unitInterval_of_not_countablyParacompactSpace
    not_countablyParacompactSpace

end TopologyByExample.RudinDowker
