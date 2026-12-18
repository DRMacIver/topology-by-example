/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformAttachmentFans
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Tactic.TypeStar

/-!
# Local and covering properties of the uniform attachment to punctured fans

The core of the attachment is an open copy of the uniform ultrafilter space on
`ω₁ × ℕ`, and it is a retract of the whole space. Many properties of that space pass to
the attachment through this embedding and retraction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.KnasterKuratowski

namespace TopologyByExample.UltrafilterAttachment

open UniformUltrafilterOmegaOne

section Core

variable {D : Type} [TopologicalSpace D] {K : Set D}

/-- The core of the uniform attachment. -/
abbrev Att (K : Set D) := UltrafilterAttachment UniformUltrafilterOmegaOne.ultra K

theorem continuous_core : Continuous (core : UniformUltrafilterOmegaOne → Att K) := by
  refine continuous_def.mpr fun U hu ↦ ?_
  rw [UniformUltrafilterOmegaOne.isOpen_iff]
  by_cases h : (core ⁻¹' U : Set UniformUltrafilterOmegaOne).Nonempty
  · obtain ⟨a, ha⟩ := h
    exact Or.inl (hu.2 (core a) ha trivial)
  · exact Or.inr (not_nonempty_iff_eq_empty.mp h)

/-- Collapse the base to a chosen point of the core. -/
def retr (p : UniformUltrafilterOmegaOne) : Att K → UniformUltrafilterOmegaOne :=
  Sum.elim id (fun _ ↦ p)

theorem continuous_retr (p : UniformUltrafilterOmegaOne) : Continuous (retr (K := K) p) := by
  refine continuous_def.mpr fun U hu ↦ ⟨?_, ?_⟩
  · exact hu.preimage (continuous_const (X := D) (y := p))
  · intro x hx _
    exact mem_ultra_of_isOpen hu ⟨retr p x, hx⟩

omit [TopologicalSpace D] in
theorem surjective_retr (p : UniformUltrafilterOmegaOne) :
    Function.Surjective (retr (K := K) p) := fun a ↦ ⟨core a, rfl⟩

theorem isEmbedding_core : IsEmbedding (core : UniformUltrafilterOmegaOne → Att K) :=
  Function.LeftInverse.isEmbedding (f := retr (K := K) (⊥, 0)) (fun _ ↦ rfl)
    (continuous_retr _) continuous_core

theorem isOpen_range_core : IsOpen (range (core : UniformUltrafilterOmegaOne → Att K)) := by
  refine ⟨?_, fun _ _ _ ↦ ?_⟩
  · have : base ⁻¹' range (core : UniformUltrafilterOmegaOne → Att K) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro d ⟨a, ha⟩
      exact Sum.inl_ne_inr ha
    rw [this]
    exact isOpen_empty
  · have : core ⁻¹' range (core : UniformUltrafilterOmegaOne → Att K) = univ :=
      eq_univ_of_forall fun a ↦ mem_range_self a
    rw [this]
    exact univ_mem

theorem isOpenEmbedding_core : IsOpenEmbedding (core : UniformUltrafilterOmegaOne → Att K) :=
  ⟨isEmbedding_core, isOpen_range_core⟩

/-- A core point has no countable neighbourhood basis. -/
theorem not_firstCountableTopology_att : ¬ FirstCountableTopology (Att K) := fun _ ↦
  not_firstCountableTopology (isEmbedding_core (K := K)).isInducing.firstCountableTopology

theorem not_lindelofSpace_att : ¬ LindelofSpace (Att K) := by
  intro _
  exact not_lindelofSpace (LindelofSpace.of_continuous_surjective
    (continuous_retr (K := K) (⊥, 0)) (surjective_retr _))

theorem not_sigmaCompactSpace_att : ¬ SigmaCompactSpace (Att K) := by
  intro _
  exact not_sigmaCompactSpace (sigmaCompactSpace_of_surjective
    (continuous_retr (K := K) (⊥, 0)) (surjective_retr _))

theorem not_baireSpace_att : ¬ BaireSpace (Att K) := by
  intro _
  exact not_baireSpace (isOpenEmbedding_core (K := K)).baireSpace

theorem not_weaklyLocallyCompactSpace_att : ¬ WeaklyLocallyCompactSpace (Att K) := by
  intro h
  let a : UniformUltrafilterOmegaOne := (⊥, 0)
  obtain ⟨C, hC, hn⟩ := h.exists_compact_mem_nhds (core a : Att K)
  obtain ⟨U, hUC, hU, hx⟩ := mem_nhds_iff.mp hn
  have hfin : (core ⁻¹' C : Set UniformUltrafilterOmegaOne).Finite :=
    ((anticompactSpace _ (hC.image (continuous_retr (K := K) a))).subset
      fun b hb ↦ ⟨core b, hb, rfl⟩)
  exact notMem_ultra_of_countable hfin.countable
    (mem_of_superset (hU.2 _ hx trivial) (preimage_mono hUC))

theorem not_countablyTight_att : ¬ CountablyTightSpace (Att K) := by
  rintro ⟨h⟩
  let a : UniformUltrafilterOmegaOne := (⊥, 0)
  let S : Set (Att K) := core '' {a}ᶜ
  have hS : (core (K := K) a : Att K) ∈ closure S := by
    rw [mem_closure_iff]
    intro U hU hx
    have h1 := hU.2 _ hx trivial
    have h2 : ({a}ᶜ : Set UniformUltrafilterOmegaOne) ∈ ultra :=
      mem_ultra_of_countable_compl (by rw [compl_compl]; exact countable_singleton a)
    obtain ⟨b, hb1, hb2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h1 h2)
    exact ⟨core b, hb1, b, hb2, rfl⟩
  obtain ⟨C, hCS, hCc, hxC⟩ := h S _ hS
  rw [mem_closure_iff] at hxC
  let U : Set (Att K) := core '' (core ⁻¹' C)ᶜ
  have hU : IsOpen U := by
    refine ⟨?_, fun _ _ _ ↦ ?_⟩
    · have : base ⁻¹' U = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro d ⟨b, _, hb⟩
        exact Sum.inl_ne_inr hb
      rw [this]
      exact isOpen_empty
    · rw [show core ⁻¹' U = (core ⁻¹' C)ᶜ from preimage_image_eq _ Sum.inl_injective]
      exact mem_ultra_of_countable_compl (by
        rw [compl_compl]; exact hCc.preimage Sum.inl_injective)
  have hxU : (core a : Att K) ∈ U := by
    refine ⟨a, ?_, rfl⟩
    intro hc
    obtain ⟨b, hb, hba⟩ := hCS hc
    exact hb (Sum.inl_injective hba)
  obtain ⟨y, hyU, hyC⟩ := hxC U hU hxU
  obtain ⟨b, hb, rfl⟩ := hyU
  exact hb hyC

/-- A regular open set containing one core point contains the whole core. -/
theorem range_core_subset_of_isRegularOpen {v : Set (Att K)} (hv : IsRegularOpen v)
    {a : UniformUltrafilterOmegaOne} (hav : (core a : Att K) ∈ v) :
    range (core : UniformUltrafilterOmegaOne → Att K) ⊆ v := by
  have hv' : interior (closure v) = v := hv
  have hvo : IsOpen v := by
    rw [← hv']
    exact isOpen_interior
  have hsub : range (core : UniformUltrafilterOmegaOne → Att K) ⊆ closure v := by
    rintro _ ⟨c, rfl⟩
    rw [mem_closure_iff]
    intro N hN hc
    obtain ⟨d, hd1, hd2⟩ := Ultrafilter.nonempty_of_mem
      (inter_mem (hN.2 _ hc trivial) (hvo.2 _ hav trivial))
    exact ⟨core d, hd1, hd2⟩
  rw [← hv']
  exact interior_maximal hsub isOpen_range_core

theorem not_semiregularSpace_att : ¬ SemiregularSpace (Att K) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne UniformUltrafilterOmegaOne
  let U : Set (Att K) := core '' {b}ᶜ
  have hU : IsOpen U := by
    refine ⟨?_, fun _ _ _ ↦ ?_⟩
    · have : base ⁻¹' U = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro d ⟨c, _, hc⟩
        exact Sum.inl_ne_inr hc
      rw [this]
      exact isOpen_empty
    · rw [show core ⁻¹' U = {b}ᶜ from preimage_image_eq _ Sum.inl_injective]
      exact mem_ultra_of_countable_compl (by rw [compl_compl]; exact countable_singleton b)
  have haU : (core a : Att K) ∈ U := ⟨a, hab, rfl⟩
  obtain ⟨v, hv, hav, hvU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open haU hU
  obtain ⟨c, hc, hcb⟩ := hvU (range_core_subset_of_isRegularOpen hv hav (mem_range_self b))
  exact hc (Sum.inl_injective hcb)

theorem not_semiHausdorffSpace_att : ¬ SemiHausdorffSpace (Att K) := by
  rintro ⟨h⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne UniformUltrafilterOmegaOne
  obtain ⟨v, hv, hav, hbv⟩ := h (show (core a : Att K) ≠ core b from fun he ↦
    hab (Sum.inl_injective he))
  exact hbv (range_core_subset_of_isRegularOpen hv hav (mem_range_self b))

theorem not_locallyCountableSpace_att : ¬ LocallyCountableSpace (Att K) := by
  rintro ⟨h⟩
  obtain ⟨s, hs, hc⟩ := h (core (⊥, 0) : Att K)
  obtain ⟨U, hUs, hU, hx⟩ := mem_nhds_iff.mp hs
  exact notMem_ultra_of_countable (hc.preimage Sum.inl_injective)
    (mem_of_superset (hU.2 _ hx trivial) (preimage_mono hUs))

theorem not_locallyHausdorffSpace_att : ¬ LocallyHausdorffSpace (Att K) := by
  rintro ⟨h⟩
  let a : UniformUltrafilterOmegaOne := (⊥, 0)
  obtain ⟨s, hs, hT2⟩ := h (core a : Att K)
  obtain ⟨U, hUs, hU, haU⟩ := mem_nhds_iff.mp hs
  have hUa : (core ⁻¹' U : Set UniformUltrafilterOmegaOne) ∈ ultra := hU.2 _ haU trivial
  have h2 : ({a}ᶜ : Set UniformUltrafilterOmegaOne) ∈ ultra :=
    mem_ultra_of_countable_compl (by rw [compl_compl]; exact countable_singleton a)
  obtain ⟨b, hbU, hba⟩ := Ultrafilter.nonempty_of_mem (inter_mem hUa h2)
  have hne : (⟨core a, hUs haU⟩ : s) ≠ ⟨core b, hUs hbU⟩ := fun he ↦
    hba (Sum.inl_injective (congrArg Subtype.val he)).symm
  obtain ⟨V, W, hV, hW, haV, hbW, hVW⟩ := t2_separation hne
  obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.mp hW
  have h3 := inter_mem (inter_mem (hV'.2 _ haV trivial) (hW'.2 _ hbW trivial)) hUa
  obtain ⟨c, ⟨hc1, hc2⟩, hc3⟩ := Ultrafilter.nonempty_of_mem h3
  exact (disjoint_left.mp hVW) (show (⟨core c, hUs hc3⟩ : s) ∈ Subtype.val ⁻¹' V' from hc1)
    hc2

theorem punctiformSpace_att [TotallyDisconnectedSpace D] : PunctiformSpace (Att K) := by
  refine ⟨fun C hC hp ↦ ?_⟩
  by_cases h : (core ⁻¹' C : Set UniformUltrafilterOmegaOne) ∈ ultra
  · exfalso
    have hfin : (core ⁻¹' C : Set UniformUltrafilterOmegaOne).Finite :=
      (anticompactSpace _ (hC.image (continuous_retr (K := K) (⊥, 0)))).subset
        fun b hb ↦ ⟨core b, hb, rfl⟩
    exact notMem_ultra_of_countable hfin.countable h
  · exact subsingleton_of_small hp h

theorem not_coveringDimLe_att (n : ℕ) : ¬ CoveringDimLe (Att K) n := by
  intro h
  let c : Fin (n + 2) → UniformUltrafilterOmegaOne := fun i ↦ (⊥, (i : ℕ))
  have hc : Function.Injective c := fun i j hij ↦ Fin.ext (congrArg Prod.snd hij)
  let U : Fin (n + 2) → Set (Att K) := fun i ↦ {x | ∀ j, j ≠ i → x ≠ core (c j)}
  have hU : ∀ i, IsOpen (U i) := by
    intro i
    refine ⟨?_, fun _ _ _ ↦ ?_⟩
    · have : base ⁻¹' U i = univ := eq_univ_of_forall fun d j _ hd ↦ Sum.inr_ne_inl hd
      rw [this]
      exact isOpen_univ
    · apply mem_ultra_of_countable_compl
      refine ((Set.finite_range c).countable).mono ?_
      intro a ha
      simp only [mem_compl_iff, mem_preimage, U, mem_ofPred_eq, not_forall, not_not] at ha
      obtain ⟨j, _, hj⟩ := ha
      exact ⟨j, (Sum.inl_injective hj).symm⟩
  have hcov : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : ∃ j, x = core (c j)
    · obtain ⟨j, rfl⟩ := hx
      exact ⟨j, fun j' hj' hh ↦ hj' (hc (Sum.inl_injective hh)).symm⟩
    · exact ⟨0, fun j _ hh ↦ hx ⟨j, hh⟩⟩
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ := h (n + 2) U hU hcov
  have hmem : ∀ j, (core (c j) : Att K) ∈ V j := by
    intro j
    have : (core (c j) : Att K) ∈ ⋃ i, V i := hVcov ▸ mem_univ _
    obtain ⟨i, hi⟩ := mem_iUnion.mp this
    by_cases hij : i = j
    · exact hij ▸ hi
    · exact absurd rfl (hVU i hi j (Ne.symm hij))
  have hlarge : ∀ j, (core ⁻¹' V j : Set UniformUltrafilterOmegaOne) ∈ ultra :=
    fun j ↦ (hVo j).2 _ (hmem j) trivial
  have hall : (⋂ j, core ⁻¹' V j : Set UniformUltrafilterOmegaOne) ∈ ultra :=
    (Filter.iInter_mem (f := (ultra : Filter UniformUltrafilterOmegaOne))).2 hlarge
  obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem hall
  have hset : {i | (core a : Att K) ∈ V i} = univ :=
    eq_univ_of_forall fun j ↦ mem_iInter.mp ha j
  have := hord (core a)
  rw [hset, Set.ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at this
  omega

theorem not_dimAtMostOneSpace_att : ¬ DimAtMostOneSpace (Att K) := fun ⟨h⟩ ↦
  not_coveringDimLe_att 1 h

theorem not_finiteDimensionalSpace_att : ¬ FiniteDimensionalSpace (Att K) := fun ⟨n, h⟩ ↦
  not_coveringDimLe_att n h

theorem not_sigmaConnected_att : ¬ RadialMore.SigmaConnected (Att K) := by
  rintro ⟨h⟩
  let f : Att K → ℕ := Sum.elim (fun a ↦ a.2) (fun _ ↦ 0)
  have hf : ∀ n, IsClosed {x | f x = n} := by
    intro n
    rw [← isOpen_compl_iff]
    refine ⟨?_, fun x _ _ ↦ ?_⟩
    · change IsOpen {_d : D | ¬ ((0 : ℕ) = n)}
      exact isOpen_const
    · refine mem_of_superset (tail_mem_ultra (n + 1)) fun a ha hh ↦ ?_
      have h1 : n + 1 ≤ a.2 := ha
      have h2 : a.2 = n := hh
      omega
  have := h f hf (core (⊥, 0)) (core (⊥, 1))
  exact absurd (show (0 : ℕ) = 1 from this) (by norm_num)

/-- A space with a σ-locally finite base is first countable. -/
theorem firstCountableTopology_of_sigmaLocallyFiniteBase {X : Type*} [TopologicalSpace X]
    [h : SigmaLocallyFiniteBase X] : FirstCountableTopology X := by
  obtain ⟨B, hB, hlf⟩ := h.exists_basis
  refine ⟨fun x ↦ ?_⟩
  refine HasCountableBasis.isCountablyGenerated ⟨hB.nhds_hasBasis (a := x), ?_⟩
  have : {t | t ∈ ⋃ n, B n ∧ x ∈ t} = ⋃ n, {t | t ∈ B n ∧ x ∈ t} := by
    ext t
    simp only [mem_ofPred_eq, mem_iUnion]
    constructor
    · rintro ⟨⟨n, hn⟩, hx⟩
      exact ⟨n, hn, hx⟩
    · rintro ⟨n, hn, hx⟩
      exact ⟨⟨n, hn⟩, hx⟩
  rw [this]
  refine countable_iUnion fun n ↦ ?_
  obtain ⟨V, hV, hfin⟩ := hlf n x
  have hfin' : {b : B n | x ∈ (b : Set X)}.Finite :=
    hfin.subset fun b hb ↦ ⟨x, hb, mem_of_mem_nhds hV⟩
  refine (hfin'.image Subtype.val).countable.mono ?_
  rintro t ⟨htB, htx⟩
  exact ⟨⟨t, htB⟩, htx, rfl⟩

theorem not_sigmaLocallyFiniteBase_att : ¬ SigmaLocallyFiniteBase (Att K) := fun _ ↦
  not_firstCountableTopology_att (K := K) (firstCountableTopology_of_sigmaLocallyFiniteBase)

end Core


section Homogeneity

/-- Some core point has no countable neighbourhood basis. -/
theorem exists_core_not_countablyGenerated :
    ∃ p : UniformUltrafilterOmegaOne, ¬ (𝓝 (core p : UniformFans)).IsCountablyGenerated := by
  by_contra h
  push Not at h
  refine not_firstCountableTopology ⟨fun p ↦ ?_⟩
  rw [(isEmbedding_core (K := bands)).isInducing.nhds_eq_comap]
  have := h p
  infer_instance

theorem isOpen_low : IsOpen low :=
  isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const

theorem baseParam_mem_low : baseParam ∈ low := by
  change (0 : ℝ) < 1 / 4
  norm_num

theorem isOpenMap_lowerBand (i : WithDiscreteTopology ℝ) :
    IsOpenMap (lowerBand (F := UniformUltrafilterOmegaOne.ultra) i) := by
  intro U hu
  have he : lowerBand (F := UniformUltrafilterOmegaOne.ultra) i '' U =
      base (K := bands) (F := UniformUltrafilterOmegaOne.ultra) ''
        (Sum.inl '' ({i} ×ˢ (Subtype.val '' U))) := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨Sum.inl (i, p.val), ⟨(i, p.val), ⟨rfl, p, hp, rfl⟩, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨⟨j, _⟩, ⟨hij, p, hp, rfl⟩, rfl⟩, rfl⟩
      cases (show j = i from hij)
      exact ⟨p, hp, rfl⟩
  rw [he]
  refine ⟨?_, ?_⟩
  · rw [preimage_image_eq _ isClosedEmbedding_base.injective]
    exact isOpenMap_inl _ ((isOpen_discrete _).prod (isOpen_low.isOpenMap_subtypeVal _ hu))
  · rintro _ ⟨_, ⟨⟨_, _⟩, ⟨_, p, _, rfl⟩, rfl⟩, rfl⟩ hm
    have hlt : p.val.val.2 < (1 : ℝ) / 4 := p.property
    exact (hlt.not_ge hm).elim

theorem isOpenEmbedding_lowerBand (i : WithDiscreteTopology ℝ) :
    IsOpenEmbedding (lowerBand (F := UniformUltrafilterOmegaOne.ultra) i) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ ?_ (isOpenMap_lowerBand i)
  · exact isClosedEmbedding_base.continuous.comp
      (continuous_inl.comp (continuous_const.prodMk continuous_subtypeVal))
  · intro q r h
    exact Subtype.ext (congrArg Prod.snd (Sum.inl_injective (Sum.inr_injective h)))

/-- The attachment is not homogeneous. -/
theorem uniform_not_homogeneousSpace : ¬ HomogeneousSpace UniformFans := by
  rintro ⟨h⟩
  obtain ⟨p, hp⟩ := exists_core_not_countablyGenerated
  let q : low := ⟨baseParam, baseParam_mem_low⟩
  let i := WithTopology.toTopology ⊥ (0 : ℝ)
  have hq : (𝓝 (lowerBand (F := UniformUltrafilterOmegaOne.ultra) i q :
      UniformFans)).IsCountablyGenerated := by
    rw [← (isOpenEmbedding_lowerBand i).map_nhds_eq q]
    infer_instance
  obtain ⟨g, hg⟩ := h (lowerBand i q) (core p)
  apply hp
  have : 𝓝 (core p : UniformFans) = map g (𝓝 (lowerBand i q : UniformFans)) := by
    rw [g.map_nhds_eq, hg]
  rw [this]
  infer_instance

end Homogeneity

section Density

open scoped Cardinal

theorem mk_uniformUltrafilterOmegaOne_le : #UniformUltrafilterOmegaOne ≤ 𝔠 := by
  have h1 : #OmegaOne ≤ 𝔠 := by
    change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ 𝔠
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph_one_le_continuum
  calc #UniformUltrafilterOmegaOne = #OmegaOne * Cardinal.aleph0 := by
        simp [UniformUltrafilterOmegaOne, Cardinal.mk_prod]
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' h1 Cardinal.aleph0_le_continuum
    _ = 𝔠 := Cardinal.continuum_mul_self

theorem mk_fans_le : #Fans ≤ 𝔠 := by
  have h1 : #(WithDiscreteTopology ℝ) ≤ 𝔠 :=
    (Cardinal.mk_congr (WithTopology.equiv ℝ ⊥)).le.trans Cardinal.mk_real.le
  have h2 : #params ≤ 𝔠 :=
    (Cardinal.mk_set_le _).trans
      (by simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real,
        Cardinal.continuum_mul_self, le_refl])
  calc #Fans = #(WithDiscreteTopology ℝ) * #params := by simp [Fans, Cardinal.mk_prod]
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' h1 h2
    _ = 𝔠 := Cardinal.continuum_mul_self

/-- The attachment has a dense subset of the power of the continuum. -/
theorem uniform_density_le : Cardinals.density UniformFans ≤ 𝔠 := by
  let D : Set UniformFans :=
    range (core : UniformUltrafilterOmegaOne → UniformFans) ∪
      range (fun q : Fans ↦ (base (Sum.inl q) : UniformFans))
  have hD : Dense D := by
    intro x
    rcases x with a | (q | y)
    · exact subset_closure (Or.inl ⟨a, rfl⟩)
    · exact subset_closure (Or.inr ⟨q, rfl⟩)
    · refine closure_mono (subset_union_left (t := range fun q : Fans ↦
        (base (Sum.inl q) : UniformFans))) ?_
      change (base (Sum.inr y) : UniformFans) ∈
        closure (range (core : UniformUltrafilterOmegaOne → UniformFans))
      rw [mem_closure_iff]
      intro U hU hx
      obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem (hU.2 _ hx trivial)
      exact ⟨core a, ha, a, rfl⟩
  have hcard : #D ≤ 𝔠 := by
    refine (Cardinal.mk_union_le _ _).trans ?_
    have h1 : #(range (core : UniformUltrafilterOmegaOne → UniformFans)) ≤ 𝔠 :=
      Cardinal.mk_range_le.trans mk_uniformUltrafilterOmegaOne_le
    have h2 : #(range (fun q : Fans ↦ (base (Sum.inl q) : UniformFans))) ≤ 𝔠 :=
      Cardinal.mk_range_le.trans mk_fans_le
    calc _ ≤ 𝔠 + 𝔠 := add_le_add h1 h2
      _ = 𝔠 := Cardinal.continuum_add_self
  have hmem : #D ∈ {κ : Cardinal | ∃ D : Set UniformFans, Dense D ∧ #D = κ} :=
    ⟨D, hD, rfl⟩
  exact max_le Cardinal.aleph0_le_continuum ((csInf_le' hmem).trans hcard)

end Density

section Statements

theorem uniform_not_firstCountableTopology : ¬ FirstCountableTopology UniformFans :=
  not_firstCountableTopology_att

theorem uniform_not_countablyTightSpace : ¬ CountablyTightSpace UniformFans :=
  not_countablyTight_att

theorem uniform_not_lindelofSpace : ¬ LindelofSpace UniformFans := not_lindelofSpace_att

theorem uniform_not_sigmaCompactSpace : ¬ SigmaCompactSpace UniformFans :=
  not_sigmaCompactSpace_att

theorem uniform_not_baireSpace : ¬ BaireSpace UniformFans := not_baireSpace_att

theorem uniform_not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace UniformFans :=
  not_weaklyLocallyCompactSpace_att

theorem uniform_not_semiregularSpace : ¬ SemiregularSpace UniformFans :=
  not_semiregularSpace_att

theorem uniform_not_semiHausdorffSpace : ¬ SemiHausdorffSpace UniformFans :=
  not_semiHausdorffSpace_att

theorem uniform_not_locallyCountableSpace : ¬ LocallyCountableSpace UniformFans :=
  not_locallyCountableSpace_att

theorem uniform_not_locallyHausdorffSpace : ¬ LocallyHausdorffSpace UniformFans :=
  not_locallyHausdorffSpace_att

theorem uniform_punctiformSpace : PunctiformSpace UniformFans := punctiformSpace_att

theorem uniform_not_dimAtMostOneSpace : ¬ DimAtMostOneSpace UniformFans :=
  not_dimAtMostOneSpace_att

theorem uniform_not_finiteDimensionalSpace : ¬ FiniteDimensionalSpace UniformFans :=
  not_finiteDimensionalSpace_att

theorem uniform_not_sigmaConnected : ¬ RadialMore.SigmaConnected UniformFans :=
  not_sigmaConnected_att

theorem uniform_not_sigmaLocallyFiniteBase : ¬ SigmaLocallyFiniteBase UniformFans :=
  not_sigmaLocallyFiniteBase_att

end Statements

end TopologyByExample.UltrafilterAttachment
