/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import all TopologyByExample.OpenProblems.Resolved.CoherentNormality.UnpredictableHp
import TopologyByExample.OpenProblems.Resolved.CompletelyNormalCompactTriples
import TopologyByExample.OpenProblems.Resolved.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PrincipleRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.Theorems.TowerSeparation.SmallCharacter

/-!
# Topological properties of universes: collectionwise Hausdorff spaces and Corson compacta

Rules with conclusion `F` or `Hp` or the negation of one of them: normal first countable `T₁` spaces
are `ℵ₁`-collectionwise Hausdorff (`F`), and completely normal Corson compacta are hereditarily
paracompact (`Hp`). The principle `Fp` is the variant of `F` for points of character at most `ℵ₁`,
and the rules for it are here too. A theorem is named after its rule.

The rule from `MA1` to `Hp` applies the theorem of Gruenhage and Koszmider (*The Arkhangel'skiĭ–Tall
problem under Martin's Axiom*, Fund. Math. 149 (1996), 275–285), formalised under the direction of
Lucas Wiman (`OpenProblems.Solutions.TbeOp3691.proved`). The proof of `Fp_imp_Hp` follows the proof
of `UnpredictabilityPrinciple.hp`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.UniverseProperty

open CardinalCharacteristics OpenProblems.Solutions UniversePrinciple

/-- Rule `diamond-for-stationary-systems => F`. -/
theorem DS_imp_F (h : DS) : F := FleissnerAlephOneCwh.op3688 h

/-- Rule `martins-axiom-sigma-centred, ~ch => ~F`, from `𝔱 = 𝔠`. -/
theorem TC_and_not_ch_imp_not_F (h : TC) (hn : ¬(𝔠 : Cardinal.{0}) = ℵ₁) : ¬F := fun hf ↦
  C_imp_not_E (TC_and_not_BN_imp_C h (not_ch_imp_not_BN hn)) (F_imp_E hf)

/-- Rule `diamond-for-stationary-systems => Hp`. -/
theorem DS_imp_Hp (h : DS) : Hp := Hp_iff_catalogue.mpr
  (OpenProblems.Resolved.CompletelyNormalCompactTriples.not_op4813 h)

/-- Rule `~O, ~E => ~Hp`. -/
theorem not_O_and_not_E_imp_not_Hp (ho : ¬O) (he : ¬E) : ¬Hp := fun h ↦
  Hp_iff_catalogue.mp h (CorsonSouslinQ.exists_corsonCompactum
    (not_not.mp fun ht ↦ ho (O_iff.mpr ht)) (not_not.mp fun hq ↦ he (E_iff.mpr hq)))

/-- Rule `binary-souslin-tree, martins-axiom-sigma-centred, continuum-aleph-two => ~Hp`, from
`𝔱 = 𝔠`. -/
theorem SouslinTree_and_TC_and_C2_imp_not_Hp (hs : SouslinTree) (ht : TC) (hc : C2) : ¬Hp :=
  not_O_and_not_E_imp_not_Hp (SouslinTree_imp_not_O hs)
    (C_imp_not_E (TC_and_not_BN_imp_C ht fun h ↦ BN_imp_not_C2 h hc))

/-- `MA1` implies `Hp`. By the theorem of Gruenhage and Koszmider, under `MA(ℵ₁)` the open subspaces
of a completely normal Corson compactum, which are normal, locally compact and metalindelöf, are
paracompact. -/
theorem MA1_imp_Hp (h : MA1) : Hp := by
  intro X _ _ _ _ _
  rw [CompactHausdorff.hereditarilyParacompactSpace_iff_open_paracompact]
  intro U hU
  have : NormalSpace U := completelyNormalSpace_iff_forall_normalSpace.mp inferInstance U
  refine OpenProblems.Solutions.TbeOp3691.proved h U inferInstance hU.locallyCompactSpace
    inferInstance fun 𝒰 h𝒰 hcov ↦ ?_
  have hO (V : 𝒰) : ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = V.val :=
    isOpen_induced_iff.mp (h𝒰 V.val V.property)
  choose O hO hOV using hO
  obtain ⟨κ, W, hW, hWref, hWc, hWcov⟩ :=
    CompactHausdorff.corsonCompact_hereditarilyMetaLindelof (X := X) (I := 𝒰)
      (U := fun V ↦ O V ∩ U) fun V ↦ (hO V).inter hU
  refine ⟨κ, fun k ↦ Subtype.val ⁻¹' W k, fun x ↦ hWc x.val, fun k ↦
    ⟨(hW k).preimage continuous_subtypeVal, ?_⟩, Set.eq_univ_of_forall fun x ↦ ?_⟩
  · obtain ⟨V, hV⟩ := hWref k
    exact ⟨V.val, V.property, fun x hx ↦ hOV V ▸ (hV hx).1⟩
  · obtain ⟨V, hV, hx⟩ := Set.mem_sUnion.mp (hcov.symm ▸ Set.mem_univ x)
    have hxO : x ∈ Subtype.val ⁻¹' O ⟨V, hV⟩ := (hOV ⟨V, hV⟩).symm ▸ hx
    have hxU : x.val ∈ ⋃ V : 𝒰, O V ∩ U := Set.mem_iUnion.mpr ⟨⟨V, hV⟩, hxO, x.property⟩
    rw [← hWcov] at hxU
    simpa using hxU

/-- Rule `Co => Hp`. -/
theorem Co_imp_Hp (h : Co) : Hp := MA1_imp_Hp (Co_imp_MA1 h)

end TopologyByExample.UniverseProperty

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics UniverseProperty

/-- Rule `DS => Fp`. -/
theorem DS_imp_Fp (h : DS) : Fp := fun _ _ _ _ hX _ hDc hDd hD ↦
  CompactHausdorff.diamondStat_aleph_one_normal_separated
    (h _ Cardinal.aleph0_lt_aleph_one Cardinal.isRegular_aleph_one) hX hDc hDd hD

/-- Rule `Fp => F`. -/
theorem Fp_imp_F (h : Fp) : F := by
  intro X _ hn ht hf
  refine h X hn ht fun x ↦ ?_
  obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
  refine ⟨range B, ⟨fun s ↦ ?_⟩, (mk_le_aleph0_iff.mpr (countable_range B)).trans
    aleph0_lt_aleph_one.le⟩
  rw [hB.mem_iff]
  simp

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

end TopologyByExample.UniversePrinciple
