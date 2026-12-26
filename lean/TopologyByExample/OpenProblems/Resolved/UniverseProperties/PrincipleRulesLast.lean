/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TopologicalPrinciples
public import TopologyByExample.Theorems.SplittingCompacta.Supports
import TopologyByExample.OpenProblems.Resolved.CoherentNormality.AlephOneParacompact
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider
import TopologyByExample.Theorems.CompactHausdorffBatch7Yakovlev
import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
import TopologyByExample.Theorems.QSetExtent
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.TowerPerfectlyNormal
import TopologyByExample.Theorems.UniverseProperties.ReapingGroupwiseDensity
import TopologyByExample.Theorems.UniverseProperties.SmallCharacterSubsequence
import TopologyByExample.Theorems.UniverseProperties.SupportedSplittingNumber
import all TopologyByExample.OpenProblems.Resolved.CoherentNormality.UnpredictableHp

/-!
# Topological properties of universes: further rules for principles

Rules of the lists in `notes/forcing/universe-principles/`, as theorems about the propositions of
`UniverseProperty` and `UniversePrinciple`. A theorem is named after its rule. The principle `LS` is
defined here.

The proof of `Fp_imp_Hp` follows the proof of `UnpredictabilityPrinciple.hp`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics UniverseProperty

/-- `LS`: there are at least `𝔠` reals, supported by countable sets, which split each other's
data. -/
@[expose] def LS : Prop := SplittingCompacta.SupportedSplitting

/-- Rule `LS => D`. -/
theorem LS_imp_D (h : LS) : D := D_iff.mpr h.splittingNumber_eq

/-- Rule `X => SR`. -/
theorem X_imp_SR (h : X) : SR := by
  intro Y _ _ _ _ _
  refine ⟨fun s hs ↦ ?_⟩
  have : DiscreteTopology s := hs.to_subtype
  by_contra hc
  have h1 : ℵ₁ ≤ #s :=
    aleph_one_le_iff.mpr (not_le.mp fun h ↦ hc (le_aleph0_iff_set_countable.mp h))
  exact (X_iff.mp h).not_ge ((power_le_power_left two_ne_zero h1).trans
    two_pow_mk_le_continuum_of_completelyNormalSpace)

/-- Rule `SR => E`. -/
theorem SR_imp_E (h : SR) : E :=
  E_iff_library.mpr (smallNormalExtent_iff_compact_countableSpread.mpr fun X _ _ _ _ _ _ ↦
    h X inferInstance inferInstance inferInstance inferInstance)

/-- Rule `Fp => Hp`. -/
theorem Fp_imp_Hp (h : Fp) : Hp := by
  classical
  intro X _ _ _ _ _
  have hcwh := CompactHausdorff.corsonCompact_open_alephOneCWH_of_weightLeAlephOne (X := X)
    fun Y _ _ _ _ A e he hsupp hA V hV D hD hd hc ↦ by
      have : NormalSpace V := completelyNormalSpace_iff_forall_normalSpace.1 inferInstance V
      have : LocallyCompactSpace V := hV.locallyCompactSpace
      obtain ⟨B, hB⟩ := CoherentNormality.exists_family (he.comp IsEmbedding.subtypeVal)
        (by simpa using hA)
      have hchar (x : V) : (𝓝 x).HasBasis (· ∈ range B ∩ {b | b ∈ 𝓝 x}) id := by
        refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨b, hb, hbt⟩ ↦ Filter.mem_of_superset hb.2 hbt⟩⟩
        obtain ⟨U, hUt, hU, hxU⟩ := mem_nhds_iff.mp ht
        obtain ⟨K, hK, hxK, hKU⟩ := exists_compact_subset hU hxU
        obtain ⟨i, hi1, hi2⟩ := hB K U hK hU hKU
        exact ⟨B i, ⟨⟨i, rfl⟩, Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp hxK) hi1⟩,
          hi2.trans hUt⟩
      obtain ⟨O, hO, hdisj⟩ := h V inferInstance inferInstance (fun x ↦ ⟨_, hchar x,
        (mk_le_mk_of_subset inter_subset_left).trans (mk_range_le.trans (by simp))⟩)
        D hD ⟨hd⟩ (by simpa using hc)
      exact ⟨O, fun d ↦ (hO d).1, fun d ↦ (hO d).2, hdisj⟩
  rw [CompactHausdorff.hereditarilyParacompactSpace_iff_open_paracompact]
  intro U hUo
  have : NormalSpace U := completelyNormalSpace_iff_forall_normalSpace.1 inferInstance U
  have : LocallyCompactSpace U := hUo.locallyCompactSpace
  refine MaMetaLindelof.paracompactSpace_of_alephOneCWH U (fun 𝒰 h𝒰o h𝒰cov ↦ ?_)
    fun D hD hd hc ↦ hcwh U hUo D hD hd (by simpa using hc)
  choose O hO hOeq using fun V : 𝒰 ↦ isOpen_induced_iff.1 (h𝒰o V.val V.property)
  obtain ⟨κ, W, hWo, hWref, hWpc, hWcov⟩ :=
    CompactHausdorff.corsonCompact_hereditarilyMetaLindelof (X := X) (I := 𝒰)
      (U := fun V ↦ O V ∩ U) fun V ↦ (hO V).inter hUo
  refine ⟨κ, fun k ↦ Subtype.val ⁻¹' W k, fun x ↦ hWpc x.val,
    fun k ↦ ⟨(hWo k).preimage continuous_subtypeVal, ?_⟩, ?_⟩
  · obtain ⟨V, hWV⟩ := hWref k
    exact ⟨V.val, V.property, fun x hx ↦ hOeq V ▸ (hWV hx).1⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨V, hV, hxV⟩ := mem_sUnion.1 (h𝒰cov.symm ▸ mem_univ x)
    have hxI : x.val ∈ ⋃ V' : 𝒰, (O V' ∩ U) := mem_iUnion.2 ⟨⟨V, hV⟩,
      show x ∈ Subtype.val ⁻¹' O ⟨V, hV⟩ from (hOeq ⟨V, hV⟩).symm ▸ hxV, x.property⟩
    rw [← hWcov] at hxI
    obtain ⟨k, hk⟩ := mem_iUnion.mp hxI
    exact mem_iUnion.mpr ⟨k, hk⟩

/-- Rule `C, J, KC => B`. -/
theorem C_and_J_and_KC_imp_B (hC : C) (hJ : J) (hK : KC) : B := by
  intro X _ _ _ _
  refine ⟨fun u _ ↦ ?_⟩
  let K : Set X := closure (range u)
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let v (n : ℕ) : K := ⟨u n, subset_closure (mem_range_self n)⟩
  have : SeparableSpace K := by
    refine ⟨range v, countable_range _, fun x ↦ ?_⟩
    rw [closure_subtype, ← range_comp]
    exact x.property
  have : CompletelyNormalSpace K := IsEmbedding.subtypeVal.completelyNormalSpace
  have : CountablyTightSpace K := hJ K
  let R : Set K := {x | MapClusterPt x Filter.atTop v}
  have hRc : IsClosed R := isClosed_setOfPred_clusterPt
  have hR : Nonempty R := by
    obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (Filter.map v Filter.atTop)
    exact ⟨⟨x, hx⟩⟩
  have : CompactSpace R := isCompact_iff_compactSpace.mp hRc.isCompact
  have : CountablyTightSpace R := CountablyTightSpace.subtype R
  obtain ⟨x, B, hB, hBc⟩ := hK R hR inferInstance inferInstance inferInstance
  obtain ⟨f, hf, hx⟩ := exists_subseq_tendsto_of_character_lt_pseudoIntersectionNumber x hB
    (hBc.trans_lt (aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber (C_iff.mp hC)))
  exact ⟨x.val.val, mem_univ _, f, hf, (continuous_subtypeVal.tendsto x.val).comp hx⟩

/-- Rule `MG, MR => C2`. -/
theorem MG_and_MR_imp_C2 (hg : MG) (hr : MR) : C2 :=
  continuum_eq_aleph_two_of_millerReaping_of_millerGrouping hr hg

end TopologyByExample.UniversePrinciple
