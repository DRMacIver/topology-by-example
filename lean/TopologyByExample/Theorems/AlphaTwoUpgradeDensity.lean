/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeWeight
public import TopologyByExample.Theorems.AlphaTwoUpgradeCharacter
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Cardinals.Inequalities

/-!
# Density from a compact subgroup of countable outer character

In a weakly Lindelöf group, countably many translates of a subgroup of
countable outer character have dense union. A weight bound makes the
Hausdorff reflection of a compact such subgroup a separable dyadic space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Pointwise

namespace TopologyByExample.Alpha.CompactGroup

open Cardinals

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

private theorem compact_separable [CompactSpace G] (h : weight G ≤ 𝔠) :
    SeparableSpace G := by
  obtain ⟨hd, hw, s, -, hs, hr⟩ := dyadic_reflection (G := G)
  have : WeightAtMostContinuum (SeparationQuotient G) :=
    weight_le_continuum_iff.mp (hw.symm.trans_le h)
  have : SeparableSpace (SeparationQuotient G) :=
    CompactHausdorff.dyadic_weightAtMostContinuum_separable
  exact hr.separableSpace hs.continuous

variable [WeaklyLindelofSpace G]

/-- The ambient weakly Lindelöf group inherits separability from a subgroup
of countable outer character. -/
theorem separable_of_subgroup (K : Subgroup G) (hb : (𝓝ˢ (K : Set G)).IsCountablyGenerated)
    [SeparableSpace K] : SeparableSpace G := by
  obtain ⟨U, hu⟩ := (𝓝ˢ (K : Set G)).exists_antitone_basis
  have hU (n) : U n ∈ 𝓝 (1 : G) :=
    mem_nhdsSet_iff_forall.mp (hu.mem n) _ K.one_mem
  choose D hd hD using fun n ↦ countable_translates (continuous_id (X := G))
    (inv_mem_nhds_one G (hU n))
  obtain ⟨E, he, hE⟩ := exists_countable_dense K
  let F (y : G) (d : K) := y * d.val
  let A := ⋃ n, ⋃ y ∈ D n, F y '' E
  have ha : A.Countable := countable_iUnion fun n ↦
    (hd n).biUnion fun y _ ↦ he.image (F y)
  refine ⟨A, ha, dense_iff_inter_open.mpr ?_⟩
  rintro O ho ⟨x, hx⟩
  let V := ⋃ d ∈ E, {g : G | x * g * d.val ∈ O}
  have hv : IsOpen V := isOpen_biUnion fun _ _ ↦
    ho.preimage ((continuous_const.mul continuous_id).mul continuous_const)
  have hkv : (K : Set G) ⊆ V := by
    intro g hg
    have h : IsOpen {d : K | x * g * d.val ∈ O} :=
      ho.preimage (continuous_const.mul continuous_subtypeVal)
    obtain ⟨d, hdo, hde⟩ := hE.inter_open_nonempty _ h
      ⟨(⟨g, hg⟩ : K)⁻¹, by simpa [mul_assoc] using hx⟩
    exact mem_iUnion₂.mpr ⟨d, hde, hdo⟩
  obtain ⟨n, hn⟩ := hu.mem_iff.mp (hv.mem_nhdsSet.mpr hkv)
  obtain ⟨y, hy, hyx⟩ := hD n x
  have hxy : x⁻¹ * y ∈ U n := by
    simpa using (show (y⁻¹ * x)⁻¹ ∈ U n from hyx)
  obtain ⟨d, hd, hdo⟩ := mem_iUnion₂.mp (hn hxy)
  refine ⟨F y d, ?_, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨y, hy, mem_image_of_mem _ hd⟩⟩⟩
  simpa [F] using (show x * (x⁻¹ * y) * d.val ∈ O from hdo)

/-- For these weakly Lindelöf groups a continuum bound on weight gives separability. -/
theorem separable [WeightAtMostContinuum G]
    (h : PointwiseCountableType G) : SeparableSpace G := by
  obtain ⟨K, hc, hb⟩ := compact_subgroup h
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have hw : weight K ≤ 𝔠 :=
    (weight_subtype_le (K : Set G)).trans (weight_le_continuum_iff.mpr inferInstance)
  have : SeparableSpace K := compact_separable hw
  exact separable_of_subgroup K hb

end TopologyByExample.Alpha.CompactGroup
