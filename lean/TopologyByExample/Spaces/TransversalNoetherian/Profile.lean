/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalNoetherian.Space
public import TopologyByExample.Theorems.Transversal.Open
public import TopologyByExample.Cardinals.CompactOpenCounts
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Theorems.AlphaProfile
import TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Local selection and sizes of bases for the Noetherian tagged level space

The second tag gives a point at which every set converges. Thus the
space has α₁ at a point and fails the full transversal dichotomy
on a dense set.

At each unused number, refining the complements of the traces requires
at least 𝔟 basic neighbourhoods. The whole topology has just this size
since every open set is compact. This separates ordinary network weight
from k-network weight on a countable space with the partial transversal
dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.TaggedLevels.Blocks

open Cardinals CardinalCharacteristics

/-- The second tag at the empty word and height zero. -/
def commonPoint : Point :=
  Alpha.TransversalLevels.tag 1 (Nat.pair (Ellentuck.prefixCode (fun _ ↦ false) 0) 0)

theorem common_mem (i : functions) : commonPoint ∈ family.trace i :=
  mem_iUnion.mpr ⟨1, _, mem_iUnion.mpr ⟨0, 0, ⟨le_rfl, Nat.zero_le _⟩, rfl⟩, rfl⟩

/-- At precisely the points on every trace, every set converges. -/
theorem converges_all_iff (x : Point) :
    (∀ A : Set Point, Alpha.Converges x A) ↔ ∀ i : functions, x ∈ family.trace i := by
  refine ⟨fun h i ↦ by_contra fun hi ↦ family.infinite i ?_, fun hx A ↦
    (converges x A).mpr fun i hi ↦ (hi (hx i)).elim⟩
  exact ((converges x univ).mp (h univ) i hi).subset (subset_inter (subset_univ _) Subset.rfl)

/-- Both the strongest α-property and the full dichotomy hold at the common point. -/
theorem common_selection : Alpha.Selects .one commonPoint ∧ Alpha.FullAt commonPoint := by
  have h : Alpha.Selects .one commonPoint := by
    intro s hs _
    refine ⟨⋃ n, s n, Subset.rfl, countable_iUnion fun n ↦ (hs n).1,
      (hs 0).2.1.mono (subset_iUnion s 0), (converges_all_iff _).mpr common_mem _, ?_⟩
    intro n
    rw [sdiff_eq_empty.mpr (subset_iUnion s n)]
    exact finite_empty
  exact ⟨h, (Alpha.half_iff_two_full.mp (h.weaken (by decide))).2⟩

/-- A homeomorphism taking an unused number to the common point would
carry the full dichotomy back to the unused number. -/
theorem not_homogeneous : ¬HomogeneousSpace Point := by
  intro h
  obtain ⟨e, he⟩ := h.out (unused 0) commonPoint
  exact (obstructions (unused_out 0)).1
    (common_selection.2.restrict e.injective (Alpha.converges_image_iff e.isEmbedding he))

/-- The complements of finite unions of subbasic closed sets give a small base. -/
private theorem weight_le : weight Point ≤ boundingNumber := by
  have h := aleph0_lt_boundingNumber.le
  have hi : #Index = boundingNumber := by
    rw [Index, mk_sum, lift_id, lift_id, countably_infinite, size]
    exact Cardinal.add_eq_left h h
  let V (F : Finset Index) := (⋃ i ∈ F, piece i)ᶜ
  refine (weight_le_iff h).mpr ⟨range V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    mk_range_le.trans (mk_finset_le_of_le h hi.le)⟩
  · rintro _ ⟨F, rfl⟩
    exact (F.finite_toSet.isClosed_biUnion fun i _ ↦ presentation.closed i).isOpen_compl
  intro x U hx ho
  obtain ⟨F, hf, hxF, hF⟩ := presentation.basic ho hx
  refine ⟨V hf.toFinset, mem_range_self _, ?_, ?_⟩
  · intro hm
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
    exact hxF i (hf.mem_toFinset.mp hi) hxi
  intro p hp
  by_contra hn
  obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp (hF hn)
  exact hp (mem_iUnion₂.mpr ⟨i, hf.mem_toFinset.mpr hi, hpi⟩)

/-- At a point outside all traces, a local base must account for every trace. -/
theorem local_character {x : Point} (hx : ∀ i : functions, x ∉ family.trace i) :
    localCharacter Point x = boundingNumber := by
  refine le_antisymm ((localCharacter_le_character _).trans
    ((character_le_weight _).trans weight_le)) ?_
  obtain ⟨B, ho, hb, he⟩ := exists_nhds_basis_mk_eq_localCharacter x
  choose F hf _ hs using fun U : B ↦
    presentation.basic (ho _ U.property).1 (ho _ U.property).2
  have hc : range (Sum.inl : functions → Index) ⊆ ⋃ U : B, F U := by
    rintro _ ⟨i, rfl⟩
    obtain ⟨U, hu, hU⟩ := hb _ (presentation.closed (.inl i)).isOpen_compl (hx i)
    let b : B := ⟨U, hu⟩
    refine mem_iUnion.mpr ⟨b, by_contra fun hn ↦ family.infinite i ?_⟩
    have hf' := (hf b).biUnion fun j hj ↦ presentation.small
      (show Sum.inl i ≠ j from fun e ↦ hn (e.symm ▸ hj))
    refine hf'.subset fun p hp ↦ ?_
    obtain ⟨j, hj, hpj⟩ := mem_iUnion₂.mp (hs b (fun h ↦ hU h hp))
    exact mem_iUnion₂.mpr ⟨j, hj, hp, hpj⟩
  have h := (mk_le_mk_of_subset hc).trans
    (mk_iUnion_finite_le (le_max_left ℵ₀ #B) (le_max_right _ _) hf)
  rw [mk_range_eq _ Sum.inl_injective, size, he] at h
  exact le_of_not_gt fun hh ↦ (max_lt aleph0_lt_boundingNumber hh).not_ge h

/-- A countable network suffices. The character, weight, k-network weight
and size of the topology all attain the bounding number. -/
theorem cardinalities :
    networkWeight Point = ℵ₀ ∧ character Point = boundingNumber ∧
    weight Point = boundingNumber ∧ kNetworkWeight Point = boundingNumber ∧
    #{U : Set Point | IsOpen U} = boundingNumber := by
  have hn := (networkWeight_le_card Point).trans
    (show card Point ≤ ℵ₀ from max_le le_rfl countably_infinite.le)
  have hc := (local_character (unused_out 0)).ge.trans (localCharacter_le_character _)
  have hw := hc.trans (character_le_weight _)
  have ho := hw.trans (weight_le_openSetCount _)
  have hk := ho.trans (openSetCount_le_kNetworkWeight _)
  have hu := (kNetworkWeight_le_weight _).trans weight_le
  rw [← openSetCount_eq_mk]
  exact ⟨hn.antisymm (aleph0_le_networkWeight _),
    hc.antisymm' ((character_le_weight _).trans weight_le), weight_le.antisymm hw,
    hu.antisymm hk, ho.antisymm' ((openSetCount_le_kNetworkWeight _).trans hu)⟩

/-- The open extension is a concrete second separation with a focal point. -/
theorem extension_dichotomies :
    Alpha.PartialTransversalDichotomy (OpenExtension Point) ∧
    ¬Alpha.FullTransversalDichotomy (OpenExtension Point) :=
  ⟨OpenExtension.partialTransversalDichotomy_iff.mpr partial_dichotomy,
    fun h ↦ not_full (OpenExtension.fullTransversalDichotomy_iff.mp h)⟩

end TopologyByExample.TaggedLevels.Blocks
