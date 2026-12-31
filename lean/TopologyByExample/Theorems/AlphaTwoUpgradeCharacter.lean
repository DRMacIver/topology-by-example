/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeSubgroup
public import TopologyByExample.Theorems.AlphaTwoUpgradeCompact

/-!
# Character bounds from a compact subgroup

A subgroup of countable outer character controls the character of the whole
group. This gives the necessity of the bounding-number criterion for the five
α-properties in groups of pointwise countable type.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.CompactGroup

open Cardinals CardinalCharacteristics

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- A subgroup of countable outer character bounds the character of the group
by its weight. No closedness or separation assumptions are needed. -/
theorem character_le (K : Subgroup G) (hk : (𝓝ˢ (K : Set G)).IsCountablyGenerated) :
    character G ≤ weight K := by
  suffices h : localCharacter G 1 ≤ weight K by
    refine max_le (aleph0_le_weight K) (ciSup_le' fun x ↦ ?_)
    simpa using (localCharacter_homeomorph (Homeomorph.mulLeft x) 1).symm.trans_le h
  obtain ⟨B, hb, hc⟩ := exists_basis_mk_le_weight K
  let I := {W : B // (1 : K) ∈ W.val}
  have hi : #I ≤ weight K := (mk_subtype_le _).trans hc
  have lift (i : I) : ∃ W ∈ 𝓝 (1 : G), IsClosed W ∧
      (Subtype.val : K → G) ⁻¹' W ⊆ i.val.val := by
    have hu := (hb.isOpen i.val.property).mem_nhds i.property
    rw [IsEmbedding.subtypeVal.isInducing.nhds_eq_comap] at hu
    obtain ⟨V, hv, hs⟩ := mem_comap.mp hu
    obtain ⟨W, hw, hwc, hsub⟩ := exists_mem_nhds_isClosed_subset hv
    exact ⟨W, hw, hwc, (preimage_mono hsub).trans hs⟩
  choose W hw hcl hs using lift
  obtain ⟨U, hu⟩ := (𝓝ˢ (K : Set G)).exists_antitone_basis
  let A (p : I × ℕ) := interior (W p.1 ∩ U p.2)
  refine (localCharacter_le_of_basis (B := range A) ?_ ?_).trans (mk_range_le.trans ?_)
  · rintro _ ⟨p, rfl⟩
    exact ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr
      (inter_mem (hw _) (mem_nhdsSet_iff_forall.mp (hu.mem _) _ K.one_mem))⟩
  · intro V hv hx
    obtain ⟨b, hb', h1, hbV⟩ := hb.mem_nhds_iff.mp
      ((hv.preimage (show Continuous (Subtype.val : K → G) from continuous_subtypeVal)).mem_nhds
        (show (1 : K).val ∈ V from hx))
    let i : I := ⟨⟨b, hb'⟩, h1⟩
    have hK : (K : Set G) ⊆ (W i)ᶜ ∪ V :=
      fun x h ↦ or_iff_not_imp_left.mpr fun hn ↦
        hbV (hs i (show (⟨x, h⟩ : K) ∈ Subtype.val ⁻¹' W i from not_not.mp hn))
    obtain ⟨n, hn⟩ := hu.mem_iff.mp
      (((hcl i).isOpen_compl.union hv).mem_nhdsSet.mpr hK)
    exact ⟨_, mem_range_self (f := A) (i, n), interior_subset.trans
      fun _ hx ↦ (hn hx.2).resolve_left fun h ↦ h hx.1⟩
  · rw [mk_prod, lift_uzero, mk_nat, lift_aleph0]
    exact (mul_le_mul' hi (aleph0_le_weight K)).trans_eq (mul_eq_self (aleph0_le_weight K))

/-- In groups of pointwise countable type,
α₄ forces character below the bounding number. -/
theorem small_character [Space .four G]
    (h : PointwiseCountableType G) :
    character G < Cardinal.lift.{u} boundingNumber := by
  obtain ⟨K, hc, hb⟩ := compact_subgroup h
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : Space .four K := of_embedding IsEmbedding.subtypeVal
  exact (character_le K hb).trans_lt small_weight

end TopologyByExample.Alpha.CompactGroup
