/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.HairyColimit
public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.ClubFan
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.LeafBundle019
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.TinyBundle007
public import TopologyByExample.Theorems.BetaPairs
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CorsonPerfectlyNormal
public import TopologyByExample.Theorems.DyadicCardinalCriteria
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle007
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle021
public import TopologyByExample.Theorems.TinyBundle032
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.LeafBundle021
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.SparseTwin074
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.LeafBundle031
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle012

/-!
# Iterated hairy colimit of the long circle

Applying `HairyColimit.Space` to the long circle `OnePoint OpenLongRay` with unit interval `[0, 1]`
hairs produces a σ-compact, non-compact, meagre, completely normal (`T₅`), non-countably tight,
non-ccc, connected, locally connected, arc-connected, non-locally-path-connected Hausdorff space of
cardinality `𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.HairyLongCircle

/-- The long circle `OnePoint OpenLongRay`. -/
abbrev Base : Type := OnePoint OpenLongRay

/-- Iterated hairy colimit of the long circle with `[0, 1]` hairs. -/
abbrev Space : Type := HairyColimit.Space Base unitInterval (0 : unitInterval)

instance : Nontrivial Space :=
  ⟨⟨HairyColimit.embedBase (0 : unitInterval) OnePoint.infty,
    HairyColimit.embedBase (0 : unitInterval) (default : OpenLongRay), fun h ↦ by
      have h1 := congrArg HairyColimit.retractBase h
      exact (OnePoint.coe_ne_infty (default : OpenLongRay)) h1.symm⟩⟩

private theorem not_isOpen_zero_I : ¬IsOpen ({(0 : unitInterval)} : Set unitInterval) := by
  intro ho
  have hcl : IsClopen ({(0 : unitInterval)} : Set unitInterval) := ⟨isClosed_singleton, ho⟩
  rcases isClopen_iff.mp hcl with h0 | h1
  · exact Set.eq_empty_iff_forall_notMem.mp h0 0 rfl
  · have : (1 : unitInterval) ∈ ({(0 : unitInterval)} : Set unitInterval) :=
      h1.symm ▸ mem_univ (1 : unitInterval)
    exact zero_ne_one (mem_singleton_iff.mp this).symm

private theorem base_t5 : CompletelyNormalSpace Base :=
  completelyNormalSpace_onePoint

private theorem base_not_countable : ¬Countable Base := by
  intro hcnt
  have h1 : Countable OpenLongRay :=
    Function.Injective.countable (f := ((↑) : OpenLongRay → Base)) OnePoint.coe_injective
  let emb : OmegaOne → OpenLongRay :=
    fun α ↦ ⟨toLex (α, ⟨1 / 2, by norm_num, by norm_num⟩), by
      change (⊥ : LongRay) < toLex (α, ⟨1 / 2, by norm_num, by norm_num⟩)
      exact lt_of_le_of_ne bot_le fun h ↦ by
        have hsnd := congrArg (fun z : LongRay ↦ ((ofLex z).2 : ℝ)) h
        norm_num [show (⊥ : LongRay) = toLex (⊥, ⟨0, left_mem_Ico.mpr zero_lt_one⟩) from rfl]
          at hsnd⟩
  have hinj : Function.Injective emb := fun α β h ↦ by
    have h1' : toLex (α, (⟨1 / 2, by norm_num, by norm_num⟩ : Ico (0 : ℝ) 1)) =
        toLex (β, ⟨1 / 2, by norm_num, by norm_num⟩) := congrArg Subtype.val h
    exact congrArg Prod.fst (Equiv.injective toLex h1')
  have : Countable OmegaOne := Function.Injective.countable hinj
  have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact not_lt_of_ge hle aleph0_lt_aleph_one

private theorem base_card : #Base = 𝔠 := by
  apply le_antisymm
  · change #(Option OpenLongRay) ≤ 𝔠
    rw [mk_option]
    have hL : #LongRay ≤ 𝔠 := by
      change #(OmegaOne × Ico (0 : ℝ) 1) ≤ 𝔠
      rw [mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne]
      have hI : #(Ico (0 : ℝ) 1) ≤ 𝔠 := (mk_subtype_le _).trans mk_real.le
      exact mul_le_of_le aleph0_le_continuum aleph_one_le_continuum hI
    have hOL : #OpenLongRay ≤ 𝔠 := (mk_subtype_le _).trans hL
    exact add_le_of_le aleph0_le_continuum hOL (one_le_aleph0.trans aleph0_le_continuum)
  · let f : Ioo (0 : ℝ) 1 → Base := fun t ↦
      ((⟨toLex ((⊥ : OmegaOne), ⟨t.val, t.property.1.le, t.property.2⟩), by
        change (⊥ : LongRay) < toLex ((⊥ : OmegaOne), ⟨t.val, t.property.1.le, t.property.2⟩)
        exact lt_of_le_of_ne bot_le fun h ↦ by
          have hsnd := congrArg (fun z : LongRay ↦ ((ofLex z).2 : ℝ)) h
          have ht0 : (0 : ℝ) = t.val := hsnd
          linarith [t.property.1]⟩ : OpenLongRay) : Base)
    have hinj : Function.Injective f := fun a b h ↦ by
      have h1 := congrArg Subtype.val (OnePoint.coe_injective h)
      have h2 := congrArg (fun z : LongRay ↦ ((ofLex z).2 : ℝ)) h1
      exact Subtype.ext h2
    have hle : #(Ioo (0 : ℝ) 1) ≤ #Base := Cardinal.mk_le_of_injective hinj
    rwa [mk_Ioo_real zero_lt_one] at hle

private theorem countablyTight_of_isEmbedding {A B : Type*} [TopologicalSpace A]
    [TopologicalSpace B] [CountablyTightSpace B] {f : A → B} (hf : IsEmbedding f) :
    CountablyTightSpace A := by
  constructor
  intro S x hx
  have hmem : f x ∈ closure (f '' S) := by
    rw [hf.isInducing.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨C, hCS, hCcnt, hfxC⟩ := CountablyTightSpace.out (f '' S) (f x) hmem
  refine ⟨f ⁻¹' C, fun a ha ↦ ?_, hCcnt.preimage hf.injective, ?_⟩
  · obtain ⟨a', ha'S, ha'eq⟩ := hCS ha
    exact (hf.injective ha'eq) ▸ ha'S
  · rw [hf.isInducing.closure_eq_preimage_closure_image]
    have heq : f '' (f ⁻¹' C) = C :=
      image_preimage_eq_iff.mpr (hCS.trans (image_subset_range _ _))
    rwa [mem_preimage, heq]

/-- `Space` is completely normal (`T₅`). -/
theorem completelyNormal : CompletelyNormalSpace Space := by
  have : CompletelyNormalSpace Base := base_t5
  exact HairyColimit.completelyNormalSpace (0 : unitInterval)

/-- `Space` is meagre (not of second category). -/
theorem meagre : IsMeagre (Set.univ : Set Space) :=
  HairyColimit.isMeagre not_isOpen_zero_I

/-- `Space` is not compact. -/
theorem not_compact : ¬CompactSpace Space :=
  HairyColimit.not_compactSpace not_isOpen_zero_I

/-- `Space` fails the countable chain condition. -/
theorem not_ccc :
    ¬(∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  HairyColimit.not_ccc base_not_countable

/-- `Space` is connected. -/
theorem connected : ConnectedSpace Space := by
  have hpc : PathConnectedSpace Base :=
    ⟨⟨OnePoint.infty⟩, fun x y ↦ by
      by_cases h : x = y
      · subst h; exact Joined.refl _
      · obtain ⟨γ, _⟩ := LongCircle.injectivelyPathConnectedSpace.exists_injective_path x y h
        exact ⟨γ⟩⟩
  have : ConnectedSpace Base := hpc.connectedSpace
  exact HairyColimit.connectedSpace (0 : unitInterval)

/-- `Space` is locally connected. -/
theorem locallyConnected : LocallyConnectedSpace Space := by
  have : LocallyConnectedSpace Base := LongCircle.locallyConnectedSpace
  have : LocallyConnectedSpace unitInterval :=
    locallyConnectedSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩
  exact HairyColimit.locallyConnectedSpace (0 : unitInterval)

/-- `Space` is arc connected. -/
theorem arcConnected : InjectivelyPathConnectedSpace Space := by
  have : InjectivelyPathConnectedSpace Base := LongCircle.injectivelyPathConnectedSpace
  have : InjectivelyPathConnectedSpace unitInterval := injectivelyPathConnectedSpace_unitInterval
  exact HairyColimit.arcConnectedSpace (0 : unitInterval)

/-- `Space` is not locally path connected, since it retracts continuously onto the long circle. -/
theorem not_locallyPathConnected : ¬LocallyPathConnectedSpace Space := by
  intro h
  apply LongCircle.not_locallyPathConnectedSpace
  let e : Base → Space := HairyColimit.embedBase (0 : unitInterval)
  let r : Space → Base := HairyColimit.retractBase
  have he : Continuous e := (HairyColimit.isClosedEmbedding_embedBase (0 : unitInterval)).continuous
  have hr : Continuous r := HairyColimit.continuous_retractBase (0 : unitInterval)
  have hre : ∀ x : Base, r (e x) = x := fun _ ↦ rfl
  refine ⟨fun x ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨V, ⟨hV, _⟩, hVU⟩ ↦ Filter.mem_of_superset hV hVU⟩⟩⟩
  have hpre : r ⁻¹' U ∈ 𝓝 (e x) := hr.continuousAt.preimage_mem_nhds (by simpa [hre] using hU)
  obtain ⟨W, ⟨hW, hWpc⟩, hWU⟩ := (h.path_connected_basis (e x)).mem_iff.1 hpre
  refine ⟨r '' W, ⟨?_, hWpc.image hr⟩, image_subset_iff.mpr hWU⟩
  have hsub : e ⁻¹' W ⊆ r '' W := fun y hy ↦ ⟨e y, hy, hre y⟩
  exact Filter.mem_of_superset (he.continuousAt.preimage_mem_nhds hW) hsub

/-- `Space` fails countable tightness, since it contains the long circle as a closed subspace. -/
theorem not_countablyTight : ¬CountablyTightSpace Space := by
  intro hct
  apply CompactHausdorff.longCircle_not_countablyTight
  exact countablyTight_of_isEmbedding
    (HairyColimit.isClosedEmbedding_embedBase (0 : unitInterval)).isEmbedding

/-- `Space` has cardinality `𝔠`. -/
theorem card : #Space = 𝔠 := by
  have : Infinite Base := by
    rw [← Cardinal.aleph0_le_mk_iff, base_card]
    exact aleph0_le_continuum
  have hI : #(unitInterval) ≤ #Base := by
    rw [base_card]
    exact (mk_Icc_real zero_lt_one).le
  rw [HairyColimit.card_eq_left (0 : unitInterval) hI, base_card]

end TopologyByExample.HairyLongCircle
