/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.ExtensionTransfers
import Mathlib.Topology.Baire.Lemmas

/-!
# Recovering properties of factors

Use the constant sequences as a copy of a space in its countable power.
This copy need not be closed. Evaluation is a retraction, so it maps the
closure of the copy of each set onto that set's closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Factors

variable {X Y : Type*} [tX : TopologicalSpace X] [tY : TopologicalSpace Y]

theorem hereditarilySeparable {f : X → Y} (hf : IsEmbedding f)
    [h : HereditarilySeparableSpace Y] : HereditarilySeparableSpace X := by
  constructor
  intro S
  have he := hf.comp (IsEmbedding.subtypeVal (p := fun x ↦ x ∈ S))
  exact (Homeomorph.separableSpace_iff he.toHomeomorph).mpr (h.out _)

theorem hereditarilyLindelof {f : X → Y} (hf : IsEmbedding f)
    [HereditarilyLindelofSpace Y] : HereditarilyLindelofSpace X :=
  ⟨fun _ _ ↦ hf.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩

theorem dispersion {f : X → Y} (hf : IsEmbedding f)
    [h : HasCountableDispersionSet Y] : HasCountableDispersionSet X := by
  obtain ⟨D,hc,hd⟩ := h.exists_set
  refine ⟨f ⁻¹' D,hc.preimage hf.injective,hf.isTotallyDisconnected ?_⟩
  exact fun t ht ↦ hd t (ht.trans (image_subset_iff.mpr Subset.rfl))

theorem anticompact {f : X → Y} (hf : IsEmbedding f)
    [h : AnticompactSpace Y] : AnticompactSpace X :=
  ⟨fun _ hs ↦ (h.finite_of_isCompact _ (hs.image hf.continuous)).of_finite_image
    hf.injective.injOn⟩

theorem uniqueLimits {f : X → Y} (hf : IsEmbedding f)
    [h : UniqueSequentialLimitsSpace Y] : UniqueSequentialLimitsSpace X :=
  ⟨fun {_ _ _} ha hb ↦ hf.injective (h.eq_of_tendsto ((hf.continuous.tendsto _).comp ha)
    ((hf.continuous.tendsto _).comp hb))⟩

theorem submetrizable {f : X → Y} (hf : IsEmbedding f)
    [h : SubmetrizableSpace Y] : SubmetrizableSpace X := by
  have ht := h.exists_metrizable_le.choose_spec.1
  have hm := h.exists_metrizable_le.choose_spec.2
  refine ⟨h.exists_metrizable_le.choose.induced f,
    hf.isInducing.eq_induced.le.trans (induced_mono ht),?_⟩
  exact @IsEmbedding.metrizableSpace X Y (h.exists_metrizable_le.choose.induced f)
    h.exists_metrizable_le.choose hm f
    (@IsEmbedding.mk X Y (h.exists_metrizable_le.choose.induced f)
      h.exists_metrizable_le.choose f
      (@IsInducing.induced X Y h.exists_metrizable_le.choose f) hf.injective)

theorem omega {e : X → Y} {r : Y → X} (he : Continuous e) (hr : Continuous r)
    (h : LeftInverse r e) (hb : ∀ S : Set Y, S.Countable → IsCompact (closure S)) :
    ∀ S : Set X, S.Countable → IsCompact (closure S) := by
  intro S hS
  have heq : r '' closure (e '' S) = closure S := by
    apply Subset.antisymm
    · refine (image_closure_subset_closure_image hr).trans ?_
      rw [image_image,show (fun x ↦ r (e x)) = id from funext h,image_id]
    intro x hx
    exact ⟨e x,image_closure_subset_closure_image he ⟨x,hx,rfl⟩,h x⟩
  exact heq ▸ (hb _ (hS.image _)).image hr

theorem seqCompact {e : X → Y} {r : Y → X} (hr : Continuous r)
    (h : LeftInverse r e) [SeqCompactSpace Y] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨y,φ,hφ,ht⟩ := SeqCompactSpace.tendsto_subseq (e ∘ u)
  refine ⟨r y,trivial,φ,hφ,?_⟩
  exact ((hr.tendsto y).comp ht).congr fun n ↦ h _

namespace Power

theorem tightness [CountablyTightSpace (ℕ → X)] : CountablyTightSpace X :=
  PointExtension.tightness isEmbedding_const_pi_nat

theorem radial [RadialSpace (ℕ → X)] : RadialSpace X :=
  PointExtension.radial isEmbedding_const_pi_nat

theorem weight [WeightAtMostContinuum (ℕ → X)] : WeightAtMostContinuum X :=
  PointExtension.weight isEmbedding_const_pi_nat

theorem frechet [FrechetUrysohnSpace (ℕ → X)] : FrechetUrysohnSpace X :=
  isEmbedding_const_pi_nat.isInducing.frechetUrysohnSpace

theorem hereditarySeparable [HereditarilySeparableSpace (ℕ → X)] :
    HereditarilySeparableSpace X :=
  hereditarilySeparable isEmbedding_const_pi_nat

theorem hereditaryLindelof [HereditarilyLindelofSpace (ℕ → X)] :
    HereditarilyLindelofSpace X :=
  hereditarilyLindelof isEmbedding_const_pi_nat

theorem hereditaryParacompact [HereditarilyParacompactSpace (ℕ → X)] :
    HereditarilyParacompactSpace X :=
  PointExtension.paracompact isEmbedding_const_pi_nat

theorem sigmaBasis [SigmaLocallyFiniteBase (ℕ → X)] : SigmaLocallyFiniteBase X :=
  sigmaLocallyFiniteBase_of_isInducing isEmbedding_const_pi_nat.isInducing

theorem kc [h : KCSpace (ℕ → X)] : KCSpace X := by
  constructor
  intro S hs
  have e := isEmbedding_const_pi_nat (X := X)
  simpa only [e.injective.preimage_image] using
    (h.isClosed_of_isCompact _ (hs.image e.continuous)).preimage e.continuous

theorem punctiform [h : PunctiformSpace (ℕ → X)] : PunctiformSpace X := by
  constructor
  intro S hs hc x hx y hy
  have e := isEmbedding_const_pi_nat (X := X)
  exact e.injective (h.out _ (hs.image e.continuous) (hc.image _ e.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem omegaBounded (h : ∀ S : Set (ℕ → X), S.Countable → IsCompact (closure S)) :
    ∀ S : Set X, S.Countable → IsCompact (closure S) :=
  omega isEmbedding_const_pi_nat.continuous (continuous_apply 0) (fun _ ↦ rfl) h

theorem sequential [SequentialSpace (ℕ → X)] : SequentialSpace X := by
  constructor
  intro S hs
  have hc : IsClosed ((eval 0) ⁻¹' S : Set (ℕ → X)) :=
    (hs.preimage (continuous_apply 0).seqContinuous).isClosed
  exact hc.preimage (isEmbedding_const_pi_nat (X := X)).continuous

theorem baire [BaireSpace (ℕ → X)] : BaireSpace X :=
  IsOpenQuotientMap.baireSpace (f := fun u : ℕ → X ↦ u 0)
    ⟨fun x ↦ ⟨fun _ ↦ x,rfl⟩,continuous_apply 0,isOpenMap_eval 0⟩

theorem closedPoint [h : HasClosedPoint (ℕ → X)] : HasClosedPoint X := by
  obtain ⟨u,hu⟩ := h.exists_isClosed
  let f : X → ℕ → X := fun x ↦ Function.update u 0 x
  have hc : Continuous f := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i = 0
    · subst i
      simp only [f,Function.update_self]
      exact continuous_id
    simp only [f,Function.update_of_ne hi]
    exact continuous_const
  have he : f ⁻¹' {u} = {u 0} := by
    ext x
    change f x = u ↔ x = u 0
    exact ⟨fun h ↦ by simpa [f] using congrFun h 0,fun h ↦ by simp [f,h]⟩
  exact ⟨u 0,he ▸ hu.preimage hc⟩

theorem submetrizable_iff : SubmetrizableSpace (ℕ → X) ↔ SubmetrizableSpace X := by
  refine ⟨fun _ ↦ submetrizable isEmbedding_const_pi_nat,fun h ↦ ?_⟩
  have ht := h.exists_metrizable_le.choose_spec.1
  have hm := h.exists_metrizable_le.choose_spec.2
  refine ⟨@Pi.topologicalSpace ℕ (fun _ ↦ X) (fun _ ↦ h.exists_metrizable_le.choose),?_,?_⟩
  · exact iInf_mono fun _ ↦ induced_mono ht
  let := h.exists_metrizable_le.choose
  infer_instance

end Power


namespace Product

theorem unique [hx : UniqueSequentialLimitsSpace X] [hy : UniqueSequentialLimitsSpace Y] :
    UniqueSequentialLimitsSpace (X × Y) :=
  ⟨fun {_ _ _} ha hb ↦ Prod.ext (hx.eq_of_tendsto ha.fst_nhds hb.fst_nhds)
    (hy.eq_of_tendsto ha.snd_nhds hb.snd_nhds)⟩

theorem anti [hx : AnticompactSpace X] [hy : AnticompactSpace Y] :
    AnticompactSpace (X × Y) := by
  constructor
  intro K hk
  exact ((hx.finite_of_isCompact _ (hk.image continuous_fst)).prod
    (hy.finite_of_isCompact _ (hk.image continuous_snd))).subset
      fun p hp ↦ ⟨mem_image_of_mem _ hp,mem_image_of_mem _ hp⟩

theorem submetric [hx : SubmetrizableSpace X] [hy : SubmetrizableSpace Y] :
    SubmetrizableSpace (X × Y) := by
  have hs := hx.exists_metrizable_le.choose_spec.2
  have ht := hy.exists_metrizable_le.choose_spec.2
  refine ⟨@instTopologicalSpaceProd X Y
    hx.exists_metrizable_le.choose hy.exists_metrizable_le.choose,
    TopologicalSpace.prod_mono
    hx.exists_metrizable_le.choose_spec.1 hy.exists_metrizable_le.choose_spec.1,?_⟩
  let := hx.exists_metrizable_le.choose
  let := hy.exists_metrizable_le.choose
  infer_instance

theorem omegaBounded (hx : ∀ S : Set X, S.Countable → IsCompact (closure S))
    (hy : ∀ S : Set Y, S.Countable → IsCompact (closure S)) :
    ∀ S : Set (X × Y), S.Countable → IsCompact (closure S) := by
  intro S hs
  refine ((hx _ (hs.image Prod.fst)).prod (hy _ (hs.image Prod.snd))).of_isClosed_subset
    isClosed_closure ?_
  exact fun p hp ↦ ⟨image_closure_subset_closure_image continuous_fst ⟨p,hp,rfl⟩,
    image_closure_subset_closure_image continuous_snd ⟨p,hp,rfl⟩⟩

theorem closedPoint [h : HasClosedPoint (X × Y)] : HasClosedPoint X ∧ HasClosedPoint Y := by
  obtain ⟨⟨x,y⟩,hp⟩ := h.exists_isClosed
  refine ⟨⟨x,?_⟩,⟨y,?_⟩⟩
  · simpa [Set.preimage_singleton] using hp.preimage (continuous_id.prodMk
      (continuous_const (y := y)))
  simpa [Set.preimage_singleton] using hp.preimage
    ((continuous_const (y := x)).prodMk continuous_id)

variable [Nonempty X] [Nonempty Y]

theorem anti_iff : AnticompactSpace (X × Y) ↔ AnticompactSpace X ∧ AnticompactSpace Y :=
  ⟨fun _ ↦ ⟨anticompact (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    anticompact (isEmbedding_prodMkRight (Classical.arbitrary X))⟩,fun ⟨_,_⟩ ↦ anti⟩

theorem unique_iff :
    UniqueSequentialLimitsSpace (X × Y) ↔ UniqueSequentialLimitsSpace X ∧
      UniqueSequentialLimitsSpace Y :=
  ⟨fun _ ↦ ⟨uniqueLimits (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    uniqueLimits (isEmbedding_prodMkRight (Classical.arbitrary X))⟩,fun ⟨_,_⟩ ↦ unique⟩

theorem submetric_iff :
    SubmetrizableSpace (X × Y) ↔ SubmetrizableSpace X ∧ SubmetrizableSpace Y :=
  ⟨fun _ ↦ ⟨submetrizable (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    submetrizable (isEmbedding_prodMkRight (Classical.arbitrary X))⟩,fun ⟨_,_⟩ ↦ submetric⟩

theorem omega_iff :
    (∀ S : Set (X × Y), S.Countable → IsCompact (closure S)) ↔
    (∀ S : Set X, S.Countable → IsCompact (closure S)) ∧
    (∀ S : Set Y, S.Countable → IsCompact (closure S)) :=
  ⟨fun h ↦ ⟨omega (continuous_id.prodMk (continuous_const (y := Classical.arbitrary Y)))
    continuous_fst (fun _ ↦ rfl) h,
    omega ((continuous_const (y := Classical.arbitrary X)).prodMk continuous_id)
      continuous_snd (fun _ ↦ rfl) h⟩,fun ⟨hx,hy⟩ ↦ omegaBounded hx hy⟩

theorem seq [SeqCompactSpace (X × Y)] : SeqCompactSpace X ∧ SeqCompactSpace Y :=
  ⟨seqCompact (e := fun x ↦ (x,Classical.arbitrary Y)) continuous_fst (fun _ ↦ rfl),
    seqCompact (e := Prod.mk (Classical.arbitrary X)) continuous_snd (fun _ ↦ rfl)⟩

theorem pSpace [PSpace (X × Y)] : PSpace X ∧ PSpace Y :=
  ⟨PSpace.of_isInducing (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing,
    PSpace.of_isInducing (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing⟩

theorem lindelof [HereditarilyLindelofSpace (X × Y)] :
    HereditarilyLindelofSpace X ∧ HereditarilyLindelofSpace Y :=
  ⟨hereditarilyLindelof (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    hereditarilyLindelof (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

theorem dispersionSet [HasCountableDispersionSet (X × Y)] :
    HasCountableDispersionSet X ∧ HasCountableDispersionSet Y :=
  ⟨dispersion (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    dispersion (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

end Product


theorem Power.contractible [ContractibleSpace (ℕ → X)] : ContractibleSpace X := by
  rw [contractible_iff_id_nullhomotopic]
  let i : C(X, ℕ → X) := ⟨_,isEmbedding_const_pi_nat.continuous⟩
  let r : C(ℕ → X, X) := ⟨_,continuous_apply 0⟩
  exact ((id_nullhomotopic (ℕ → X)).comp_left i).comp_right r

theorem Product.semiregular_left [Nonempty Y] [h : SemiregularSpace (X × Y)] :
    SemiregularSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  intro x S hx hs
  let y := Classical.arbitrary Y
  obtain ⟨R,hR,hr,hsub⟩ := h.isTopologicalBasis.isOpen_iff.mp (hs.preimage continuous_fst)
    (x,y) hx
  obtain ⟨U,V,hu,hv,hxU,hyV,hUV⟩ := isOpen_prod_iff.mp (IsRegularOpen.isOpen hR) _ _ hr
  refine ⟨_,isRegularOpen_interior_closure U,interior_maximal subset_closure hu hxU,?_⟩
  have hinner := interior_mono (closure_mono hUV)
  rw [closure_prod_eq,interior_prod_eq,show interior (closure R) = R from hR] at hinner
  exact fun z hz ↦ hsub (hinner (show (z,y) ∈ interior (closure U) ×ˢ interior (closure V)
    from ⟨hz,interior_maximal subset_closure hv hyV⟩))

theorem Product.semiregular [Nonempty X] [Nonempty Y] [h : SemiregularSpace (X × Y)] :
    SemiregularSpace X ∧ SemiregularSpace Y := by
  have ht := (Homeomorph.semiregularSpace_iff (Homeomorph.prodComm X Y)).mp h
  exact ⟨semiregular_left (Y := Y),semiregular_left (Y := X)⟩

theorem Power.semiregular [h : SemiregularSpace (ℕ → X)] : SemiregularSpace X := by
  rcases isEmpty_or_nonempty X with hx|hx
  · exact ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h)
      fun x ↦ isEmptyElim x⟩
  have ht := (Homeomorph.semiregularSpace_iff (Homeomorph.funSplitAt X (0 : ℕ))).mp h
  exact Product.semiregular_left (Y := ({j : ℕ // j ≠ 0} → X))

omit [TopologicalSpace X] in
theorem Power.cardC (h : #(ℕ → X) ≤ 𝔠) : #X ≤ 𝔠 :=
  (mk_le_of_injective (f := fun x : X ↦ fun _ : ℕ ↦ x) (fun _ _ he ↦ congrFun he 0)).trans h

omit [TopologicalSpace X] in
theorem Power.cardTwoC (h : #(ℕ → X) ≤ 2 ^ 𝔠) : #X ≤ 2 ^ 𝔠 :=
  (mk_le_of_injective (f := fun x : X ↦ fun _ : ℕ ↦ x) (fun _ _ he ↦ congrFun he 0)).trans h

universe u

theorem Product.cardTwoC {A B : Type u} [Nonempty A] [Nonempty B]
    (h : #(A × B) ≤ 2 ^ 𝔠) : #A ≤ 2 ^ 𝔠 ∧ #B ≤ 2 ^ 𝔠 :=
  ⟨(mk_le_of_injective (f := fun x ↦ (x,Classical.arbitrary B))
      (fun _ _ he ↦ congrArg Prod.fst he)).trans h,
    (mk_le_of_injective (f := Prod.mk (Classical.arbitrary A))
      (fun _ _ he ↦ congrArg Prod.snd he)).trans h⟩

theorem sum_cardTwoC {A B : Type u} (h : #(A ⊕ B) ≤ 2 ^ 𝔠) :
    #A ≤ 2 ^ 𝔠 ∧ #B ≤ 2 ^ 𝔠 :=
  ⟨(mk_le_of_injective Sum.inl_injective).trans h,
    (mk_le_of_injective Sum.inr_injective).trans h⟩

end TopologyByExample.Factors
