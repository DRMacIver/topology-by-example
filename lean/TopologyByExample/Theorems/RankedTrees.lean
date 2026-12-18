/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.BinaryPrefix
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Upper topologies of posets with a strictly increasing integer rank

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology
namespace TopologyByExample

variable {X : Type*} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

private theorem spec_iff_order {x y : X} : SpecLE x y ↔ x ≤ y :=
  specLE_iff_specializes.trans Topology.IsUpperSet.specializes_iff_le

/-- Every bounded directed set reaches its greatest rank, hence contains its supremum. -/
theorem scott_of_integer_rank {r : X → ℤ} (hr : StrictMono r) : ScottTopologySpace X := by
  classical
  refine ⟨fun U ↦ ⟨fun ho ↦ ⟨IsOpen.isSaturated ho, ?_⟩, fun h ↦ ?_⟩⟩
  · intro D hne hd s hs hu
    have hb : BddAbove (r '' D) := by
      refine ⟨r s, ?_⟩
      rintro _ ⟨y, hy, rfl⟩
      exact hr.monotone (spec_iff_order.mp (hs.1 y hy))
    obtain ⟨x, hx, hm⟩ := Int.csSup_mem (hne.image r) hb
    have hmax (y) (hy : y ∈ D) : SpecLE y x := by
      obtain ⟨z, hz, hzx, hzy⟩ := hd x hx y hy
      have hle := spec_iff_order.mp hzx
      have hrev := (le_csSup hb (mem_image_of_mem r hz)).trans hm.ge
      have he : x = z := le_antisymm hle <| by
        by_contra h
        exact (hr (lt_of_le_not_ge hle h)).not_ge hrev
      exact he.symm ▸ hzy
    exact ⟨x, hx, specLE_iff_forall_isOpen.mp (hs.2 _ hmax) U ho hu⟩
  · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun x y hxy hx ↦
      isSaturated_iff_forall_specLE.mp h.1 x hx y (spec_iff_order.mpr hxy)

/-- A natural rank is in particular an integer rank. -/
theorem scott_of_natural_rank {r : X → ℕ} (hr : StrictMono r) : ScottTopologySpace X :=
  scott_of_integer_rank (r := fun x ↦ (r x : ℤ)) fun _ _ h ↦ Int.ofNat_lt.mpr (hr h)

/-- Each strict step increases the sum of the two coordinates. -/
theorem Spaces.GapGrid.scott : ScottTopologySpace Spaces.GapGrid.X := by
  apply scott_of_integer_rank (r := fun x ↦ x.i + x.j)
  intro x y h
  have hle : x.i ≤ y.i ∧ (x.j = y.j ∨ x.j + 2 ≤ y.j) := h.le
  have hne := h.ne
  rw [ne_eq, Spaces.GapGrid.X.ext_iff] at hne
  change x.i + x.j < y.i + y.j
  omega

/-- In a tree, minimal members of each subspace give disjoint principal filters. -/
theorem hereditarilyParacompact_of_ranked_tree {r : X → ℕ} (hr : StrictMono r)
    (ht : ∀ {x y z : X}, x ≤ z → y ≤ z → x ≤ y ∨ y ≤ x) :
    HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ⟨fun α U ho hc ↦ ?_⟩⟩
  let M := {x : S // ∀ y : S, y.val ≤ x.val → y = x}
  let V (x : M) := (Subtype.val : S → X) ⁻¹' Ici x.val.val
  have hV (x) : IsOpen (V x) :=
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)).preimage
      continuous_subtypeVal
  have existsM (x : S) : ∃ m, x ∈ V m := by
    have h : ∃ n, ∃ y : S, y.val ≤ x.val ∧ r y.val = n := ⟨_, x, le_rfl, rfl⟩
    obtain ⟨y, hy, hn⟩ := Nat.find_spec h
    refine ⟨⟨y, fun z hz ↦ Subtype.ext ?_⟩, hy⟩
    apply le_antisymm hz
    by_contra hlt
    exact (hr (lt_of_le_not_ge hz hlt)).not_ge
      (hn.symm ▸ Nat.find_min' h ⟨z, hz.trans hy, rfl⟩)
  refine ⟨M, V, hV, eq_univ_of_forall fun x ↦ mem_iUnion.mpr (existsM x), fun x ↦ ?_,
    fun m ↦ ?_⟩
  · obtain ⟨m, hm⟩ := existsM x
    refine ⟨V m, (hV m).mem_nhds hm, (finite_singleton m).subset ?_⟩
    rintro n ⟨z, hz, hw⟩
    apply Subtype.ext
    rcases ht (show n.val.val ≤ z.val from hz) (show m.val.val ≤ z.val from hw) with h | h
    · exact m.property n.val h
    exact (n.property m.val h).symm
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ m.val)
    obtain ⟨W, hW, he⟩ := isOpen_induced_iff.mp (ho i)
    rw [← he] at hi
    refine ⟨i, ?_⟩
    rw [← he]
    exact fun y hy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hW hy hi

namespace BinaryPrefix

private theorem length_mono : StrictMono (fun x : BinaryPrefix ↦ x.word.length) := by
  intro x y h
  have hp : x.word <+: y.word := h.le
  exact lt_of_not_ge fun hn ↦ h.ne (le_antisymm h.le
    (show y.word <+: x.word by rw [hp.eq_of_length_le hn]))

/-- The binary prefix tree carries its Scott topology. -/
theorem scott : ScottTopologySpace BinaryPrefix := scott_of_natural_rank length_mono

/-- In any subspace, cones on its prefix-minimal words give a disjoint refinement. -/
theorem hereditarilyParacompact : HereditarilyParacompactSpace BinaryPrefix :=
  hereditarilyParacompact_of_ranked_tree length_mono fun h k ↦
    List.prefix_or_prefix_of_prefix h k

end BinaryPrefix
end TopologyByExample
