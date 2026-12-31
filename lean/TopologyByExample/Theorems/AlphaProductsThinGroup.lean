/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeRules
public import TopologyByExample.Theorems.LocalCountability
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.SparseTwin021
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems

/-!
# Cellularity and weight for weakly Lindelöf groups of pointwise countable type

The countable chain condition passes from a subgroup of countable outer
character to the group. We apply this to a compact subgroup. Its dyadic
Hausdorff reflection also gives a bound on the weight when the ambient
space contains no copy of βℕ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ
open scoped Pointwise

namespace TopologyByExample.Alpha.Feathered

open CompactGroup Cardinals

variable {G : Type*} [TopologicalSpace G] [WeaklyLindelofSpace G]

/-- Given countable outer character at a subgroup, countably many of its
cosets meet every nonempty open set. -/
theorem dense_cosets [Group G] [IsTopologicalGroup G] (K : Subgroup G)
    (hb : (𝓝ˢ (K : Set G)).IsCountablyGenerated) :
    ∃ D : Set G, D.Countable ∧ ∀ O : Set G, IsOpen O → O.Nonempty →
      ∃ y ∈ D, ∃ k : K, y * k.val ∈ O := by
  obtain ⟨U, hu⟩ := (𝓝ˢ (K : Set G)).exists_antitone_basis
  have hU (n) : U n ∈ 𝓝 (1 : G) :=
    mem_nhdsSet_iff_forall.mp (hu.mem n) _ K.one_mem
  choose D hd hD using fun n ↦ countable_translates (continuous_id (X := G))
    (inv_mem_nhds_one G (hU n))
  refine ⟨⋃ n, D n, countable_iUnion hd, ?_⟩
  rintro O ho ⟨x, hx⟩
  let V := ⋃ k : K, {g : G | x * g * k.val ∈ O}
  have hv : IsOpen V := isOpen_iUnion fun _ ↦
    ho.preimage ((continuous_const.mul continuous_id).mul continuous_const)
  have hkv : (K : Set G) ⊆ V := by
    intro g hg
    exact mem_iUnion.mpr ⟨(⟨g, hg⟩ : K)⁻¹, by simpa [mul_assoc] using hx⟩
  obtain ⟨n, hn⟩ := hu.mem_iff.mp (hv.mem_nhdsSet.mpr hkv)
  obtain ⟨y, hy, hyx⟩ := hD n x
  have hxy : x⁻¹ * y ∈ U n := by
    simpa using (show (y⁻¹ * x)⁻¹ ∈ U n from hyx)
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hn hxy)
  exact ⟨y, mem_iUnion.mpr ⟨n, hy⟩, k, by
    simpa using (show x * (x⁻¹ * y) * k.val ∈ O from hk)⟩

/-- For a weakly Lindelöf group the countable chain condition on a
subgroup of countable outer character suffices. -/
theorem ccc_of_subgroup [Group G] [IsTopologicalGroup G] (K : Subgroup G)
    (hb : (𝓝ˢ (K : Set G)).IsCountablyGenerated) (hc : HasCountableChainCondition K) :
    HasCountableChainCondition G := by
  obtain ⟨D, hd, hD⟩ := dense_cosets K hb
  intro S hs hdis
  let f (y : G) (k : K) := y * k.val
  have h (y) : {s ∈ S | (f y ⁻¹' s).Nonempty}.Countable :=
    countable_setOf_preimage_nonempty_of_ccc (continuous_const.mul continuous_subtypeVal)
      hc (fun s h ↦ (hs s h).1) hdis
  refine (hd.biUnion fun y _ ↦ h y).mono fun s hS ↦ ?_
  obtain ⟨y, hy, k, hk⟩ := hD s (hs s hS).1 (hs s hS).2
  exact mem_iUnion₂.mpr ⟨y, hy, hS, k, hk⟩

variable [AdmitsTopologicalGroupStructure G]

/-- Apply the subgroup argument to a compact subgroup. -/
theorem ccc_group (ht : PointwiseCountableType G) : HasCountableChainCondition G := by
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := G)
  obtain ⟨K, hk, hb⟩ := compact_subgroup ht
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : AdmitsTopologicalGroupStructure K := ⟨inferInstance, inferInstance⟩
  exact ccc_of_subgroup K hb compact_admitsGroup_implies_ccc

/-- The compact subgroup has weight at most the continuum if the
ambient group omits βℕ. -/
theorem weight_no_beta (ht : PointwiseCountableType G) (hn : ¬ContainsBetaNat G) :
    WeightAtMostContinuum G := by
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := G)
  obtain ⟨K, hk, hb⟩ := compact_subgroup ht
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨hd, hw, s, -, hs, -⟩ := dyadic_reflection (G := K)
  have hc : WeightAtMostContinuum (SeparationQuotient K) := by
    by_contra h
    obtain ⟨g, hg⟩ := CompactHausdorff.dyadic_not_weightAtMostContinuum_containsBetaNat h
    exact hn ⟨_, IsEmbedding.subtypeVal.comp (hs.comp hg)⟩
  have hle : weight G ≤ character G := weight_le_character IsInducing.id
  exact weight_le_continuum_iff.mp
    (hle.trans ((character_le K hb).trans (hw.trans_le (weight_le_continuum_iff.mpr hc))))

/-- Small weight gives separability in this class of groups. -/
theorem separable_no_beta (ht : PointwiseCountableType G) (hn : ¬ContainsBetaNat G) :
    SeparableSpace G := by
  have := weight_no_beta ht hn
  exact CompactGroup.separable_of_local ht

end TopologyByExample.Alpha.Feathered
