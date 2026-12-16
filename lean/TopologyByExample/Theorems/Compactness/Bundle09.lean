/-
Copyright (c) 2026 The Formal Conjectures Authors et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Formal Conjectures Authors, David R. MacIver, Deklan Webster
-/
module

import Mathlib.Data.Set.FiniteExhaustion
public import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.Topology.Algebra.Module.Basic
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.Operators.ConsolidatedPart05
import all TopologyByExample.Operators.ConsolidatedPart05
import all TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorff.Bundle03
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle02
public import TopologyByExample.Theorems.CompactHausdorff.Bundle01
import all TopologyByExample.Theorems.CompactHausdorff.Bundle01
import all TopologyByExample.Theorems.CompactHausdorff.Bundle07
public import TopologyByExample.Theorems.CompactHausdorff.Bundle08
public import TopologyByExample.Theorems.CompactHausdorff.Bundle09
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
import all TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle22
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle05
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.Compactness.Bundle09`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ChartedParacompact
section _Consolidated_001

/-!
# Hereditary paracompactness of charted spaces

Adapted from OpenAI's OAI.Topology.Foundations.ChartedSpaceParacompact
(see LICENSING.md). We weaken compactness to σ-compactness and use the
open-subspace criterion to cover arbitrary subspaces.

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.CompactHausdorff

/-- A σ-compact Hausdorff space charted over a locally compact second-countable
model is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace_of_chartedSpace (H M : Type*)
    [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
    [SecondCountableTopology H] [LocallyCompactSpace H] [SigmaCompactSpace M] [T2Space M] :
    HereditarilyParacompactSpace M := by
  apply hereditarilyParacompactSpace_iff_open_paracompact.mpr
  intro U hU
  let : SecondCountableTopology M := ChartedSpace.secondCountable_of_sigmaCompact H M
  let : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace H M
  let : LocallyCompactSpace U := hU.locallyCompactSpace
  let : SigmaCompactSpace U := inferInstance
  infer_instance

end TopologyByExample.CompactHausdorff

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactSequenceClosure
section _Consolidated_002

/-!
# Sequential compactness by bounding the closure of a sequence

The Nyikos–Soukup–Veličković coloring only uses ℵ₁ codes. Thus the restricted
coloring axiom available in Model 12 suffices to give countable tightness on
each separable completely normal compactum. Apply Dow–Juhász on the closure
of a sequence, then the tower bound there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

open OrdinalCombinatorics GammaNSpace

private theorem restricted_coloring (h : SetTheory.OCAAleph1)
    (A : OmegaOne → Set ℕ) (hA : IsIncreasingOmega1Tower A)
    (hCN : CompletelyNormalSpace (GammaN A)) : False := by
  classical
  let S := range (tripleCode A)
  have hsize : #S ≤ ℵ₁ := by
    refine Cardinal.mk_range_le.trans ((Cardinal.mk_subtype_le _).trans ?_)
    have hω : #OmegaOne = ℵ₁ := TodorcevicStrongSSpace.cardinality
    simp only [Cardinal.mk_prod, lift_id, hω, mul_eq_self aleph0_lt_aleph_one.le, le_refl]
  obtain ⟨code, hinj⟩ := Countable.exists_injective_nat Bool3
  let b : Bool3 ↪ ℕ := ⟨code, hinj⟩
  let f : S → ℕ → ℕ := fun x n ↦ b (x.val n)
  have hf : Injective f := fun x y he ↦ Subtype.ext (funext fun n ↦ b.injective (congrFun he n))
  let g : (ℕ → ℕ) → CodeSpace := fun x n ↦ invFun b (x n)
  have hg : Continuous g := continuous_pi fun n ↦
    (continuous_of_discreteTopology (f := invFun b)).comp (continuous_apply n)
  have hgf (x : S) : g (f x) = x.val := funext fun _ ↦ leftInverse_invFun b.injective _
  let K : Set ((ℕ → ℕ) × (ℕ → ℕ)) :=
    {p | ocaEdge (g p.1) (g p.2) ∨ ocaEdge (g p.2) (g p.1)}
  have ho : IsOpen K := (isOpen_ocaEdge.preimage (hg.prodMap hg)).union
    (isOpen_ocaEdge.preimage ((hg.prodMap hg).comp continuous_swap))
  rcases h (range f) (mk_range_le.trans hsize) K ho (fun _ _ he ↦ he.symm) with
    ⟨H, hsub, hunc, hhom⟩ | ⟨C, hcov, hhom⟩
  · apply oca_half1_contradiction hA hCN (H := f ⁻¹' H)
    · intro hc
      exact hunc ((image_preimage_eq_of_subset hsub) ▸ hc.image f)
    · intro x hx y hy hn
      simpa only [K, mem_ofPred_eq, hgf] using hhom (f x) hx (f y) hy (hf.ne hn)
  · apply oca_half2_contradiction hA (fun n ↦ f ⁻¹' C n)
    · rw [← preimage_iUnion, preimage_eq_univ_iff]
      exact hcov
    · intro n x hx y hy hn
      simpa only [K, mem_ofPred_eq, hgf] using hhom n (f x) hx (f y) hy (hf.ne hn)

/-- Restricted open coloring suffices for the separable tightness bound. -/
theorem tight_of_restricted_coloring (h : SetTheory.OCAAleph1)
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeparableSpace X]
    [CompletelyNormalSpace X] : CountablyTightSpace X := by
  by_contra hn
  obtain ⟨Y, t, _, _, _, _, e, D, he, hc, hd, hj⟩ :=
    exists_compact_t2_separable_completelyNormal_with_onePointOmegaOne_of_not_countablyTight hn
  obtain ⟨A, hA, hCN⟩ :=
    exists_completelyNormal_gammaN_of_compact_t2_separable_with_onePointOmegaOne he hc hd hj
  exact restricted_coloring h A hA hCN

private theorem seqCompact_of_tight_closures (hp : SetTheory.PFA) (ht : towerNumber = 𝔠)
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : ∀ K : Set X, CompactSpace K → SeparableSpace K → CountablyTightSpace K) :
    SeqCompactSpace X := by
  rw [seqCompactSpace_iff]
  intro s _
  let K := closure (range s)
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let t : ℕ → K := fun n ↦ ⟨s n, subset_closure (mem_range_self n)⟩
  have : SeparableSpace K := by
    refine ⟨range t, countable_range t, fun y ↦ ?_⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
    exact y.property
  have := h K inferInstance inferInstance
  have : WeightAtMostContinuum K := separable_regular_weightAtMostContinuum
  have hcard : CardinalityAtMostContinuum K :=
    pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum hp
  have := towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact ht hcard
  obtain ⟨y, -, φ, hφ, hy⟩ := isSeqCompact_univ (x := t) (fun _ ↦ mem_univ _)
  exact ⟨y.val, mem_univ _, φ, hφ, continuous_subtypeVal.continuousAt.tendsto.comp hy⟩

/-- Model 12 excludes non-sequentially compact countably tight compacta at every weight. -/
theorem seqCompact_of_pfa_tower_tight (hp : SetTheory.PFA) (ht : towerNumber = 𝔠)
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CountablyTightSpace X] :
    SeqCompactSpace X :=
  seqCompact_of_tight_closures hp ht fun _ _ _ ↦ countablyTightSpace_of_embedding
    IsEmbedding.subtypeVal

/-- Model 12 excludes non-sequentially compact completely normal compacta at every weight. -/
theorem seqCompact_of_pfa_tower_coloring (hp : SetTheory.PFA) (ht : towerNumber = 𝔠)
    (ho : SetTheory.OCAAleph1) {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] : SeqCompactSpace X := by
  apply seqCompact_of_tight_closures hp ht
  intro K _ _
  have : CompletelyNormalSpace K := IsEmbedding.subtypeVal.isInducing.completelyNormalSpace
  exact tight_of_restricted_coloring ho

end TopologyByExample.CompactHausdorff

namespace TopologyByExample.Forcing

/-- The three hypotheses used in the sequence-closure argument hold together in Model 12. -/
def sequenceClosureModel : ConsistentRelativeToSupercompact
    (SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) where
  sentence := .and pfaSentence (.and towerNumberEqContinuumSentence ocaAleph1Sentence)
  isSentence := by
    change max _ (max _ _) = 0
    rw [isSentence_pfaSentence, isSentence_towerNumberEqContinuumSentence,
      isSentence_ocaAleph1Sentence]
    rfl
  faithful := and_congr satisfies_pfaSentence_univ_iff
    (and_congr satisfies_towerNumberEqContinuumSentence_univ_iff
      satisfies_ocaAleph1Sentence_univ_iff)
  model := by
    intro M κ hκ
    obtain ⟨N, _, hp, _, ho, _, _, _, _, _, _, _, _, ht, _⟩ :=
      exists_ctm_model12_pfa_of_supercompact M hκ
    have : TransitiveModel N.carrier := N.model
    exact ⟨N, hp, satisfies_towerNumberEqContinuumSentence_iff.mpr ht,
      satisfies_ocaAleph1Sentence.mpr ho⟩

end TopologyByExample.Forcing

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactSequentiality
section _Consolidated_003

/-!
# Sequentiality of countably tight compacta in Model 12

We use the side-condition argument of Dow and Juhász to obtain the sequentiality
conclusion of Balogh in the joint model of PFA and 𝔱 = 𝔠. Given a sequentially
closed nonclosed subset Y, take a maximal family of subsets of Y whose closures
have the finite intersection property in Y. Start with the traces of neighbourhoods
of a missing limit point. For each finite subfamily, choose a common adherent
point and countably many points of each member witnessing adherence. Sequential
compactness keeps the countable intersections of the sampled closures nonempty
inside Y. The forcing now yields an uncountable free sequence in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

universe u

variable {X : Type u} [TopologicalSpace X] {Y : Type} {e : Y → X}

private def CenteredOn (e : Y → X) (F : Set (Set Y)) : Prop :=
  ∀ C ⊆ F, C.Finite → ∃ y, ∀ A ∈ C, e y ∈ closure (e '' A)

private theorem maximal_centered {z : X} (hz : z ∈ closure (range e)) :
    ∃ F, Maximal (CenteredOn e) F ∧ ∀ V ∈ 𝓝 z, e ⁻¹' V ∈ F := by
  let S := {F | CenteredOn e F}
  let B := (fun V ↦ e ⁻¹' V) '' (𝓝 z).sets
  have hb : B ∈ S := by
    intro C hc hf
    have aux : ∃ V ∈ 𝓝 z, ∀ A ∈ C, e ⁻¹' V ⊆ A := by
      induction C, hf using Set.Finite.induction_on with
      | empty => exact ⟨univ, univ_mem, by simp⟩
      | @insert A C _ _ ih =>
        obtain ⟨U, hu, rfl⟩ := hc (mem_insert A C)
        obtain ⟨V, hv, hs⟩ := ih (insert_subset_iff.mp hc).2
        refine ⟨U ∩ V, inter_mem hu hv, ?_⟩
        rintro D (rfl | hd)
        · exact preimage_mono inter_subset_left
        · exact (preimage_mono inter_subset_right).trans (hs D hd)
    obtain ⟨V, hv, hs⟩ := aux
    obtain ⟨_, hx, y, rfl⟩ := mem_closure_iff_nhds.mp hz V hv
    exact ⟨y, fun A ha ↦ subset_closure (mem_image_of_mem e (hs A ha hx))⟩
  obtain ⟨F, hbf, hmax⟩ := zorn_subset_nonempty S (fun c hc hchain hn ↦ by
    refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    intro C hC hf
    obtain ⟨D, hd, hcd⟩ :=
      hchain.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn hf hC
    exact (show CenteredOn e D from hc hd) C hcd hf) B hb
  exact ⟨F, hmax, fun V hv ↦ hbf (mem_image_of_mem _ hv)⟩

private theorem positive_mem {F : Set (Set Y)} (hf : Maximal (CenteredOn e) F)
    (H : Set Y) (hh : ∀ C ⊆ F, C.Countable →
      (H ∩ ⋂ A ∈ C, e ⁻¹' closure (e '' A)).Nonempty) : H ∈ F := by
  suffices CenteredOn e (insert H F) from hf.2 this (subset_insert _ _) (mem_insert _ _)
  intro C hc hfin
  have hs : C \ {H} ⊆ F := fun a ha ↦ (mem_insert_iff.mp (hc ha.1)).resolve_left ha.2
  obtain ⟨y, hy, hcl⟩ := hh _ hs (hfin.sdiff.countable)
  refine ⟨y, fun A ha ↦ ?_⟩
  by_cases he : A = H
  · subst A
    exact subset_closure (mem_image_of_mem _ hy)
  exact mem_iInter₂.mp hcl A ⟨ha, he⟩

private theorem finite_samples [ht : CountablyTightSpace X] (he : Injective e)
    {F : Set (Set Y)} (hf : CenteredOn e F) (C : Set (Set Y)) :
    ∃ S : Set Y, S.Countable ∧ (C.Finite → C ⊆ F →
      ∃ y, ∀ A ∈ C, e y ∈ closure (e '' (A ∩ S))) := by
  classical
  by_cases h : C.Finite ∧ C ⊆ F
  · obtain ⟨y, hy⟩ := hf C h.2 h.1
    choose D hd hc hcl using fun a : C ↦ ht.out _ _ (hy a.val a.property)
    refine ⟨e ⁻¹' ⋃ a, D a, ?_, fun _ _ ↦ ⟨y, fun A ha ↦ ?_⟩⟩
    · have := h.1.to_subtype
      exact (countable_iUnion hc).preimage he
    refine closure_mono ?_ (hcl ⟨A, ha⟩)
    intro x hx
    obtain ⟨a, ha', rfl⟩ := hd ⟨A, ha⟩ hx
    exact ⟨a, ⟨ha', mem_iUnion.mpr ⟨⟨A, ha⟩, hx⟩⟩, rfl⟩
  exact ⟨∅, countable_empty, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩

private theorem common_sample {F : Set (Set Y)} (pick : Set (Set Y) → Set Y)
    (hp : ∀ C, C.Finite → C ⊆ F → ∃ y, ∀ A ∈ C, e y ∈ closure (e '' (A ∩ pick C)))
    (hs : IsSeqCompact (range e)) (B : Set (Set Y)) (hb : B ⊆ F) (hc : B.Countable) :
    (⋂ A ∈ B, e ⁻¹' closure (e '' (A ∩ samples pick B))).Nonempty := by
  let E := hc.finiteExhaustion
  have hE (n : ℕ) : E n ⊆ B := (subset_iUnion E n).trans E.iUnion_eq.subset
  choose x hx using fun n ↦ hp (E n) (E.finite n) ((hE n).trans hb)
  obtain ⟨_, ⟨y, rfl⟩, φ, hφ, hlim⟩ := hs (x := e ∘ x) (fun _ ↦ mem_range_self _)
  refine ⟨y, mem_iInter₂.mpr fun A ha ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (E.iUnion_eq.symm ▸ ha : A ∈ ⋃ n, E n)
  apply isClosed_closure.mem_of_tendsto hlim
  filter_upwards [eventually_ge_atTop n] with m hm
  have hsub : pick (E (φ m)) ⊆ samples pick B :=
    fun _ h ↦ mem_iUnion₂.mpr ⟨E (φ m), ⟨E.finite _, hE _⟩, h⟩
  exact closure_mono (image_mono (inter_subset_inter_right _ hsub))
    (hx (φ m) A (E.mono (hm.trans (hφ.id_le m)) hn))

private theorem range_closed [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (hp : SetTheory.PFA) (he : Injective e) (hs : IsSeqCompact (range e)) :
    IsClosed (range e) := by
  classical
  apply isClosed_of_closure_subset
  intro z hz
  by_contra hn
  obtain ⟨F, hf, htr⟩ := maximal_centered hz
  choose pick hcount hsample using finite_samples he hf.1
  have sep (y : Y) : ∃ U V : Set X, IsOpen U ∧ e y ∈ U ∧ V ∈ 𝓝 z ∧
      Disjoint (closure U) (closure V) := by
    have hne : e y ≠ z := fun h ↦ hn ⟨y, h⟩
    obtain ⟨P, Q, hP, hQ, hy, hz', hd⟩ := t2_separation hne
    obtain ⟨U, hu, h₁, h₂⟩ := exists_open_nhds_closure_subset (hP.mem_nhds hy)
    obtain ⟨V, hv, h₃, h₄⟩ := exists_open_nhds_closure_subset (hQ.mem_nhds hz')
    exact ⟨U, V, hu, h₁, hv.mem_nhds h₃, hd.mono h₂ h₄⟩
  choose U V hu hy hv hd using sep
  let D : DJData X Y :=
    { ι := e
      𝒜 := F
      pick := pick
      pick_countable := fun C _ _ ↦ hcount C
      Z_nonempty := common_sample pick hsample hs
      U := U
      A_of := fun y ↦ e ⁻¹' V y
      U_open := hu
      mem_U := hy
      A_of_mem := fun y ↦ htr _ (hv y)
      disj_U_A := fun y ↦ (hd y).mono_right (closure_mono (image_preimage_subset _ _))
      H_has_A := fun H hh ↦ ⟨H, positive_mem hf H hh, Subset.rfl⟩ }
  obtain ⟨x, _, hx⟩ := DJData.exists_freeSeq_of_pfa hp D
  exact not_countablyTightSpace_of_isFreeSeq hx inferInstance

/-- Under PFA a sequentially compact subspace of a countably tight compact Hausdorff
space is closed. A missing point can be witnessed on a separable closed subspace,
so only a small carrier is needed for the forcing. -/
theorem closed_of_pfa_seqCompact [CompactSpace X] [T2Space X] [ht : CountablyTightSpace X]
    (hp : SetTheory.PFA) {S : Set X} (hs : IsSeqCompact S) : IsClosed S := by
  apply isClosed_of_closure_subset
  intro z hz
  obtain ⟨A, ha, hc, hza⟩ := ht.out S z hz
  let K := closure A
  have : SeparableSpace K := by
    let D : Set K := Subtype.val ⁻¹' A
    refine ⟨D, hc.preimage Subtype.val_injective, fun y ↦ ?_⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    have heq : Subtype.val '' D = A := by
      ext x
      exact ⟨by rintro ⟨a, h, rfl⟩; exact h, fun h ↦ ⟨⟨x, subset_closure h⟩, h, rfl⟩⟩
    rw [heq]
    exact y.property
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : CountablyTightSpace K := countablyTightSpace_of_embedding IsEmbedding.subtypeVal
  have : WeightAtMostContinuum K := separable_regular_weightAtMostContinuum
  have hcard : #K ≤ 𝔠 :=
    pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum hp
  let T := S ∩ K
  have : Small.{0} T := by
    have hle : #T ≤ #(ULift.{u, 0} (ℕ → Bool)) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
      simpa [← Cardinal.two_power_aleph0] using
        (mk_le_mk_of_subset (show T ⊆ K from inter_subset_right)).trans hcard
    obtain ⟨f, hf⟩ := (Cardinal.le_def T (ULift.{u, 0} (ℕ → Bool))).mp hle
    exact small_of_injective hf
  let e : Shrink.{0} T → X := Subtype.val ∘ (equivShrink T).symm
  have hr : range e = T := by
    rw [show e = _ from rfl, range_comp, (equivShrink T).symm.surjective.range_eq,
      image_univ, Subtype.range_val]
  have hT : IsSeqCompact T := by
    intro s h
    obtain ⟨y, hy, φ, hφ, hl⟩ := hs (x := s) (fun n ↦ (h n).1)
    exact ⟨y, ⟨hy, isClosed_closure.mem_of_tendsto hl
      (Eventually.of_forall fun n ↦ (h (φ n)).2)⟩, φ, hφ, hl⟩
  have ht' : IsClosed T := hr ▸ range_closed hp
    (show Injective e from Subtype.val_injective.comp (equivShrink T).symm.injective)
    (hr.symm ▸ hT)
  exact (closure_minimal (subset_inter ha subset_closure) ht' hza).1

/-- Balogh's sequentiality conclusion under the joint hypotheses of Model 12. -/
theorem sequential_of_pfa_tower [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) : SequentialSpace X := by
  have := seqCompact_of_pfa_tower_tight (X := X) hp ht
  constructor
  intro S hs
  apply closed_of_pfa_seqCompact hp
  intro s h
  obtain ⟨y, _, φ, hφ, hl⟩ := isSeqCompact_univ (x := s) (fun _ ↦ mem_univ _)
  exact ⟨y, hs (fun n ↦ h (φ n)) hl, φ, hφ, hl⟩

end TopologyByExample.CompactHausdorff

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CountablyParacompactCwh
section _Consolidated_004

/-!
# Collectionwise Hausdorffness in first-countable countably paracompact spaces from `♢`

Watson's theorem that `V = L` makes first-countable countably paracompact spaces collectionwise
Hausdorff has one place where countable paracompactness enters, and it enters only through
countable discrete families of closed sets, each of which has a locally finite open expansion.
This file carries Fleissner's diamond argument for stationary systems through with that single
input, in place of normality.

* `exists_locallyFinite_open_of_discrete_countable`: in a countably paracompact space a countable
  discrete family of closed sets has a locally finite open expansion;
* `exists_neighbourhood_assignment`: Watson's Lemma 3. Given a colouring `m` of the indices by
  natural numbers, the neighbourhoods of the members of a discrete family of compact sets can be
  chosen so that the colours met by neighbourhoods meeting a given one are controlled by a finite
  set of finite sets;
* `stationary_system_contradiction`: at a regular uncountable `κ`, under `♢` for stationary
  systems, the obstruction systems cannot all be stationary (Watson's Lemma 2(a), stationary half);
* `isPointSeparated_of_regular_countablyParacompact`: the regular-cardinal step of the induction on
  the size of a closed discrete set;
* `diamondStat_aleph_one_countablyParacompact_firstCountable_separated`: under `♢` for stationary
  systems at `ℵ₁`, in a first-countable Hausdorff countably paracompact space, every closed discrete
  set of size at most `ℵ₁` is separated by pairwise disjoint open sets;
* `exists_disjoint_nonempty_open_family_of_closedDiscrete`: the same hypotheses give, for a closed
  discrete set of regular uncountable size `κ`, a family of `κ` pairwise disjoint nonempty open
  sets. Unlike the separation theorem this needs no induction on the cardinal.

## References

* W. S. Watson, *Separation in countably paracompact spaces*, Trans. Amer. Math. Soc. 290 (1985),
  831–842, Theorem 1 with Lemmas 2(a) and 3.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order
open scoped TopologyByExample

universe u

namespace TopologyByExample.CountablyParacompactCwh

open OrdinalCombinatorics CompactHausdorff FirstCountableCwh

variable {X : Type u} [TopologicalSpace X]

/-- In a countably paracompact space, a countable discrete family of closed sets has a locally
finite open expansion. The sets `Fₙ` (the union of the members with index at least `n`) decrease
to the empty set, so by Ishikawa's characterisation they are contained in decreasing open sets whose
closures have empty intersection; the open set attached to `A i` is the one of level `e i`. -/
theorem exists_locallyFinite_open_of_discrete_countable [CountablyParacompactSpace X]
    {ι : Type*} [Countable ι] {A : ι → Set X} (hAc : ∀ i, IsClosed (A i))
    (hAd : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i | (A i ∩ W).Nonempty}.Subsingleton) :
    ∃ U : ι → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, A i ⊆ U i) ∧ LocallyFinite U := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat ι
  let F : ℕ → Set X := fun n ↦ ⋃ i : {i : ι // n ≤ e i}, A i.val
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ by
    refine isClosed_iUnion_of_discrete (fun i ↦ hAc i.val) fun x ↦ ?_
    obtain ⟨W, hW, hxW, hsub⟩ := hAd x
    exact ⟨W, hW, hxW, fun a ha b hb ↦ Subtype.ext (hsub ha hb)⟩
  have hFa : Antitone F := fun a b hab ↦ iUnion_subset fun i ↦
    subset_iUnion (fun j : {j : ι // a ≤ e j} ↦ A j.val) ⟨i.val, hab.trans i.property⟩
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨W, hWo, hxW, hsub⟩ := hAd x
    obtain ⟨⟨i₀, hi₀⟩, hxi₀⟩ := mem_iUnion.1 (mem_iInter.1 hx 0)
    obtain ⟨⟨i₁, hi₁⟩, hxi₁⟩ := mem_iUnion.1 (mem_iInter.1 hx (e i₀ + 1))
    have hii : i₀ = i₁ := hsub ⟨x, hxi₀, hxW⟩ ⟨x, hxi₁, hxW⟩
    subst hii
    omega
  obtain ⟨G, hGo, hFG, hGa, hG⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc hFa hF
  refine ⟨fun i ↦ G (e i), fun i ↦ hGo _, fun i ↦ ?_, fun x ↦ ?_⟩
  · exact (subset_iUnion (fun j : {j : ι // e i ≤ e j} ↦ A j.val) ⟨i, le_rfl⟩).trans (hFG _)
  · have : ∃ k, x ∉ closure (G k) := by
      by_contra! h
      exact (eq_empty_iff_forall_notMem.1 hG) x (mem_iInter.2 h)
    obtain ⟨k, hk⟩ := this
    refine ⟨(closure (G k))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hk, ?_⟩
    refine ((Set.finite_lt_nat k).preimage he.injOn).subset fun i hi ↦ ?_
    by_contra hik
    obtain ⟨y, hy1, hy2⟩ := hi
    exact hy2 (subset_closure (hGa (not_lt.1 hik) hy1))

/-- A compact set has an open neighbourhood meeting only finitely many members of a locally finite
family. -/
theorem exists_open_finite_meet_of_isCompact {ι : Type*} {F : ι → Set X} (hF : LocallyFinite F)
    {K : Set X} (hK : IsCompact K) :
    ∃ W : Set X, IsOpen W ∧ K ⊆ W ∧ {i | (F i ∩ W).Nonempty}.Finite := by
  have hnb : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i | (F i ∩ W).Nonempty}.Finite :=
    fun x ↦ by
      obtain ⟨U, hU, hfin⟩ := hF x
      obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
      exact ⟨W, hWo, hxW, hfin.subset fun i ⟨y, hyF, hyW⟩ ↦ ⟨y, hyF, hWU hyW⟩⟩
  choose W hWo hxW hWfin using hnb
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo fun x _ ↦ mem_iUnion.2 ⟨x, hxW x⟩
  refine ⟨⋃ x ∈ t, W x, isOpen_biUnion fun x _ ↦ hWo x, ht, ?_⟩
  refine (t.finite_toSet.biUnion fun x _ ↦ hWfin x).subset ?_
  rintro i ⟨y, hyF, hyW⟩
  obtain ⟨x, hxt, hyWx⟩ := mem_iUnion₂.1 hyW
  exact mem_iUnion₂.2 ⟨x, hxt, y, hyF, hyWx⟩

/-- In a countably paracompact Hausdorff space, a discrete family `C` of compact sets, with the
indices cut into countably many fibres of `f`, has a locally finite family of open sets `U j`
containing the compact sets of the fibre `j`. -/
theorem exists_locallyFinite_open_cover_fibres [CountablyParacompactSpace X] [T2Space X]
    {I J : Type*} [Countable J] {C : I → Set X} (hCc : ∀ β, IsCompact (C β))
    (hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : I | (C β ∩ W).Nonempty}.Subsingleton)
    (f : I → J) :
    ∃ U : J → Set X, (∀ j, IsOpen (U j)) ∧ (∀ β, C β ⊆ U (f β)) ∧ LocallyFinite U := by
  let A : J → Set X := fun j ↦ ⋃ β : {β : I // f β = j}, C β.val
  have hAc : ∀ j, IsClosed (A j) := fun j ↦ by
    refine isClosed_iUnion_of_discrete (fun β ↦ (hCc β.val).isClosed) fun x ↦ ?_
    obtain ⟨W, hW, hxW, hsub⟩ := hCdisc x
    exact ⟨W, hW, hxW, fun a ha b hb ↦ Subtype.ext (hsub ha hb)⟩
  have hAd : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {j | (A j ∩ W).Nonempty}.Subsingleton := fun x ↦ by
    obtain ⟨W, hW, hxW, hsub⟩ := hCdisc x
    refine ⟨W, hW, hxW, fun j₁ ⟨y₁, hy₁A, hy₁W⟩ j₂ ⟨y₂, hy₂A, hy₂W⟩ ↦ ?_⟩
    obtain ⟨⟨β₁, rfl⟩, hy₁⟩ := mem_iUnion.1 hy₁A
    obtain ⟨⟨β₂, rfl⟩, hy₂⟩ := mem_iUnion.1 hy₂A
    exact congrArg f (hsub ⟨y₁, hy₁, hy₁W⟩ ⟨y₂, hy₂, hy₂W⟩)
  obtain ⟨U, hUo, hAU, hUlf⟩ := exists_locallyFinite_open_of_discrete_countable hAc hAd
  exact ⟨U, hUo, fun β ↦ (subset_iUnion (fun γ : {γ : I // f γ = f β} ↦ C γ.val)
    ⟨β, rfl⟩).trans (hAU _), hUlf⟩

/-- **Watson's Lemma 3.** In a countably paracompact Hausdorff space, let `C β` be a discrete
family of compact sets with neighbourhood bases `N β ξ`, and let `m` colour the indices by natural
numbers. Then there are a neighbourhood assignment `g` and finite sets `h β` of colours such that
whenever `N β (g β)` meets `N δ (g δ)`, the colour of `δ` lies in `h β`, and for every `β` only
finitely many different sets `h δ` occur among the `δ` with `N δ (g δ)` meeting `N β (g β)`. -/
theorem exists_neighbourhood_assignment [CountablyParacompactSpace X] [T2Space X]
    {I : Type*} {C : I → Set X} {N : I → I → Set X} (hCc : ∀ β, IsCompact (C β))
    (hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : I | (C β ∩ W).Nonempty}.Subsingleton)
    (hNbase : ∀ (β : I) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O) (m : I → ℕ) :
    ∃ (g : I → I) (h : I → Finset ℕ),
      (∀ β δ, (N β (g β) ∩ N δ (g δ)).Nonempty → m δ ∈ h β) ∧
      ∀ β, {s : Finset ℕ | ∃ δ, h δ = s ∧ (N β (g β) ∩ N δ (g δ)).Nonempty}.Finite := by
  classical
  obtain ⟨U, hUo, hCU, hUlf⟩ := exists_locallyFinite_open_cover_fibres hCc hCdisc m
  choose W₀ hW₀o hCW₀ hW₀fin using fun β ↦ exists_open_finite_meet_of_isCompact hUlf (hCc β)
  let h : I → Finset ℕ := fun β ↦ (hW₀fin β).toFinset
  obtain ⟨V, hVo, hCV, hVlf⟩ := exists_locallyFinite_open_cover_fibres hCc hCdisc h
  choose W₁ hW₁o hCW₁ hW₁fin using fun β ↦ exists_open_finite_meet_of_isCompact hVlf (hCc β)
  have hO : ∀ β, IsOpen (U (m β) ∩ W₀ β ∩ V (h β) ∩ W₁ β) := fun β ↦
    (((hUo _).inter (hW₀o β)).inter (hVo _)).inter (hW₁o β)
  have hCO : ∀ β, C β ⊆ U (m β) ∩ W₀ β ∩ V (h β) ∩ W₁ β := fun β x hx ↦
    ⟨⟨⟨hCU β hx, hCW₀ β hx⟩, hCV β hx⟩, hCW₁ β hx⟩
  choose g hg using fun β ↦ hNbase β _ (hO β) (hCO β)
  refine ⟨g, h, fun β δ ⟨y, hyβ, hyδ⟩ ↦ ?_, fun β ↦ ?_⟩
  · exact (hW₀fin β).mem_toFinset.2 ⟨y, (hg δ hyδ).1.1.1, (hg β hyβ).1.1.2⟩
  · refine (hW₁fin β).subset ?_
    rintro s ⟨δ, rfl, y, hyβ, hyδ⟩
    exact ⟨y, (hg δ hyδ).1.2, (hg β hyβ).2⟩

/-! ### The stationary case -/

private lemma isRegularCardinalOrder_ord_toType {κ : Cardinal.{u}} (hreg : κ.IsRegular) :
    IsRegularCardinalOrder κ.ord.ToType :=
  ⟨by rw [Ordinal.type_toType, Ordinal.cof_toType, hreg.cof_ord]⟩

private lemma cof_ord_toType_eq {κ : Cardinal.{u}} (hreg : κ.IsRegular) :
    Order.cof κ.ord.ToType = κ := by
  rw [Ordinal.cof_toType, hreg.cof_ord]

/-- **Watson's Lemma 2(a), stationary half.** Let `κ` be regular and uncountable and assume `♢` for
stationary systems at `κ`. In a countably paracompact Hausdorff space, let `C β` (`β < κ`) be a
discrete family of compact sets with neighbourhood bases `N β ξ`. Then the obstruction sets
`{α | closure (⋃ β < α, N β (p β)) meets ⋃ γ ≥ α, C γ}` cannot be stationary for every choice `p` of
neighbourhoods. -/
theorem stationary_system_contradiction
    {κ : Cardinal.{u}} (hκinf : (ℵ₀ : Cardinal.{u}) < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ)
    [T2Space X] [CountablyParacompactSpace X]
    {C : κ.ord.ToType → Set X} {N : κ.ord.ToType → κ.ord.ToType → Set X}
    (hCc : ∀ β, IsCompact (C β))
    (hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : κ.ord.ToType | (C β ∩ W).Nonempty}.Subsingleton)
    (hNo : ∀ β ξ, IsOpen (N β ξ)) (hCN : ∀ β ξ, C β ⊆ N β ξ)
    (hNbase : ∀ (β : κ.ord.ToType) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O)
    (hSstat : ∀ p : κ.ord.ToType → κ.ord.ToType, IsStationary
      {α : κ.ord.ToType | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩
        ⋃ γ : Ici α, C γ.val).Nonempty}) :
    False := by
  classical
  let I := κ.ord.ToType
  have : IsRegularCardinalOrder I := isRegularCardinalOrder_ord_toType hreg
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq hreg
  have : NoMaxOrder I := noMaxOrder_ord_toType_wf hκinf.le
  let := SuccOrder.ofLinearWellFoundedLT I
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have : Infinite I := Cardinal.infinite_iff.2 (hIcard ▸ hκinf.le)
  -- a code for pairs (point of `I`, finite set of colours) by points of `I`
  have hcode : #(I × Finset ℕ) ≤ #I := by
    have h1 : #(I × Finset ℕ) = #I * ℵ₀ := by
      rw [Cardinal.mk_prod, Cardinal.mk_finset_of_infinite, Cardinal.mk_nat]
      simp
    rw [h1, Cardinal.mul_eq_left (hIcard ▸ hκinf.le) (hIcard ▸ hκinf.le) aleph0_ne_zero]
  obtain ⟨enc⟩ := (Cardinal.le_def _ _).1 hcode
  have : Nonempty (I × Finset ℕ) := ⟨(Classical.arbitrary I, ∅)⟩
  let dec : I → I × Finset ℕ := Function.invFun enc
  have hdec : ∀ z, dec (enc z) = z := Function.leftInverse_invFun enc.injective
  let S (p : I → I) : Set I :=
    {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  let S' (c : I → I) : Set I := S fun β ↦ (dec (c β)).1
  have hS'coh : ∀ (c c' : I → I) (α : I), (∀ β < α, c β = c' β) → (α ∈ S' c ↔ α ∈ S' c') := by
    intro c c' α hEq
    have hUeq : (⋃ β : Iio α, N β.val (dec (c β.val)).1) =
        ⋃ β : Iio α, N β.val (dec (c' β.val)).1 := by
      congr 1; funext β; rw [hEq β.val β.property]
    simp only [S', S, mem_ofPred_eq, hUeq]
  have hS'stat : ∀ c : I → I, IsStationary (S' c) := fun c ↦
    hSstat (fun β ↦ (dec (c β)).1)
  obtain ⟨G, hG⟩ := hdiam S' ⟨hS'stat, hS'coh⟩
  let ga (α : I) (β : Iio α) : I := (dec (G α β)).1
  let ja (α : I) (β : Iio α) : Finset ℕ := (dec (G α β)).2
  let B (α : I) : Set X := closure (⋃ β : Iio α, N β.val (ga α β))
  have hγex : ∀ α : I, ∃ γ : I, α ≤ γ ∧
      ((B α ∩ ⋃ δ : Ici α, C δ.val).Nonempty → (B α ∩ C γ).Nonempty) := fun α ↦ by
    by_cases hne : (B α ∩ ⋃ δ : Ici α, C δ.val).Nonempty
    · obtain ⟨x, hxB, hxU⟩ := hne
      obtain ⟨⟨γ, hαγ⟩, hxC⟩ := mem_iUnion.1 hxU
      exact ⟨γ, hαγ, fun _ ↦ ⟨x, hxB, hxC⟩⟩
    · exact ⟨α, le_rfl, fun h ↦ (hne h).elim⟩
  choose γ hγ_ge hγ_hit using hγex
  let Dg : Set I := {α : I | ∀ α' < α, γ α' < α}
  have hDgClub : IsClub Dg := by
    refine ⟨?_, ?_⟩
    · intro t ht htne _ a ha α' hα'a
      obtain ⟨c, hct, hα'c, hca⟩ := ha.exists_between hα'a
      exact lt_of_lt_of_le (ht hct α' hα'c) hca
    · intro a
      have hstep_bdd : ∀ x : I, BddAbove (insert x (γ '' Iic x)) := fun x ↦ by
        by_contra hnb
        rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
        have hle : Order.cof I ≤ #(insert x (γ '' Iic x) : Set I) := Order.cof_le hnb
        rw [hI_cof] at hle
        have hlt : #(insert x (γ '' Iic x) : Set I) < κ :=
          (Cardinal.mk_insert_le).trans_lt
            (Cardinal.add_lt_of_lt hκinf.le
              (Cardinal.mk_image_le.trans_lt (mk_Iic_ord_lt_wf hκinf.le x))
              (one_lt_aleph0.trans hκinf))
        exact hlt.not_ge hle
      let step (x : I) : I :=
        Order.succ (wellFounded_lt.min (upperBounds (insert x (γ '' Iic x))) (hstep_bdd x))
      have hstep_γ (x α' : I) (h : α' ≤ x) : γ α' < step x :=
        lt_of_le_of_lt
          (wellFounded_lt.min_mem _ (hstep_bdd x) (mem_insert_of_mem x ⟨α', h, rfl⟩))
          (Order.lt_succ _)
      have hbdd : BddAbove (range fun n : ℕ ↦ step^[n] a) := by
        by_contra hnb
        rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
        have hle : Order.cof I ≤ #(range fun n : ℕ ↦ step^[n] a) := Order.cof_le hnb
        rw [hI_cof] at hle
        have hcnt : #(range fun n : ℕ ↦ step^[n] a) ≤ (ℵ₀ : Cardinal.{u}) :=
          Cardinal.le_aleph0_iff_set_countable.2 (countable_range _)
        exact hκinf.not_ge (hle.trans hcnt)
      let Ubs : Set I := upperBounds (range fun n : ℕ ↦ step^[n] a)
      let l : I := wellFounded_lt.min Ubs hbdd
      have hlub : IsLUB (range fun n : ℕ ↦ step^[n] a) l :=
        ⟨wellFounded_lt.min_mem Ubs hbdd,
         fun x hx ↦ le_of_not_gt (wellFounded_lt.not_lt_min Ubs hx)⟩
      refine ⟨l, fun α' hα'l ↦ ?_, hlub.1 ⟨0, rfl⟩⟩
      obtain ⟨_, ⟨n, rfl⟩, hα'n, _⟩ := hlub.exists_between hα'l
      exact lt_of_lt_of_le (hstep_γ (step^[n] a) α' hα'n.le)
        (by simpa only [Function.iterate_succ_apply'] using hlub.1 ⟨n + 1, rfl⟩)
  have hγ_inj : InjOn γ Dg := fun α₁ h₁ α₂ h₂ hEq ↦ by
    rcases lt_trichotomy α₁ α₂ with hlt | rfl | hgt
    · exact ((lt_of_lt_of_le (h₂ α₁ hlt) (hγ_ge α₂)).ne hEq).elim
    · rfl
    · exact ((lt_of_lt_of_le (h₁ α₂ hgt) (hγ_ge α₁)).ne hEq.symm).elim
  -- the colours met by the neighbourhoods near a point `V`, according to the guess at `α`
  let J (α : I) (V : Set X) : Set ℕ :=
    {n | ∃ β : Iio α, (N β.val (ga α β) ∩ V).Nonempty ∧ n ∈ ja α β}
  let goodN (α : I) : Set ℕ := {n | ∃ (x : X) (V : Set X), x ∈ B α ∩ C (γ α) ∧ IsOpen V ∧
    x ∈ V ∧ (J α V).Finite ∧ n ∉ J α V}
  let m : I → ℕ := fun δ ↦
    if h : ∃ n, ∃ α ∈ Dg, γ α = δ ∧ n ∈ goodN α then h.choose else 0
  obtain ⟨g, h, hgh1, hgh2⟩ := exists_neighbourhood_assignment hCc hCdisc hNbase m
  let p : I → I := fun β ↦ enc (g β, h β)
  obtain ⟨α, ⟨hαS, hαg⟩, hαD⟩ := hG p hDgClub
  have hαdec : ∀ β : Iio α, dec (G α β) = (g β.val, h β.val) := fun β ↦ by
    rw [← hαg β]; exact hdec _
  have hga : ∀ β : Iio α, ga α β = g β.val := fun β ↦ by simp only [ga, hαdec β]
  have hja : ∀ β : Iio α, ja α β = h β.val := fun β ↦ by simp only [ja, hαdec β]
  have hBne : (B α ∩ ⋃ δ : Ici α, C δ.val).Nonempty := by
    have hEq : (⋃ β : Iio α, N β.val (ga α β)) =
        ⋃ β : Iio α, N β.val (dec (p β.val)).1 := by
      congr 1; funext β; simp only [ga, p, hdec, ← hαg β]
    rw [show B α = closure (⋃ β : Iio α, N β.val (dec (p β.val)).1) from by simp only [B, hEq]]
    exact hαS
  obtain ⟨x, hxB, hxC⟩ := hγ_hit α hBne
  set δ := γ α with hδ
  -- `α` is good
  have hJfin : (J α (N δ (g δ))).Finite := by
    refine ((hgh2 δ).biUnion fun s _ ↦ s.finite_toSet).subset ?_
    rintro n ⟨β, ⟨y, hy1, hy2⟩, hn⟩
    rw [hga β] at hy1
    rw [hja β] at hn
    exact mem_iUnion₂.2 ⟨h β.val, ⟨β.val, rfl, y, hy2, hy1⟩, hn⟩
  obtain ⟨b, hb⟩ := hJfin.bddAbove
  have hgood : b + 1 ∈ goodN α :=
    ⟨x, N δ (g δ), ⟨hxB, hxC⟩, hNo _ _, hCN _ _ hxC, hJfin, fun hmem ↦ by
      have := hb hmem
      omega⟩
  have hex : ∃ n, ∃ α' ∈ Dg, γ α' = δ ∧ n ∈ goodN α' := ⟨b + 1, α, hαD, rfl, hgood⟩
  have hm : m δ = hex.choose := by simp only [m, hex, ↓reduceDIte]
  obtain ⟨α', hα'D, hα'δ, hmgood⟩ := hex.choose_spec
  have hα'α : α' = α := hγ_inj hα'D hαD hα'δ
  subst hα'α
  rw [← hm] at hmgood
  obtain ⟨x', V', ⟨hx'B, hx'C⟩, hV'o, hx'V', -, hnot⟩ := hmgood
  obtain ⟨y, ⟨hyV', hyN⟩, hyU⟩ := mem_closure_iff.1 hx'B (V' ∩ N δ (g δ))
    (hV'o.inter (hNo _ _)) ⟨hx'V', hCN _ _ hx'C⟩
  obtain ⟨β, hyβ⟩ := mem_iUnion.1 hyU
  have hmδ : m δ ∈ h β.val := hgh1 β.val δ ⟨y, (hga β) ▸ hyβ, hyN⟩
  exact hnot ⟨β, ⟨y, hyβ, hyV'⟩, (hja β).symm ▸ hmδ⟩

/-! ### Assembling the data from a closed discrete set -/

/-- A closed discrete set `D` in a first-countable space, numbered injectively by `κ.ord.ToType`,
gives a discrete family `C` of singletons (and empty sets) with countable neighbourhood bases
`N β ξ`, indexed along `κ.ord.ToType` by listing a countable base at each point against a
surjection onto `ℕ`. -/
theorem exists_family_of_closedDiscrete {κ : Cardinal.{u}} (hκinf : (ℵ₀ : Cardinal.{u}) < κ)
    [FirstCountableTopology X] {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D)
    (inj : D ↪ κ.ord.ToType) :
    ∃ (C : κ.ord.ToType → Set X) (N : κ.ord.ToType → κ.ord.ToType → Set X),
      (∀ d : D, C (inj d) = {(d : X)}) ∧ (∀ β, (¬ ∃ d : D, inj d = β) → C β = ∅) ∧
      (∀ β, IsCompact (C β)) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        {β : κ.ord.ToType | (C β ∩ W).Nonempty}.Subsingleton) ∧
      (∀ β ξ, IsOpen (N β ξ)) ∧ (∀ β ξ, C β ⊆ N β ξ) ∧
      (∀ (β : κ.ord.ToType) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O) := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have : Infinite I := Cardinal.infinite_iff.2 (hIcard ▸ hκinf.le)
  let eN : ℕ ↪ I := Infinite.natEmbedding I
  have : Nonempty I := ⟨eN 0⟩
  let g : I → ℕ := Function.invFun eN
  have hg : Function.Surjective g := Function.invFun_surjective eN.injective
  choose B hB using fun y : X ↦ (𝓝 y).exists_antitone_basis
  let pt (β : I) (h : ∃ d : D, inj d = β) : X := (h.choose : X)
  let C (β : I) : Set X := if h : ∃ d : D, inj d = β then {pt β h} else ∅
  let N (β : I) (ξ : I) : Set X :=
    if h : ∃ d : D, inj d = β then interior (B (pt β h) (g ξ)) else ∅
  have hC_inj (d : D) : C (inj d) = {(d : X)} := by
    have h : ∃ d' : D, inj d' = inj d := ⟨d, rfl⟩
    simp only [C, h, ↓reduceDIte, pt]
    rw [inj.injective h.choose_spec]
  have hC_empty (β : I) (h : ¬ ∃ d : D, inj d = β) : C β = ∅ := dite_eq_right h
  have hCc (β : I) : IsCompact (C β) := by
    dsimp only [C]; split_ifs
    · exact isCompact_singleton
    · exact isCompact_empty
  have hCdisj : Pairwise fun β₁ β₂ ↦ Disjoint (C β₁) (C β₂) := by
    intro β₁ β₂ hne
    dsimp only [C]
    split_ifs with h₁ h₂
    · refine disjoint_singleton.2 fun heq ↦ hne ?_
      rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
    all_goals simp
  have hCD (β : I) : C β ⊆ D := by
    dsimp only [C]; split_ifs with h
    · exact singleton_subset_iff.2 h.choose.property
    · exact empty_subset _
  have hCdisc := discrete_family_of_subset hDc hDd hCD hCdisj
  have hNo (β ξ : I) : IsOpen (N β ξ) := by
    dsimp only [N]; split_ifs
    · exact isOpen_interior
    · exact isOpen_empty
  have hCN (β ξ : I) : C β ⊆ N β ξ := by
    dsimp only [C, N]; split_ifs with h
    · exact singleton_subset_iff.2 (mem_interior_iff_mem_nhds.2 ((hB _).mem _))
    · exact empty_subset _
  have hNbase : ∀ (β : I) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O := by
    intro β O hO hCO
    by_cases h : ∃ d : D, inj d = β
    · have hCe : C β = {pt β h} := dite_eq_left h
      have hy : pt β h ∈ O := hCO (hCe ▸ mem_singleton _)
      obtain ⟨n, hn⟩ := (hB (pt β h)).mem_iff.1 (hO.mem_nhds hy)
      obtain ⟨ξ, rfl⟩ := hg n
      have hNe : N β ξ = interior (B (pt β h) (g ξ)) := dite_eq_left h
      exact ⟨ξ, hNe ▸ interior_subset.trans hn⟩
    · have hNe : N β (Classical.arbitrary I) = ∅ := dite_eq_right h
      exact ⟨Classical.arbitrary I, hNe ▸ empty_subset O⟩
  exact ⟨C, N, hC_inj, hC_empty, hCc, hCdisc, hNo, hCN, hNbase⟩

/-! ### The regular-cardinal step and the separation theorem at `ℵ₁` -/

/-- **Fleissner's step at a regular cardinal, for countably paracompact spaces** (Watson, Lemma
2(a)): under `♢` for stationary systems at a regular uncountable `κ`, if in a first-countable
Hausdorff countably paracompact space every closed discrete set of size `< κ` is point-separated,
then so is every closed discrete set of size `≤ κ`. -/
theorem isPointSeparated_of_regular_countablyParacompact {κ : Cardinal.{u}}
    (hκinf : (ℵ₀ : Cardinal.{u}) < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ) [T2Space X] [CountablyParacompactSpace X]
    [FirstCountableTopology X]
    (h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D')
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ κ) : IsPointSeparated D := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hD : #D ≤ #I)
  obtain ⟨C, N, hC_inj, hC_empty, hCc, hCdisc, hNo, hCN, hNbase⟩ :=
    exists_family_of_closedDiscrete hκinf hDc hDd inj
  have h_lt' : ∀ s : Set I, #s < κ →
      ∃ P : s → Set X, (∀ β, IsOpen (P β)) ∧ (∀ β, C β.val ⊆ P β) ∧
        Pairwise fun β₁ β₂ ↦ Disjoint (P β₁) (P β₂) := by
    intro s hs
    let D' : Set X := Subtype.val '' (inj ⁻¹' s)
    have hD'D : D' ⊆ D := by rintro _ ⟨d, -, rfl⟩; exact d.property
    have hD'card : #D' < κ :=
      (Cardinal.mk_image_le.trans (Cardinal.mk_preimage_of_injective _ _ inj.injective)).trans_lt hs
    obtain ⟨U, hU, hUdisj⟩ :=
      h_lt D' (isClosed_of_subset_of_isDiscrete hDc hDd hD'D) (hDd.mono hD'D) hD'card
    have hmem (β : s) (h : ∃ d : D, inj d = β.val) : (h.choose : X) ∈ D' :=
      ⟨h.choose, show inj h.choose ∈ s by rw [h.choose_spec]; exact β.property, rfl⟩
    refine ⟨fun β ↦ if h : ∃ d : D, inj d = β.val then U h.choose else ∅,
      fun β ↦ ?_, fun β ↦ ?_, fun β₁ β₂ hne ↦ ?_⟩
    · dsimp only; split_ifs with h
      · exact (hU _ (hmem β h)).1
      · exact isOpen_empty
    · dsimp only; split_ifs with h
      · have hCβ := hC_inj h.choose
        rw [h.choose_spec] at hCβ
        rw [hCβ]
        exact singleton_subset_iff.2 (hU _ (hmem β h)).2
      · exact (hC_empty _ h).subset
    · dsimp only; split_ifs with h₁ h₂
      · refine hUdisj (hmem β₁ h₁) (hmem β₂ h₂) fun heq ↦ hne (Subtype.ext ?_)
        rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
      all_goals simp
  by_cases hSstat : ∀ p : I → I, IsStationary
      {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (stationary_system_contradiction hκinf hreg hdiam hCc hCdisc hNo hCN hNbase
      hSstat).elim
  · push Not at hSstat
    obtain ⟨p, hpnot⟩ := hSstat
    obtain ⟨O, hOo, hCO, hOdisj⟩ :=
      cwnCompact_regular_nonstationary_sep hκinf h_lt' hNo hCN hpnot
    refine isPointSeparated_of_subtype (U := fun d ↦ O (inj d)) (fun d ↦ ⟨hOo _, ?_⟩)
      fun a b hab ↦ hOdisj (inj.injective.ne hab)
    exact hCO (inj d) (by rw [hC_inj]; rfl)

/-- **Watson's theorem at `ℵ₁`.** Under `♢` for stationary systems at `ℵ₁`, in a first-countable
Hausdorff countably paracompact space every closed discrete set of size at most `ℵ₁` is separated
by pairwise disjoint open sets. Countable closed discrete sets are separated in ZFC. -/
theorem diamondStat_aleph_one_countablyParacompact_firstCountable_separated
    (hdiam : DiamondForStationarySystemsAt (ℵ₁ : Cardinal.{u})) [T2Space X]
    [CountablyParacompactSpace X] [FirstCountableTopology X]
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ ℵ₁) :
    ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ (x : X) ∈ U x) ∧
      Pairwise fun x y ↦ Disjoint (U x) (U y) := by
  have hps : IsPointSeparated D :=
    isPointSeparated_of_regular_countablyParacompact Cardinal.aleph0_lt_aleph_one
      Cardinal.isRegular_aleph_one hdiam
      (fun D' hD'c hD'd hD'card ↦ by
        have : DiscreteTopology D' := isDiscrete_iff_discreteTopology.1 hD'd
        obtain ⟨U, hU, hUdisj⟩ :=
          CountablyParacompactSpace.exists_pairwise_disjoint_of_countable hD'c
            (Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 hD'card))
        exact isPointSeparated_of_subtype hU hUdisj) hDc hDd hD
  obtain ⟨U, hU, hdisj⟩ := hps
  exact ⟨fun x ↦ U x, fun x ↦ hU x x.property,
    fun x y hxy ↦ hdisj x.property y.property (Subtype.val_injective.ne hxy)⟩

/-! ### Large families of disjoint open sets -/

/-- **Watson's Lemma 2(a), extent form.** Let `κ` be regular and uncountable and assume `♢` for
stationary systems at `κ`. In a first-countable Hausdorff countably paracompact space, a closed
discrete set of size `κ` yields `κ` pairwise disjoint nonempty open sets. In contrast with the
separation theorem, no induction hypothesis is needed: at a club of stages not met by the
obstruction system, the open set cut out at stage `δ` is nonempty and misses all later ones. -/
theorem exists_disjoint_nonempty_open_family_of_closedDiscrete {κ : Cardinal.{u}}
    (hκinf : (ℵ₀ : Cardinal.{u}) < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ) [T2Space X] [CountablyParacompactSpace X]
    [FirstCountableTopology X] {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D)
    (hD : #D = κ) :
    ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨e⟩ : Nonempty (I ≃ D) := Cardinal.eq.1 (hIcard.trans hD.symm)
  let inj : D ↪ I := e.symm.toEmbedding
  obtain ⟨C, N, hC_inj, hC_empty, hCc, hCdisc, hNo, hCN, hNbase⟩ :=
    exists_family_of_closedDiscrete hκinf hDc hDd inj
  have hCne (β : I) : (C β).Nonempty := by
    have := hC_inj (e β)
    have h2 : inj (e β) = β := e.symm_apply_apply β
    rw [h2] at this
    rw [this]
    exact singleton_nonempty _
  have : NoMaxOrder I := noMaxOrder_ord_toType_wf hκinf.le
  let := SuccOrder.ofLinearWellFoundedLT I
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq hreg
  by_cases hSstat : ∀ p : I → I, IsStationary
      {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (stationary_system_contradiction hκinf hreg hdiam hCc hCdisc hNo hCN hNbase
      hSstat).elim
  · push Not at hSstat
    obtain ⟨p, hpnot⟩ := hSstat
    obtain ⟨E, hEclub, hEdisj⟩ := not_isStationary_iff.1 hpnot
    let O (δ : I) : Set X := N δ (p δ) \ closure (⋃ β : Iio δ, N β.val (p β.val))
    have hOo (δ : I) : IsOpen (O δ) := (hNo _ _).sdiff isClosed_closure
    have hOne (δ : I) (hδ : δ ∈ E) : (O δ).Nonempty := by
      obtain ⟨x, hx⟩ := hCne δ
      refine ⟨x, hCN _ _ hx, fun hxcl ↦ ?_⟩
      exact disjoint_left.1 hEdisj ⟨x, hxcl, mem_iUnion.2 ⟨⟨δ, Set.mem_Ici.2 le_rfl⟩, hx⟩⟩ hδ
    have hOdisj : ∀ δ ∈ E, ∀ δ' ∈ E, δ < δ' → Disjoint (O δ) (O δ') := by
      intro δ _ δ' _ hlt
      refine disjoint_left.2 fun x hx hx' ↦ hx'.2 (subset_closure ?_)
      exact mem_iUnion.2 ⟨⟨δ, hlt⟩, hx.1⟩
    have hOinj : InjOn O E := by
      intro δ hδ δ' hδ' heq
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · obtain ⟨x, hx⟩ := hOne δ hδ
        exact disjoint_left.1 (hOdisj δ hδ δ' hδ' hlt) hx (heq ▸ hx)
      · obtain ⟨x, hx⟩ := hOne δ' hδ'
        exact disjoint_left.1 (hOdisj δ' hδ' δ hδ hgt) hx (heq ▸ hx)
    have hEcard : #E = κ := by
      refine le_antisymm (hIcard ▸ Cardinal.mk_set_le E) ?_
      have := Order.cof_le hEclub.isCofinal
      rwa [hI_cof] at this
    refine ⟨O '' E, ?_, ?_, ?_⟩
    · rintro _ ⟨δ, hδ, rfl⟩
      exact ⟨hOo δ, hOne δ hδ⟩
    · rintro _ ⟨δ, hδ, rfl⟩ _ ⟨δ', hδ', rfl⟩ hne
      have hne' : δ ≠ δ' := fun h ↦ hne (h ▸ rfl)
      rcases lt_or_gt_of_ne hne' with hlt | hgt
      · exact hOdisj δ hδ δ' hδ' hlt
      · exact (hOdisj δ' hδ' δ hδ hgt).symm
    · rw [Cardinal.mk_image_eq_of_injOn _ _ hOinj, hEcard]

end TopologyByExample.CountablyParacompactCwh

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.DuplicateCovering
section _Consolidated_005

/-!
# Covering properties of the Alexandroff duplicate

A sequence in the base without a cluster point gives an infinite closed set of isolated
points in the duplicate. Conversely, sequence cluster points lift unless an isolated
outer point occurs infinitely often, in which case it is itself a cluster point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem eventual_avoid {u : ℕ → AlexandroffDuplicate X}
    (h : ¬∃ y, ∃ᶠ n in atTop, u n = outer y) {F : Set X} (hf : F.Finite) :
    ∀ᶠ n in atTop, u n ∉ outer '' F := by
  have hs : ∀ᶠ n in atTop, ∀ y ∈ F, ¬ u n = outer y :=
    hf.eventually_all.mpr fun y _ ↦ not_frequently.mp fun hy ↦ h ⟨y, hy⟩
  exact hs.mono fun _ hn ⟨y, hy, he⟩ ↦ hn y hy he.symm

private theorem converges_inner {u : ℕ → AlexandroffDuplicate X} {x : X}
    (ht : Tendsto (fst ∘ u) atTop (𝓝 x))
    (h : ¬∃ y, ∃ᶠ n in atTop, u n = outer y) : Tendsto u atTop (𝓝 (inner x)) := by
  refine tendsto_nhds.mpr fun W ho hw ↦ ?_
  obtain ⟨U, F, hu, hx, hf, hb⟩ := exists_block ho hw
  have hm : ∀ᶠ n in atTop, fst (u n) ∈ U := ht (hu.mem_nhds hx)
  exact (hm.and (eventual_avoid h hf)).mono fun _ hn ↦ hb hn

theorem countablyCompactSpace_iff :
    CountablyCompactSpace (AlexandroffDuplicate X) ↔ CountablyCompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.countablyCompactSpace, fun h ↦ ?_⟩
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
  by_cases hr : ∃ y, ∃ᶠ n in atTop, u n = outer y
  · obtain ⟨y, hy⟩ := hr
    exact ⟨outer y, trivial, mapClusterPt_iff_frequently.mpr fun _ hw ↦
      hy.mono fun _ he ↦ he.symm ▸ mem_of_mem_nhds hw⟩
  obtain ⟨x, _, hx⟩ := (isCountablyCompact_univ_iff.mpr h).seq_clusterPt
    (fst ∘ u) (Eventually.of_forall fun _ ↦ trivial)
  refine ⟨inner x, trivial, mapClusterPt_iff_frequently.mpr fun W hW ↦ ?_⟩
  obtain ⟨V, hVW, hv, hvx⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, F, ho, hu, hf, hb⟩ := exists_block hv hvx
  exact ((mapClusterPt_iff_frequently.mp hx U (ho.mem_nhds hu)).and_eventually
    (eventual_avoid hr hf)).mono fun _ hn ↦ hVW (hb hn)

theorem seqCompactSpace_iff :
    SeqCompactSpace (AlexandroffDuplicate X) ↔ SeqCompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.seqCompactSpace, fun h ↦ ⟨fun u _ ↦ ?_⟩⟩
  by_cases hr : ∃ y, ∃ᶠ n in atTop, u n = outer y
  · obtain ⟨y, hy⟩ := hr
    obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hy
    exact ⟨outer y, trivial, φ, hφ, tendsto_const_nhds.congr
      (fun i ↦ (he i).symm)⟩
  obtain ⟨x, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq (fst ∘ u)
  refine ⟨inner x, trivial, φ, hφ, converges_inner ht ?_⟩
  rintro ⟨y, hy⟩
  exact hy (hφ.tendsto_atTop.eventually (not_frequently.mp (fun hh ↦ hr ⟨y, hh⟩)))

private theorem closed_isolated_of_not_countablyCompact (h : ¬ CountablyCompactSpace X) :
    ∃ S : Set (AlexandroffDuplicate X), S.Infinite ∧ IsClosed S ∧ ∀ x ∈ S, IsOpen {x} := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_seq_clusterPt] at h
  push Not at h
  obtain ⟨u, _, hu⟩ := h
  have he (x : X) : ∃ U ∈ 𝓝 x, ∀ᶠ n in atTop, u n ∉ U := by
    have hx := hu x trivial
    rw [mapClusterPt_iff_frequently] at hx
    push Not at hx
    exact hx
  have hi : (range u).Infinite := by
    intro hf
    have hev : ∀ᶠ n in atTop, ∀ x ∈ range u, u n ≠ x := by
      refine hf.eventually_all.mpr fun x _ ↦ ?_
      obtain ⟨U, hm, he'⟩ := he x
      exact he'.mono fun n hn hne ↦ hn (hne.symm ▸ mem_of_mem_nhds hm)
    obtain ⟨n, hn⟩ := hev.exists
    exact hn _ (mem_range_self _) rfl
  refine ⟨outer '' range u, hi.image (fun _ _ _ _ hx ↦ outer_inj.mp hx), ?_, ?_⟩
  · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_)
    induction z using induction with
    | outer y =>
      exact mem_of_superset ((isOpen_singleton_outer y).mem_nhds rfl)
        (singleton_subset_iff.mpr hz)
    | inner x =>
      obtain ⟨U, hm, he'⟩ := he x
      obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hm
      obtain ⟨N, hN⟩ := eventually_atTop.mp he'
      refine mem_of_superset ((isOpen_block hv ((finite_Iio N).image u)).mem_nhds
        (show inner x ∈ block V _ from ⟨hx, by simp⟩)) ?_
      rintro _ hp ⟨_, ⟨n, rfl⟩, rfl⟩
      exact hp.2 ⟨u n, ⟨n, lt_of_not_ge fun hge ↦ hN n hge (hs hp.1), rfl⟩, rfl⟩
  · rintro _ ⟨x, _, rfl⟩
    exact isOpen_singleton_outer x

theorem pseudocompactSpace_iff :
    PseudocompactSpace (AlexandroffDuplicate X) ↔ CountablyCompactSpace X := by
  constructor
  · intro hp
    by_contra hn
    obtain ⟨_, hi, hc, ho⟩ := closed_isolated_of_not_countablyCompact hn
    exact not_pseudocompactSpace_of_isClosed_of_isOpen_singleton hi hc ho hp
  · intro h
    have := countablyCompactSpace_iff.mpr h
    infer_instance

theorem limitPointCompact_iff :
    (∀ s : Set (AlexandroffDuplicate X), s.Infinite → ∃ x, AccPt x (𝓟 s)) ↔
      CountablyCompactSpace X := by
  constructor
  · intro hp
    by_contra hn
    obtain ⟨S, hi, hc, ho⟩ := closed_isolated_of_not_countablyCompact hn
    obtain ⟨x, hx⟩ := hp S hi
    by_cases hs : x ∈ S
    · obtain ⟨y, ⟨he, _⟩, hy⟩ := accPt_iff_nhds.mp hx _ ((ho x hs).mem_nhds rfl)
      exact hy he
    · obtain ⟨y, ⟨he, hy⟩, _⟩ := accPt_iff_nhds.mp hx _ (hc.isOpen_compl.mem_nhds hs)
      exact he hy
  · intro h
    have := countablyCompactSpace_iff.mpr h
    exact limitPointCompact_of_countablyCompactSpace

theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (AlexandroffDuplicate X) ↔ SigmaCompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.sigmaCompactSpace, fun h ↦ ?_⟩
  obtain ⟨K, hk, he⟩ := h.isSigmaCompact_univ
  exact ⟨⟨fun n ↦ fst ⁻¹' K n, fun n ↦ compact_preimage (hk n), by
    rw [← preimage_iUnion, he, preimage_univ]⟩⟩

theorem locallyRelativelyCompactSpace_iff :
    LocallyRelativelyCompactSpace (AlexandroffDuplicate X) ↔ LocallyRelativelyCompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.locallyRelativelyCompactSpace,
    fun h ↦ locallyRelativelyCompactSpace_iff_closed.mpr fun p ↦ ?_⟩
  induction p using induction with
  | outer x => exact ⟨_, (isOpen_singleton_outer x).mem_nhds rfl,
      (isClopen_singleton_outer x).1, isCompact_singleton⟩
  | inner x =>
    obtain ⟨K, hm, hc, hk⟩ := locallyRelativelyCompactSpace_iff_closed.mp h x
    exact ⟨fst ⁻¹' K, continuous_fst.continuousAt.preimage_mem_nhds hm,
      hc.preimage continuous_fst, compact_preimage hk⟩

theorem omegaBounded_iff :
    (∀ S : Set (AlexandroffDuplicate X), S.Countable → IsCompact (closure S)) ↔
      ∀ S : Set X, S.Countable → IsCompact (closure S) := by
  constructor
  · intro h S hs
    have he : closure S = inner ⁻¹' closure (inner '' S) :=
      innerEmbedding.isInducing.closure_eq_preimage_closure_image _
    rw [he]
    exact closedInnerEmbedding.isCompact_preimage (h _ (hs.image inner))
  · intro h S hs
    exact (compact_preimage (h _ (hs.image fst))).of_isClosed_subset isClosed_closure
      (closure_minimal (subset_preimage_image _ _ |>.trans (preimage_mono subset_closure))
        (isClosed_closure.preimage continuous_fst))

theorem lindelofSpace_iff :
    LindelofSpace (AlexandroffDuplicate X) ↔ LindelofSpace X := by
  classical
  refine ⟨fun _ ↦ closedInnerEmbedding.LindelofSpace, fun h ↦ ?_⟩
  refine isLindelof_univ_iff.mp (isLindelof_iff_countable_subcover.mpr fun U hu hc ↦ ?_)
  choose g hg using fun p ↦ mem_iUnion.mp (hc (mem_univ p))
  choose V F hv hx hf hb using fun x ↦ exists_block (hu _) (hg (inner x))
  obtain ⟨I, hi, hI⟩ := (isLindelof_univ (X := X)).elim_countable_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let A := ⋃ x ∈ I, F x
  have ha : A.Countable := hi.biUnion fun x _ ↦ (hf x).countable
  refine ⟨(g ∘ inner) '' I ∪ (g ∘ outer) '' A, (hi.image _).union (ha.image _), fun p _ ↦ ?_⟩
  obtain ⟨x, hxi, hxv⟩ := mem_iUnion₂.mp (hI (mem_univ (fst p)))
  by_cases he : p ∈ outer '' F x
  · obtain ⟨y, hy, rfl⟩ := he
    exact mem_iUnion₂.mpr ⟨_, Or.inr ⟨y, mem_iUnion₂.mpr ⟨x, hxi, hy⟩, rfl⟩, hg _⟩
  · exact mem_iUnion₂.mpr ⟨_, Or.inl ⟨x, hxi, rfl⟩, hb x ⟨hxv, he⟩⟩

omit [TopologicalSpace X] in
private theorem inner_cover {U : Set (Set (AlexandroffDuplicate X))} (hc : ⋃₀ U = univ) :
    ⋃₀ ((inner ⁻¹' ·) '' U) = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨W, hw, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (inner x))
  exact mem_sUnion.mpr ⟨_, ⟨W, hw, rfl⟩, hx⟩

private theorem inner_open {U : Set (Set (AlexandroffDuplicate X))}
    (ho : ∀ W ∈ U, IsOpen W) : ∀ V ∈ ((inner ⁻¹' ·) '' U), IsOpen V := by
  rintro _ ⟨W, hw, rfl⟩
  exact (ho W hw).preimage continuous_inner

private def pointFinite {Y : Type*} (V : Set (Set Y)) :=
  ∀ x, {v : V | x ∈ (v : Set Y)}.Finite

private theorem lift_refinement {U : Set (Set (AlexandroffDuplicate X))}
    (ho : ∀ W ∈ U, IsOpen W) (hc : ⋃₀ U = univ)
    {V : Set (Set X)} (hv : ∀ v ∈ V, IsOpen v) (hV : ⋃₀ V = univ)
    (hr : ∀ v ∈ V, ∃ W ∈ ((inner ⁻¹' ·) '' U), v ⊆ W) :
    ∃ T : Set (Set (AlexandroffDuplicate X)), (∀ t ∈ T, IsOpen t) ∧ ⋃₀ T = univ ∧
      (LocallyFinite (fun v : V ↦ (v : Set X)) →
        LocallyFinite (fun t : T ↦ (t : Set (AlexandroffDuplicate X)))) ∧
      (pointFinite V → pointFinite T) ∧ ∀ t ∈ T, ∃ W ∈ U, t ⊆ W := by
  classical
  have he (v : V) : ∃ W ∈ U, (v : Set X) ⊆ inner ⁻¹' W := by
    obtain ⟨_, ⟨W, hw, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨W, hw, hs⟩
  choose W hw hs using he
  let L (v : V) := (fst ⁻¹' (v : Set X)) ∩ W v
  have hl (v : V) : IsOpen (L v) :=
    (isOpen_fst_preimage (hv _ v.property)).inter (ho _ (hw v))
  have hi (x : X) : inner x ∈ ⋃ v, L v := by
    obtain ⟨v, h, hx⟩ := mem_sUnion.mp (hV.symm ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨⟨v, h⟩, hx, hs ⟨v, h⟩ hx⟩
  let A := (⋃ v, L v)ᶜ
  let D (a : A) := ({a.val} : Set (AlexandroffDuplicate X))
  have hd (a : A) : IsOpen (D a) := by
    rcases a with ⟨p, hp⟩
    induction p using induction with
    | inner x => exact (hp (hi x)).elim
    | outer x => exact isOpen_singleton_outer x
  have hdf : LocallyFinite D := by
    intro p
    by_cases hp : p ∈ A
    · let a : A := ⟨p, hp⟩
      refine ⟨D a, (hd a).mem_nhds rfl, (finite_singleton a).subset ?_⟩
      rintro b ⟨q, hq, hq'⟩
      exact Subtype.ext ((show q = b.val from hq).symm.trans hq')
    · exact ⟨_, (isOpen_iUnion hl).mem_nhds (not_not.mp hp), finite_empty.subset
        (fun a ⟨q, (heq : q = a.val), hq⟩ ↦ (a.property (heq ▸ hq)).elim)⟩
  let G := Sum.elim L D
  refine ⟨range G, forall_mem_range.mpr ?_, ?_, ?_, ?_, forall_mem_range.mpr ?_⟩
  · exact fun i ↦ Sum.rec (motive := fun i ↦ IsOpen (G i)) hl hd i
  · rw [sUnion_range]
    apply eq_univ_of_forall
    intro p
    by_cases hp : p ∈ A
    · exact mem_iUnion.mpr ⟨Sum.inr ⟨p, hp⟩, rfl⟩
    obtain ⟨v, hv'⟩ := mem_iUnion.mp (not_not.mp hp)
    exact mem_iUnion.mpr ⟨Sum.inl v, hv'⟩
  · intro lf
    have hl' : LocallyFinite L :=
      (lf.preimage_continuous continuous_fst).subset fun _ ↦ inter_subset_left
    exact (hl'.sumElim hdf).on_range
  · intro pf p
    have hf : {i | p ∈ G i}.Finite := finite_preimage_inl_and_inr.mp
      ⟨(pf (fst p)).subset (fun _ h ↦ h.1), hdf.point_finite p⟩
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (hf.image G).subset
    rintro _ ⟨⟨_, ⟨i, rfl⟩⟩, h, rfl⟩
    exact ⟨i, h, rfl⟩
  · rintro (v | a)
    · exact ⟨W v, hw v, inter_subset_right⟩
    · obtain ⟨u, hu, ha⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ a.val)
      exact ⟨u, hu, singleton_subset_iff.mpr ha⟩

theorem paracompactSpace_iff :
    ParacompactSpace (AlexandroffDuplicate X) ↔ ParacompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.paracompactSpace, fun h ↦
    paracompactSpace_iff_sets.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨_, hv, hV, hl, hr⟩ :=
    paracompactSpace_iff_sets.mp h _ (inner_open ho) (inner_cover hc)
  obtain ⟨T, ht, hT, lf, _, hs⟩ := lift_refinement ho hc hv hV hr
  exact ⟨T, ht, hT, lf hl, hs⟩

theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (AlexandroffDuplicate X) ↔ CountablyParacompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.countablyParacompactSpace, fun h ↦ ⟨fun U hu ho hc ↦ ?_⟩⟩
  obtain ⟨_, hv, hV, hl, hr⟩ :=
    h.locallyFinite_refinement _ (hu.image _) (inner_open ho) (inner_cover hc)
  obtain ⟨T, ht, hT, lf, _, hs⟩ := lift_refinement ho hc hv hV hr
  exact ⟨T, ht, hT, lf hl, hs⟩

theorem metacompactSpace_iff :
    MetacompactSpace (AlexandroffDuplicate X) ↔ MetacompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.metacompactSpace, fun h ↦ ⟨fun U ho hc ↦ ?_⟩⟩
  obtain ⟨_, hv, hV, hl, hr⟩ := h.pointFinite_refinement _ (inner_open ho) (inner_cover hc)
  obtain ⟨T, ht, hT, _, pf, hs⟩ := lift_refinement ho hc hv hV hr
  exact ⟨T, ht, hT, pf hl, hs⟩

theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (AlexandroffDuplicate X) ↔ CountablyMetacompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.countablyMetacompactSpace, fun h ↦ ⟨fun U hu ho hc ↦ ?_⟩⟩
  obtain ⟨_, hv, hV, hl, hr⟩ :=
    h.pointFinite_refinement _ (hu.image _) (inner_open ho) (inner_cover hc)
  obtain ⟨T, ht, hT, _, pf, hs⟩ := lift_refinement ho hc hv hV hr
  exact ⟨T, ht, hT, pf hl, hs⟩

omit [TopologicalSpace X] in
private theorem cover_by_layers (S : Set (AlexandroffDuplicate X)) :
    S ⊆ inner '' (fst '' S) ∪ outer '' (fst '' S) := by
  intro p hp
  induction p using induction with
  | inner x => exact Or.inl ⟨x, ⟨_, hp, rfl⟩, rfl⟩
  | outer x => exact Or.inr ⟨x, ⟨_, hp, rfl⟩, rfl⟩

theorem anticompactSpace_iff :
    AnticompactSpace (AlexandroffDuplicate X) ↔ AnticompactSpace X := by
  constructor
  · intro h
    exact ⟨fun K hk ↦ (finite_image_iff innerEmbedding.injective.injOn).mp
      (h.finite_of_isCompact _ (hk.image continuous_inner))⟩
  · intro h
    refine ⟨fun S hs ↦ ?_⟩
    have hf := h.finite_of_isCompact _ (hs.image continuous_fst)
    exact ((hf.image inner).union (hf.image outer)).subset (cover_by_layers S)

omit [TopologicalSpace X] in
theorem finite_iff : Finite (AlexandroffDuplicate X) ↔ Finite X := by
  constructor
  · intro h
    exact Finite.of_injective (inner : X → AlexandroffDuplicate X) (fun _ _ he ↦ inner_inj.mp he)
  · intro h
    have hs := (toFinite (univ : Set X)).subset (subset_univ (fst '' (univ :
      Set (AlexandroffDuplicate X))))
    exact finite_univ_iff.mp (((hs.image inner).union (hs.image outer)).subset
      (cover_by_layers univ))

theorem countableExtent_reflect
    (h : ∀ S : Set (AlexandroffDuplicate X), ¬ S.Countable → ∃ p, AccPt p (𝓟 S)) :
    ∀ S : Set X, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) :=
  countableExtent_of_isClosedEmbedding closedInnerEmbedding h

theorem countableExtent_preserve [T1Space X]
    (h : ∀ S : Set X, ¬ S.Countable → ∃ x, AccPt x (𝓟 S)) :
    ∀ S : Set (AlexandroffDuplicate X), ¬ S.Countable → ∃ p, AccPt p (𝓟 S) := by
  intro S hs
  obtain ⟨x, hx⟩ := h (fst '' S) (fun hc ↦ hs (((hc.image inner).union
    (hc.image outer)).mono (cover_by_layers S)))
  refine ⟨inner x, accPt_iff_nhds.mpr fun W hw ↦ ?_⟩
  obtain ⟨V, hs', hv, hm⟩ := mem_nhds_iff.mp hw
  obtain ⟨U, F, ho, hu, hf, hb⟩ := exists_block hv hm
  have hF : IsOpen (U \ (F \ {x})) := ho.sdiff (hf.sdiff.isClosed)
  obtain ⟨_, ⟨⟨hy, hn⟩, ⟨p, hp, rfl⟩⟩, hne⟩ := accPt_iff_nhds.mp hx _
    (hF.mem_nhds ⟨hu, fun h ↦ h.2 rfl⟩)
  refine ⟨p, ⟨hs' (hb ⟨hy, ?_⟩), hp⟩, fun he ↦ hne (congrArg fst he)⟩
  rintro ⟨z, hz, rfl⟩
  exact hn ⟨hz, hne⟩

theorem scatteredSpace_iff :
    ScatteredSpace (AlexandroffDuplicate X) ↔ ScatteredSpace X := by
  refine ⟨fun _ ↦ ScatteredSpace.of_injective innerEmbedding.injective continuous_inner,
    fun _ ↦ scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_⟩
  by_cases ho : ∃ y, outer y ∈ S
  · obtain ⟨y, hy⟩ := ho
    exact ⟨_, hy, _, (isOpen_singleton_outer y).mem_nhds rfl, inter_subset_left⟩
  apply ScatteredSpace.exists_isolated_of_isEmbedding innerEmbedding _ hs
  intro p hp
  induction p using induction with
  | outer y => exact (ho ⟨y, hp⟩).elim
  | inner y => exact mem_range_self y

theorem sequentiallyDiscreteSpace_iff :
    SequentiallyDiscreteSpace (AlexandroffDuplicate X) ↔ SequentiallyDiscreteSpace X := by
  constructor
  · intro h
    exact ⟨fun u x ht ↦ (h.eventually_eq_of_tendsto _ _
      ((continuous_inner.tendsto x).comp ht)).mono fun _ he ↦ inner_inj.mp he⟩
  · intro h
    refine ⟨fun u p ht ↦ ?_⟩
    induction p using induction with
    | outer y => exact ht ((isOpen_singleton_outer y).mem_nhds rfl)
    | inner y =>
      have hf := h.eventually_eq_of_tendsto _ _ ((continuous_fst.tendsto _).comp ht)
      have hn : ∀ᶠ n in atTop, u n ≠ outer y :=
        ht ((isOpen_compl_singleton_outer y).mem_nhds (inner_ne_outer y y))
      refine (hf.and hn).mono fun n h ↦ ?_
      have he : fst (u n) = y := h.1
      have h' := h.2
      generalize u n = p at he h' ⊢
      induction p using induction with
      | inner x => exact inner_inj.mpr he
      | outer x => exact (h' (outer_inj.mpr he)).elim

theorem uniqueSequentialLimitsSpace_iff :
    UniqueSequentialLimitsSpace (AlexandroffDuplicate X) ↔ UniqueSequentialLimitsSpace X := by
  constructor
  · intro h
    exact ⟨fun {u x y} hx hy ↦ inner_inj.mp (h.eq_of_tendsto
      ((continuous_inner.tendsto x).comp hx) ((continuous_inner.tendsto y).comp hy))⟩
  · intro h
    refine ⟨fun {u x y} hx hy ↦ ?_⟩
    have houter (x : X) (y : AlexandroffDuplicate X)
        (h₁ : Tendsto u atTop (𝓝 (outer x))) (h₂ : Tendsto u atTop (𝓝 y)) : outer x = y := by
      by_contra hn
      have hp : ∀ᶠ n in atTop, u n = outer x := h₁ ((isOpen_singleton_outer x).mem_nhds rfl)
      have hq : ∀ᶠ n in atTop, u n ≠ outer x :=
        h₂ ((isOpen_compl_singleton_outer x).mem_nhds (Ne.symm hn))
      obtain ⟨_, he, hne⟩ := (hp.and hq).exists
      exact hne he
    induction x using induction with
    | outer x => exact houter x y hx hy
    | inner x =>
      induction y using induction with
      | outer y => exact (houter y _ hy hx).symm
      | inner y =>
        exact inner_inj.mpr (h.eq_of_tendsto ((continuous_fst.tendsto _).comp hx)
          ((continuous_fst.tendsto _).comp hy))

private theorem image_derived (S : Set X) :
    inner '' cbDerivedSet S = cbDerivedSet (inner '' S) := by
  have he (x : X) :
      x ∈ closure (S \ {x}) ↔ inner x ∈ closure ((inner '' S) \ {inner x}) := by
    rw [innerEmbedding.isInducing.closure_eq_preimage_closure_image,
      image_sdiff innerEmbedding.injective, image_singleton]
    rfl
  ext p
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨mem_image_of_mem _ hx.1, (he x).mp hx.2⟩
  · rintro ⟨⟨x, hx, rfl⟩, hm⟩
    exact ⟨x, ⟨hx, (he x).mpr hm⟩, rfl⟩

private theorem monotone_derived {S T : Set (AlexandroffDuplicate X)} (h : S ⊆ T) :
    cbDerivedSet S ⊆ cbDerivedSet T :=
  fun _ hx ↦ ⟨h hx.1, closure_mono (sdiff_subset_sdiff h subset_rfl) hx.2⟩

private theorem derived_bounds (n : ℕ) :
    cbDerivedSetIter (n + 1) (univ : Set (AlexandroffDuplicate X)) ⊆
      inner '' cbDerivedSetIter n univ ∧
    inner '' cbDerivedSetIter n univ ⊆
      cbDerivedSetIter n (univ : Set (AlexandroffDuplicate X)) := by
  induction n with
  | zero =>
    refine ⟨?_, subset_univ _⟩
    intro p hp
    induction p using induction with
    | inner x => exact ⟨x, trivial, rfl⟩
    | outer x =>
      obtain ⟨_, hy, _, hn⟩ := mem_closure_iff.mp hp.2 _ (isOpen_singleton_outer x) rfl
      exact (hn hy).elim
  | succ n ih =>
    simp only [cbDerivedSetIter, image_derived]
    exact ⟨monotone_derived ih.1, monotone_derived ih.2⟩

theorem finiteCantorBendixsonRankSpace_iff :
    FiniteCantorBendixsonRankSpace (AlexandroffDuplicate X) ↔ FiniteCantorBendixsonRankSpace X := by
  constructor
  · rintro ⟨n, hn⟩
    refine ⟨n, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
    have hm := (derived_bounds (X := X) n).2 (mem_image_of_mem _ hx)
    rw [hn] at hm
    exact hm
  · rintro ⟨n, hn⟩
    refine ⟨n + 1, ?_⟩
    exact subset_empty_iff.mp (by simpa only [hn, image_empty] using
      (derived_bounds (X := X) n).1)

theorem hasNontrivialConvergentSequence_iff :
    HasNontrivialConvergentSequence (AlexandroffDuplicate X) ↔
      HasNontrivialConvergentSequence X := by
  constructor
  · rintro ⟨u, p, hi, ht⟩
    have lift (j : X → AlexandroffDuplicate X) (hj : ∀ x, fst (j x) = x)
        (h : ∃ᶠ n in atTop, ∃ y, u n = j y) : HasNontrivialConvergentSequence X := by
      obtain ⟨φ, hφ, hy⟩ := extraction_of_frequently_atTop h
      choose y he using hy
      refine ⟨y, fst p, ?_, ?_⟩
      · intro a b hab
        exact hφ.injective (hi ((he a).trans ((congrArg j hab).trans (he b).symm)))
      · exact (((continuous_fst.tendsto _).comp ht).comp hφ.tendsto_atTop).congr
          fun n ↦ (congrArg fst (he n)).trans (hj _)
    by_cases h : ∃ᶠ n in atTop, ∃ y, u n = inner y
    · exact lift _ fst_inner h
    · refine lift _ fst_outer ((not_frequently.mp h).mono ?_).frequently
      intro n hn
      generalize u n = p at hn ⊢
      induction p using induction with
      | inner x => exact (hn ⟨x, rfl⟩).elim
      | outer x => exact ⟨x, rfl⟩
  · rintro ⟨u, x, hi, ht⟩
    exact ⟨inner ∘ u, inner x, innerEmbedding.injective.comp hi,
      (continuous_inner.tendsto x).comp ht⟩

omit [TopologicalSpace X] in
theorem cocountable_counterexample [Uncountable X] :
    PseudocompactSpace (CocountableTopology X) ∧
      ¬ PseudocompactSpace (AlexandroffDuplicate (CocountableTopology X)) := by
  refine ⟨inferInstance, fun hp ↦ ?_⟩
  have := pseudocompactSpace_iff.mp hp
  have : CompactSpace (CocountableTopology X) := LindelofSpace.compactSpace
  have := CocountableTopology.uncountable (X := X)
  exact infinite_univ ((CocountableTopology.isCompact_iff_finite (X := X)).mp isCompact_univ)

theorem hasIsolatedPoint [Nonempty X] : HasIsolatedPoint (AlexandroffDuplicate X) :=
  ⟨⟨_, isOpen_singleton_outer (Classical.arbitrary X)⟩⟩

theorem hasClosedPoint [Nonempty X] : HasClosedPoint (AlexandroffDuplicate X) :=
  ⟨⟨_, (isClopen_singleton_outer (Classical.arbitrary X)).1⟩⟩

private theorem open_outer_subset {S : Set (AlexandroffDuplicate X)} (hs : S ⊆ range outer) :
    IsOpen S := by
  refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
  obtain ⟨x, rfl⟩ := hs hp
  exact ⟨_, singleton_subset_iff.mpr hp, isOpen_singleton_outer x, rfl⟩

theorem regularSpace_iff :
    RegularSpace (AlexandroffDuplicate X) ↔ RegularSpace X := by
  refine ⟨fun _ ↦ innerEmbedding.isInducing.regularSpace, fun _ ↦
    RegularSpace.of_exists_mem_nhds_isClosed_subset fun p W hw ↦ ?_⟩
  induction p using induction with
  | outer x =>
    exact ⟨_, (isOpen_singleton_outer x).mem_nhds rfl, (isClopen_singleton_outer x).1,
      singleton_subset_iff.mpr (mem_of_mem_nhds hw)⟩
  | inner x =>
    obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hw
    obtain ⟨U, F, ho, hu, hf, hb⟩ := exists_block hv hx
    obtain ⟨K, hm, hc, hk⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hu)
    refine ⟨block K F, ?_, (hc.preimage continuous_fst).sdiff
      (open_outer_subset (image_subset_range _ _)), ?_⟩
    · obtain ⟨O, hOK, hO, hxo⟩ := mem_nhds_iff.mp hm
      exact mem_of_superset ((isOpen_block hO hf).mem_nhds
        (show inner x ∈ block O F from ⟨hxo, by simp⟩))
          (sdiff_subset_sdiff (preimage_mono hOK) subset_rfl)
    · exact (sdiff_subset_sdiff (preimage_mono hk) subset_rfl).trans (hb.trans hs)

theorem totallySeparatedSpace_iff :
    TotallySeparatedSpace (AlexandroffDuplicate X) ↔ TotallySeparatedSpace X := by
  simp only [totallySeparatedSpace_iff_exists_isClopen]
  constructor
  · intro h x y hn
    obtain ⟨U, hu, hx, hy⟩ := h (innerEmbedding.injective.ne hn)
    exact ⟨_, hu.preimage continuous_inner, hx, hy⟩
  · intro h p q hn
    induction p using induction with
    | outer x => exact ⟨_, isClopen_singleton_outer x, rfl, Ne.symm hn⟩
    | inner x =>
      induction q using induction with
      | outer y => exact ⟨_, (isClopen_singleton_outer y).compl, hn, not_not.mpr rfl⟩
      | inner y =>
        obtain ⟨U, hu, hx, hy⟩ := h (show x ≠ y from fun he ↦ hn (congrArg inner he))
        exact ⟨_, hu.preimage continuous_fst, hx, hy⟩

theorem discreteTopology_iff :
    DiscreteTopology (AlexandroffDuplicate X) ↔ DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton, discreteTopology_iff_isOpen_singleton]
  constructor
  · intro h x
    have he : inner ⁻¹' {inner x} = {x} := Set.ext fun _ ↦ inner_inj
    rw [← he]
    exact (h (inner x)).preimage continuous_inner
  · intro h p
    induction p using induction with
    | outer x => exact isOpen_singleton_outer x
    | inner x =>
      have he : {inner x} = block {x} {x} := by
        ext z
        induction z using induction <;> simp [block]
      rw [he]
      exact isOpen_block (h x) (finite_singleton x)

private theorem lift_separated {S T : Set (AlexandroffDuplicate X)}
    (hs : Disjoint S (closure T)) (ht : Disjoint (closure S) T)
    (h : SeparatedNhds (inner ⁻¹' S) (inner ⁻¹' T)) : SeparatedNhds S T := by
  obtain ⟨U, V, hu, hv, hsu, htv, hd⟩ := h
  let W (A B : Set (AlexandroffDuplicate X)) (P : Set X) :=
    (fst ⁻¹' P \ closure B) ∪ (A ∩ range outer)
  have ho (A B : Set (AlexandroffDuplicate X)) {P : Set X} (hp : IsOpen P) :
      IsOpen (W A B P) :=
    ((isOpen_fst_preimage hp).sdiff isClosed_closure).union
      (open_outer_subset inter_subset_right)
  have hsub {A B : Set (AlexandroffDuplicate X)} {P : Set X}
      (hab : Disjoint A (closure B)) (ha : inner ⁻¹' A ⊆ P) : A ⊆ W A B P := by
    intro q hq
    induction q using induction with
    | inner x => exact Or.inl ⟨ha hq, disjoint_left.mp hab hq⟩
    | outer x => exact Or.inr ⟨hq, mem_range_self x⟩
  refine ⟨_, _, ho S T hu, ho T S hv, hsub hs hsu, hsub ht.symm htv, disjoint_left.mpr ?_⟩
  rintro p (⟨hp, hn⟩ | ⟨hp, _⟩) (⟨hp', hn'⟩ | ⟨hp', _⟩)
  · exact disjoint_left.mp hd hp hp'
  · exact hn (subset_closure hp')
  · exact hn' (subset_closure hp)
  · exact disjoint_left.mp hs hp (subset_closure hp')

theorem normalSpace_iff :
    NormalSpace (AlexandroffDuplicate X) ↔ NormalSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.normalSpace, fun _ ↦ ⟨fun S T hs ht hd ↦ ?_⟩⟩
  exact lift_separated (by rwa [ht.closure_eq]) (by rwa [hs.closure_eq])
    (normal_separation (hs.preimage continuous_inner) (ht.preimage continuous_inner)
      (hd.preimage inner))

theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (AlexandroffDuplicate X) ↔ CompletelyNormalSpace X := by
  refine ⟨fun _ ↦ innerEmbedding.isInducing.completelyNormalSpace,
    fun _ ↦ ⟨fun {S T} hs ht ↦ separatedNhds_iff_disjoint.mp
      (lift_separated ht hs (separatedNhds_iff_disjoint.mpr ?_))⟩⟩
  exact completely_normal
    ((hs.preimage inner).mono_left (continuous_inner.closure_preimage_subset _))
    ((ht.preimage inner).mono_right (continuous_inner.closure_preimage_subset _))

theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (AlexandroffDuplicate X) ↔ CompletelyRegularSpace X := by
  classical
  refine ⟨fun _ ↦ innerEmbedding.isInducing.completelyRegularSpace,
    fun _ ↦ ⟨fun p K hk hp ↦ ?_⟩⟩
  induction p using induction with
  | outer x =>
    refine ⟨({outer x} : Set _).piecewise (fun _ ↦ 0) (fun _ ↦ 1),
      Continuous.piecewise ?_ continuous_const continuous_const, by simp, ?_⟩
    · simp [(isClopen_singleton_outer x).frontier_eq]
    · exact fun y hy ↦ piecewise_eq_of_notMem _ _ _ (fun he ↦ hp (he ▸ hy))
  | inner x =>
    obtain ⟨U, F, hu, hx, hf, hb⟩ := exists_block hk.isOpen_compl hp
    obtain ⟨f, hfc, hf0, hf1⟩ := CompletelyRegularSpace.completely_regular_isOpen x U hu hx
    have hc : IsClopen (outer '' F) := by
      refine ⟨?_, open_outer_subset (image_subset_range _ _)⟩
      rw [← biUnion_of_singleton (outer '' F)]
      exact (hf.image outer).isClosed_biUnion
        (by rintro _ ⟨y, _, rfl⟩; exact (isClopen_singleton_outer y).1)
    refine ⟨(outer '' F).piecewise (fun _ ↦ 1) (f ∘ fst),
      Continuous.piecewise ?_ continuous_const (hfc.comp continuous_fst), ?_, ?_⟩
    · simp [hc.frontier_eq]
    · simp [piecewise, hf0]
    · intro y hy
      by_cases he : y ∈ outer '' F
      · exact piecewise_eq_of_mem _ _ _ he
      rw [piecewise_eq_of_notMem _ _ _ he]
      exact hf1 (show fst y ∈ Uᶜ from fun hm ↦ hb ⟨hm, he⟩ hy)

private def exceptions (S : Set (AlexandroffDuplicate X)) (x : X) :=
  {y | outer y ∈ S ∧ y ⤳ x}

private theorem infinite_exceptions {S : Set (AlexandroffDuplicate X)} {x : X}
    (hi : (exceptions S x).Infinite) : inner x ∈ seqClosure S := by
  let f := Set.Infinite.natEmbedding _ hi
  refine ⟨fun n ↦ outer (f n).val, fun n ↦ (f n).property.1, tendsto_nhds.mpr fun W ho hw ↦ ?_⟩
  obtain ⟨U, F, hu, hx, hf, hb⟩ := exists_block ho hw
  have he : Tendsto (fun n ↦ (f n).val) atTop cofinite :=
    (Subtype.val_injective.comp f.injective).tendsto_cofinite.mono_left atTop_le_cofinite
  have hn : ∀ᶠ n in atTop, (f n).val ∉ F := he (show Fᶜ ∈ cofinite by simpa using hf)
  exact hn.mono fun n h ↦ hb ⟨(f n).property.2.mem_open hu hx, by simpa using h⟩

private theorem closure_projection {S : Set (AlexandroffDuplicate X)} {x : X}
    (hx : inner x ∈ closure S) {F : Set X} (hf : F.Finite) :
    x ∈ closure (fst '' (S \ outer '' F)) := by
  rw [mem_closure_iff]
  intro U hu hm
  obtain ⟨p, ⟨hp, hn⟩, hs⟩ := mem_closure_iff.mp hx _ (isOpen_block hu hf)
    (show inner x ∈ block U F from ⟨hm, by simp⟩)
  exact ⟨_, hp, p, ⟨hs, hn⟩, rfl⟩

private theorem outer_specializes {u : ℕ → AlexandroffDuplicate X} {x y : X}
    (ht : Tendsto (fst ∘ u) atTop (𝓝 x)) (hy : ∃ᶠ n in atTop, u n = outer y) : y ⤳ x := by
  apply specializes_iff_forall_open.mpr
  intro U ho hx
  obtain ⟨n, he, hm⟩ := (hy.and_eventually (ht.eventually (ho.eventually_mem hx))).exists
  simpa [he] using hm

theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (AlexandroffDuplicate X) ↔ FrechetUrysohnSpace X := by
  refine ⟨fun _ ↦ innerEmbedding.isInducing.frechetUrysohnSpace,
    fun _ ↦ ⟨fun S p hp ↦ ?_⟩⟩
  induction p using induction with
  | outer y =>
    obtain ⟨_, (rfl : _ = outer y), hm⟩ :=
      mem_closure_iff.mp hp _ (isOpen_singleton_outer y) rfl
    exact subset_seqClosure hm
  | inner x =>
    by_cases hf : (exceptions S x).Finite
    · obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp (closure_projection hp hf)
      choose u hu he using hv
      have ht' : Tendsto (fst ∘ u) atTop (𝓝 x) := (show fst ∘ u = v from funext he).symm ▸ ht
      refine ⟨u, fun n ↦ (hu n).1, converges_inner ht' ?_⟩
      rintro ⟨y, hy⟩
      obtain ⟨n, hn⟩ := hy.exists
      exact (hu n).2 ⟨y, ⟨hn ▸ (hu n).1, outer_specializes ht' hy⟩, hn.symm⟩
    · exact infinite_exceptions hf

private theorem closed_projection [SequentialSpace X] {S : Set (AlexandroffDuplicate X)}
    (hs : IsSeqClosed S) (F : Set X) :
    IsClosed {x | ∃ p ∈ S \ outer '' F, fst p ⤳ x} := by
  apply IsSeqClosed.isClosed
  intro u x hu ht
  choose v hv he using hu
  have ht' : Tendsto (fst ∘ v) atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun U ho hx ↦ ?_
    exact (ht.eventually (ho.eventually_mem hx)).mono fun n hn ↦ (he n).mem_open ho hn
  by_cases h : ∃ y, ∃ᶠ n in atTop, v n = outer y
  · obtain ⟨y, hy⟩ := h
    obtain ⟨n, hn⟩ := hy.exists
    exact ⟨outer y, hn ▸ hv n, outer_specializes ht' hy⟩
  · exact ⟨inner x, ⟨hs (fun n ↦ (hv n).1) (converges_inner ht' h), by simp⟩, specializes_refl x⟩

theorem sequentialSpace_iff :
    SequentialSpace (AlexandroffDuplicate X) ↔ SequentialSpace X := by
  refine ⟨fun _ ↦ (IsQuotientMap.of_inverse continuous_inner continuous_fst
    (fun x ↦ fst_inner x)).sequentialSpace, fun _ ↦ ⟨fun S hs ↦ ?_⟩⟩
  apply closure_subset_iff_isClosed.mp
  intro p hp
  induction p using induction with
  | outer y =>
    obtain ⟨_, (rfl : _ = outer y), hm⟩ :=
      mem_closure_iff.mp hp _ (isOpen_singleton_outer y) rfl
    exact hm
  | inner x =>
    by_cases hf : (exceptions S x).Finite
    · have hsub : fst '' (S \ outer '' exceptions S x) ⊆
          {y | ∃ p ∈ S \ outer '' exceptions S x, fst p ⤳ y} := by
        rintro _ ⟨p, hm, rfl⟩
        exact ⟨p, hm, specializes_refl _⟩
      obtain ⟨p, ⟨hm, hn⟩, he⟩ := closure_minimal hsub (closed_projection hs _)
        (closure_projection hp hf)
      induction p using induction with
      | outer y => exact (hn ⟨y, ⟨hm, he⟩, rfl⟩).elim
      | inner y =>
        refine hs (x := fun _ ↦ inner y) (fun _ ↦ hm) (tendsto_nhds.mpr fun U ho hx ↦ ?_)
        exact Eventually.of_forall fun _ ↦ he.mem_open (ho.preimage continuous_inner) hx
    · exact hs.seqClosure_eq ▸ infinite_exceptions hf

end TopologyByExample.AlexandroffDuplicate

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ExtensionAndConeMengerTransfers
section _Consolidated_006

/-!
# Cofinite-point extensions: `k₂`-Hausdorff and weak Hausdorff

If `X` is `T₁` and every compact subset of `X` is finite, then every point of `X` is `k`-isolated
in the cofinite-point extension `E(X)`: the preimage of `{a}` under a map from a compact Hausdorff
space is open. Hence `E(X)` is `k₂`-Hausdorff. Conversely a weak Hausdorff `E(X)` forces `X`
to be discrete: the image of the one-point compactification of the discrete set `A` is `A ∪ {p}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatX3

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A map from a compact Hausdorff space into `E(X)` has open preimages of original points when
`X` is `T₁` and anticompact. -/
theorem isOpen_preimage_base [T1Space X] [AnticompactSpace X] {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f : K → CofinitePoint X} (hf : Continuous f) (a : X) :
    IsOpen (f ⁻¹' {CofinitePoint.base a}) := by
  have : T1Space (CofinitePoint X) := CofinitePoint.t1Space_iff.mpr ‹_›
  rw [isOpen_iff_mem_nhds]
  intro z hz
  have hZ : IsOpen (f ⁻¹' ({CofinitePoint.point} : Set (CofinitePoint X))ᶜ) :=
    isClosed_singleton.isOpen_compl.preimage hf
  have hzZ : z ∈ f ⁻¹' ({CofinitePoint.point} : Set (CofinitePoint X))ᶜ := by
    have : f z = CofinitePoint.base a := hz
    simp [this]
  obtain ⟨C, hC, hCsub, hCcomp⟩ := LocallyCompactSpace.local_compact_nhds z _ (hZ.mem_nhds hzZ)
  have hsub : f '' C ⊆ range (CofinitePoint.base : X → CofinitePoint X) := by
    rintro _ ⟨w, hw, rfl⟩
    have := hCsub hw
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff] at this
    cases h : f w with
    | point => exact absurd h this
    | base x => exact ⟨x, rfl⟩
  have hfin : (f '' C).Finite := by
    have hc : IsCompact (f '' C) := hCcomp.image hf
    have hc' : IsCompact (CofinitePoint.base ⁻¹' (f '' C)) := by
      rw [CofinitePoint.openEmbedding.isEmbedding.isCompact_iff,
        image_preimage_eq_of_subset hsub]
      exact hc
    have hf' := AnticompactSpace.finite_of_isCompact _ hc'
    have := hf'.image (CofinitePoint.base : X → CofinitePoint X)
    rwa [image_preimage_eq_of_subset hsub] at this
  have hD : IsClosed (C ∩ f ⁻¹' (f '' C \ {CofinitePoint.base a})) :=
    hCcomp.isClosed.inter ((hfin.sdiff).isClosed.preimage hf)
  have hzD : z ∉ C ∩ f ⁻¹' (f '' C \ {CofinitePoint.base a}) := by
    rintro ⟨-, h⟩
    exact h.2 hz
  refine Filter.mem_of_superset (Filter.inter_mem hC (hD.isOpen_compl.mem_nhds hzD)) ?_
  rintro w ⟨hw, hw'⟩
  by_contra hne
  exact hw' ⟨hw, ⟨mem_image_of_mem f hw, hne⟩⟩

private theorem eventually_ne [T1Space X] [AnticompactSpace X] {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f g : K → CofinitePoint X} (hf : Continuous f)
    (hg : Continuous g) {z : K} {a : X} (hfz : f z = CofinitePoint.base a) (hne : f z ≠ g z) :
    {w | f w ≠ g w} ∈ 𝓝 z := by
  have : T1Space (CofinitePoint X) := CofinitePoint.t1Space_iff.mpr ‹_›
  have hA := (isOpen_preimage_base hf a).mem_nhds (show z ∈ _ from hfz)
  have hB : g ⁻¹' ({CofinitePoint.base a} : Set (CofinitePoint X))ᶜ ∈ 𝓝 z :=
    (isClosed_singleton.isOpen_compl.preimage hg).mem_nhds (by
      simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
      rw [hfz] at hne
      exact fun h ↦ hne h.symm)
  refine Filter.mem_of_superset (Filter.inter_mem hA hB) ?_
  rintro w ⟨hw, hw'⟩ h
  simp only [mem_preimage, mem_singleton_iff] at hw
  simp only [mem_preimage, mem_compl_iff, mem_singleton_iff] at hw'
  exact hw' (h ▸ hw)

/-- The cofinite-point extension of a `T₁` anticompact space is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_cofinitePoint [T1Space X] [AnticompactSpace X] :
    CompactTests.KTwoHausdorff (CofinitePoint X) := by
  constructor
  intro K _ _ _ f g hf hg
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  have hne : f z ≠ g z := hz
  cases hfz : f z with
  | base a => exact eventually_ne hf hg hfz hne
  | point =>
    cases hgz : g z with
    | point => exact absurd (hfz.trans hgz.symm) hne
    | base b =>
      have := eventually_ne hg hf hgz (fun h ↦ hne h.symm)
      exact Filter.mem_of_superset this fun w hw h ↦ hw h.symm

/-- If the cofinite-point extension of `X` is weak Hausdorff, then `X` is discrete. -/
theorem discrete_of_weakHausdorff [h : WeakHausdorffSpace (CofinitePoint X)] :
    DiscreteTopology X := by
  rw [discreteTopology_iff_forall_isClosed]
  intro A
  let : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  let g : OnePoint A → CofinitePoint X :=
    OnePoint.rec CofinitePoint.point (fun a ↦ CofinitePoint.base a.val)
  have hg : Continuous g := by
    rw [continuous_def]
    intro U hU
    rw [OnePoint.isOpen_def]
    refine ⟨fun hinf ↦ ?_, isOpen_discrete _⟩
    have hp : (CofinitePoint.point : CofinitePoint X) ∈ U := hinf
    have hfin := hU.2 hp
    refine Set.Finite.isCompact ?_
    refine (hfin.preimage (f := fun a : A ↦ (CofinitePoint.base a.val : CofinitePoint X))
      (fun a _ b _ hab ↦ Subtype.ext (CofinitePoint.base.inj hab))).subset ?_
    intro a ha
    exact ha
  have hc := h.out (OnePoint A) g hg
  have hrange : range g = insert CofinitePoint.point (CofinitePoint.base '' A) := by
    ext p
    constructor
    · rintro ⟨q, rfl⟩
      induction q using OnePoint.rec with
      | infty => exact Or.inl rfl
      | coe a => exact Or.inr ⟨a.val, a.property, rfl⟩
    · rintro (rfl | ⟨x, hx, rfl⟩)
      · exact ⟨OnePoint.infty, rfl⟩
      · exact ⟨((⟨x, hx⟩ : A) : OnePoint A), rfl⟩
  have ho := hc.isOpen_compl.1
  have : CofinitePoint.base ⁻¹' (range g)ᶜ = Aᶜ := by
    ext x
    simp [hrange, CofinitePoint.base.injEq]
  rw [this] at ho
  exact isOpen_compl_iff.mp ho

end TopologyByExample.SatX3

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.HereditaryCovering
section _Consolidated_007

/-!
# Hereditary separability and hereditary covering properties

A space is hereditarily separable exactly when every subset `S` lies in the closure of a
countable subset of `S`; this pointwise form is convenient both for building hereditarily
separable spaces and for passing to subspaces.

A separable metacompact space is Lindelöf. Applied to every subspace, a hereditarily separable
space all of whose subspaces are metacompact is hereditarily Lindelöf. In particular a
hereditarily separable, hereditarily paracompact space is hereditarily Lindelöf, with no
separation axiom.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### The pointwise form of hereditary separability -/

/-- A space in which every subset `S` lies in the closure of a countable subset of `S` is
hereditarily separable. -/
theorem hereditarilySeparableSpace_of_forall_subset_closure
    (h : ∀ S : Set X, ∃ D ⊆ S, D.Countable ∧ S ⊆ closure D) :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨D, hDS, hDc, hSD⟩ := h S
  exact separableSpace_coe_of_subset_closure hDc hDS hSD

/-- In a hereditarily separable space every subset `S` lies in the closure of a countable
subset of `S`. -/
theorem HereditarilySeparableSpace.exists_countable_subset_closure
    [h : HereditarilySeparableSpace X] (S : Set X) :
    ∃ D ⊆ S, D.Countable ∧ S ⊆ closure D := by
  have := h.out S
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense S
  refine ⟨Subtype.val '' D, Subtype.coe_image_subset S D, hDc.image _, fun a ha ↦ ?_⟩
  exact image_closure_subset_closure_image continuous_subtypeVal
    (mem_image_of_mem _ (hDd ⟨a, ha⟩))

/-- A space is hereditarily separable if and only if every subset `S` lies in the closure of a
countable subset of `S`. -/
theorem hereditarilySeparableSpace_iff_forall_subset_closure :
    HereditarilySeparableSpace X ↔ ∀ S : Set X, ∃ D ⊆ S, D.Countable ∧ S ⊆ closure D :=
  ⟨fun _ S ↦ HereditarilySeparableSpace.exists_countable_subset_closure S,
    hereditarilySeparableSpace_of_forall_subset_closure⟩

/-- A subspace of a hereditarily separable space is hereditarily separable. -/
theorem HereditarilySeparableSpace.subtype [HereditarilySeparableSpace X] (S : Set X) :
    HereditarilySeparableSpace S := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun T ↦ ?_
  obtain ⟨D, hDT, hDc, hTD⟩ :=
    HereditarilySeparableSpace.exists_countable_subset_closure (Subtype.val '' T : Set X)
  have hDS : D ⊆ S := hDT.trans (Subtype.coe_image_subset S T)
  refine ⟨Subtype.val ⁻¹' D, fun x hx ↦ ?_, hDc.preimage Subtype.val_injective, fun x hx ↦ ?_⟩
  · obtain ⟨y, hyT, hyx⟩ := hDT hx
    rwa [← Subtype.val_injective hyx]
  · rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr hDS]
    exact hTD (mem_image_of_mem _ hx)

/-- A space all of whose subspaces are Lindelöf is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_forall_lindelofSpace (h : ∀ S : Set X, LindelofSpace S) :
    HereditarilyLindelofSpace X :=
  ⟨fun S _ ↦ isLindelof_iff_lindelofSpace.2 (h S)⟩

/-! ### Hereditary separability with a hereditary covering property -/

/-- A hereditarily separable space all of whose subspaces are metacompact is hereditarily
Lindelöf: each subspace is separable and metacompact, hence Lindelöf. -/
theorem hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_metacompactSpace
    [HereditarilySeparableSpace X] (h : ∀ S : Set X, MetacompactSpace S) :
    HereditarilyLindelofSpace X :=
  hereditarilyLindelofSpace_of_forall_lindelofSpace fun S ↦
    have := HereditarilySeparableSpace.out (X := X) S
    have := h S
    lindelofSpace_of_separableSpace_of_metacompactSpace

/-- A hereditarily separable, hereditarily paracompact space is hereditarily Lindelöf. No
separation axiom is needed. -/
theorem hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_hereditarilyParacompactSpace
    [HereditarilySeparableSpace X] [HereditarilyParacompactSpace X] :
    HereditarilyLindelofSpace X :=
  hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_metacompactSpace fun S ↦
    have := HereditarilyParacompactSpace.out (X := X) S
    inferInstance

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.RefinementSequences
section _Consolidated_008

/-!
# Convergence under cofinite refinement

A closure point in the refinement either receives an injective sequence of
points specializing to it, or remains in the original closure after all
points specializing to it have been removed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteRefinement

variable {X : Type*} [TopologicalSpace X]

private def touches (x y : X) := ∀ U : Set X, IsOpen U → x ∈ U → y ∈ U

private theorem lift_limit {ι : Type*} {l : Filter ι} {f : ι → X} {x : X}
    (ht : Tendsto f l (𝓝 x)) (hf : ∀ a, ∀ᶠ i in l, f i ≠ a) :
    Tendsto (fun i ↦ mk (f i)) l (𝓝 (mk x)) := by
  refine tendsto_def.mpr fun W hw ↦ ?_
  obtain ⟨U,F,hu,hF,hx,hsub⟩ := mem_nhds_iff.mp hw
  have hev : ∀ᶠ i in l, ∀ y ∈ F, f i ≠ y := (eventually_all_finite hF).mpr fun y _ ↦ hf y
  filter_upwards [ht.eventually (hu.eventually_mem hx.1), hev] with i hi h
  exact hsub ⟨hi, fun ha ↦ h _ ha rfl⟩

private theorem lift_closure {A : Set X} {x : X} (hx : x ∈ closure A)
    (ha : ∀ y ∈ A, ¬ touches x y) : mk x ∈ closure (mk '' A) := by
  apply mem_closure_iff.mpr
  intro W hw h
  obtain ⟨U,F,hu,hF,hx',hsub⟩ := isOpen_iff.mp hw _ h
  obtain ⟨V,hv,ho,hxv,he⟩ := avoid hu hF hx'.1
  obtain ⟨y,hy,hy'⟩ := mem_closure_iff.mp hx V ho hxv
  exact ⟨mk y, hsub ⟨hv hy, fun hf ↦ ha y hy' fun T ht hxt ↦ he T ht hxt ⟨hy,hf⟩⟩,
    mem_image_of_mem _ hy'⟩

private theorem split_closure {A : Set (CofiniteRefinement X)} {x : CofiniteRefinement X}
    (hx : x ∈ closure A) : x ∈ seqClosure A ∨
      ∃ B : Set X, (∀ y ∈ B, mk y ∈ A) ∧ x.val ∈ closure B ∧ ∀ y ∈ B, ¬ touches x.val y := by
  let S := {y : X | mk y ∈ A ∧ touches x.val y}
  by_cases hs : S.Finite
  · by_cases h : x ∈ A
    · exact .inl ⟨fun _ ↦ x, fun _ ↦ h, tendsto_const_nhds⟩
    right
    refine ⟨(mk ⁻¹' A) \ S,fun _ hy ↦ hy.1,mem_closure_iff.mpr ?_,
      fun _ hy ht ↦ hy.2 ⟨hy.1,ht⟩⟩
    intro U hu hxu
    obtain ⟨y,hy,ha⟩ := mem_closure_iff.mp hx _ (isOpen_basic hu hs)
      ⟨hxu,fun he ↦ h he.1⟩
    exact ⟨y.val,hy.1,ha,hy.2⟩
  · left
    let e := Set.Infinite.natEmbedding S hs
    let f : ℕ → X := fun n ↦ (e n).val
    have hi : Function.Injective f := Subtype.val_injective.comp e.injective
    refine ⟨fun n ↦ mk (f n), fun n ↦ (e n).property.1, lift_limit ?_ ?_⟩
    · apply tendsto_nhds.mpr
      intro U hu hx
      exact Eventually.of_forall fun n ↦ (e n).property.2 U hu hx
    · intro a
      rw [← Nat.cofinite_eq_atTop]
      exact hi.tendsto_cofinite (show {a}ᶜ ∈ (cofinite : Filter X) by simp)

private theorem avoid_value {ι : Type*} {l : Filter ι} {f : ι → X} {x a : X}
    (ht : Tendsto f l (𝓝 x)) (ha : ¬ touches x a) : ∀ᶠ i in l, f i ≠ a := by
  unfold touches at ha
  push Not at ha
  obtain ⟨U,hu,hx,ha⟩ := ha
  filter_upwards [ht.eventually (hu.eventually_mem hx)] with i hi
  exact fun h ↦ ha (h ▸ hi)

private theorem lift_subset {ι : Type*} {l : Filter ι} {f : ι → X} {x : X}
    {B : Set X} (hb : ∀ y ∈ B, ¬ touches x y) (hf : ∀ i, f i ∈ B)
    (ht : Tendsto f l (𝓝 x)) : Tendsto (fun i ↦ mk (f i)) l (𝓝 (mk x)) := by
  apply lift_limit ht
  intro a
  by_cases h : a ∈ B
  · exact avoid_value ht (hb a h)
  exact Eventually.of_forall fun i he ↦ h (he ▸ hf i)

private theorem touch_limit {x y : X} (h : touches x y) :
    Tendsto (fun _ : ℕ ↦ y) atTop (𝓝 x) :=
  tendsto_nhds.mpr fun U hu hx ↦ Eventually.of_forall fun _ ↦ h U hu hx

omit [TopologicalSpace X] in
private theorem val_mem {y : CofiniteRefinement X} {A : Set X} (h : y ∈ mk '' A) :
    y.val ∈ A := by
  obtain ⟨a, ha, rfl⟩ := h
  exact ha

/-- Cofinite refinement preserves and reflects countable tightness. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (CofiniteRefinement X) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha,h⟩ := he
      exact ⟨{a}, singleton_subset_iff.mpr ha, countable_singleton _,
        mem_closure_iff.mpr fun U hu hx ↦ ⟨a,h U hu hx,rfl⟩⟩
    push Not at he
    obtain ⟨C,hc,hcc,hx'⟩ := h.out _ _ (lift_closure hx he)
    refine ⟨val '' C, ?_, hcc.image _, image_closure_subset_closure_image continuous_val
      (mem_image_of_mem _ hx')⟩
    rintro _ ⟨y,hy,rfl⟩
    exact val_mem (hc hy)
  intro h
  refine ⟨fun A x hx ↦ ?_⟩
  rcases split_closure hx with ⟨f,hf,ht⟩ | ⟨B,hb,hx',ha⟩
  · exact ⟨range f, range_subset_iff.mpr hf, countable_range _,
      mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  obtain ⟨C,hc,hcc,hx''⟩ := h.out _ _ hx'
  exact ⟨mk '' C, image_subset_iff.mpr (fun y hy ↦ hb y (hc hy)), hcc.image _,
    lift_closure hx'' fun y hy ↦ ha y (hc hy)⟩

/-- Cofinite refinement preserves and reflects the Fréchet–Urysohn property. -/
theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (CofiniteRefinement X) ↔ FrechetUrysohnSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha,h⟩ := he
      exact ⟨fun _ ↦ a, fun _ ↦ ha, touch_limit h⟩
    push Not at he
    obtain ⟨f,hf,ht⟩ := h.closure_subset_seqClosure _ (lift_closure hx he)
    exact ⟨val ∘ f, fun i ↦ val_mem (hf i), continuous_val.continuousAt.tendsto.comp ht⟩
  intro h
  refine ⟨fun A x hx ↦ ?_⟩
  rcases split_closure hx with h' | ⟨B,hb,hx',ha⟩
  · exact h'
  obtain ⟨f,hf,ht⟩ := h.closure_subset_seqClosure _ hx'
  exact ⟨_, fun n ↦ hb _ (hf n), lift_subset ha hf ht⟩

/-- Cofinite refinement preserves and reflects radiality. -/
theorem radialSpace_iff : RadialSpace (CofiniteRefinement X) ↔ RadialSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha,h⟩ := he
      exact exists_wellOrdered_subset_of_net (fun _ ↦ ha) (touch_limit h)
    push Not at he
    obtain ⟨S,hn,ho,hw,hs,ht⟩ := h.out _ _ (lift_closure hx he)
    exact exists_wellOrdered_subset_of_net (fun i : S ↦ val_mem (hs i.property))
      (continuous_val.continuousAt.tendsto.comp ht)
  intro h
  refine ⟨fun A x hx ↦ ?_⟩
  rcases split_closure hx with ⟨f,hf,ht⟩ | ⟨B,hb,hx',ha⟩
  · exact exists_wellOrdered_subset_of_net hf ht
  obtain ⟨S,hn,ho,hw,hs,ht⟩ := h.out _ _ hx'
  exact exists_wellOrdered_subset_of_net (fun i : S ↦ hb _ (hs i.property))
    (lift_subset ha (fun i : S ↦ hs i.property) ht)

/-- Cofinite refinement preserves and reflects sequentiality. -/
theorem sequentialSpace_iff : SequentialSpace (CofiniteRefinement X) ↔ SequentialSpace X := by
  constructor
  · intro h
    refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha',ht⟩ := he
      exact ha (fun _ ↦ ha') (touch_limit ht)
    push Not at he
    have hc : IsClosed (mk '' A) := by
      apply h.isClosed_of_seq
      intro f p hf ht
      exact mem_image_of_mem mk (ha (fun i ↦ val_mem (hf i))
        (continuous_val.continuousAt.tendsto.comp ht))
    exact val_mem (hc.closure_subset (lift_closure hx he))
  intro h
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  rcases split_closure hx with ⟨f,hf,ht⟩ | ⟨B,hb,hx',hn⟩
  · exact ha hf ht
  by_contra hxa
  let D := {a : X | mk a ∈ A ∧ ¬ touches x.val a}
  let C := {z : X | ∃ a ∈ D, touches z a}
  have hc : IsClosed C := by
    apply h.isClosed_of_seq
    intro f z hf ht
    choose a had hfa using hf
    have ht' : Tendsto a atTop (𝓝 z) := by
      apply tendsto_nhds.mpr
      intro U hu hz
      filter_upwards [ht.eventually (hu.eventually_mem hz)] with i hi
      exact hfa i U hu hi
    have hnz : ¬ touches x.val z := by
      intro hz
      have htx : Tendsto a atTop (𝓝 x.val) :=
        tendsto_nhds.mpr fun U hu hx ↦ ht'.eventually (hu.eventually_mem (hz U hu hx))
      exact hxa (ha (fun i ↦ (had i).1) (lift_subset (B := D) (fun _ h ↦ h.2) had htx))
    by_cases he : ∃ y ∈ D, touches z y
    · exact he
    push Not at he
    exact ⟨z, ⟨ha (fun i ↦ (had i).1) (lift_subset he had ht'), hnz⟩, fun _ _ h ↦ h⟩
  have hbc : B ⊆ C := fun y hy ↦ ⟨y,⟨hb y hy,hn y hy⟩,fun _ _ h ↦ h⟩
  obtain ⟨a,had,hta⟩ := closure_minimal hbc hc hx'
  exact had.2 hta

/-- Compactness of countable closures passes to the refinement. -/
theorem omegaBounded (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ∀ s : Set (CofiniteRefinement X), s.Countable → IsCompact (closure s) := by
  intro s hs
  have hc : IsCompact (val ⁻¹' closure (val '' s)) := by
    rw [isCompact_iff, image_preimage_eq _ val_surjective]
    exact h _ (hs.image _)
  exact hc.of_isClosed_subset isClosed_closure
    (closure_minimal (fun y hy ↦ subset_closure (mem_image_of_mem _ hy))
      (isClosed_closure.preimage continuous_val))

/-! ## Consequences of the continuous bijection to the original space -/

theorem reflectConnected (h : PreconnectedSpace (CofiniteRefinement X)) : PreconnectedSpace X :=
  preconnectedSpace_of_surjective val_surjective continuous_val

theorem reflectHyperconnected (h : PreirreducibleSpace (CofiniteRefinement X)) :
    PreirreducibleSpace X :=
  val_surjective.preirreducibleSpace continuous_val

theorem reflectSeparable (h : SeparableSpace (CofiniteRefinement X)) : SeparableSpace X :=
  val_surjective.denseRange.separableSpace continuous_val

theorem reflectHereditarilySeparable (h : HereditarilySeparableSpace (CofiniteRefinement X)) :
    HereditarilySeparableSpace X := by
  refine ⟨fun A ↦ ?_⟩
  let f : (val ⁻¹' A) → A := fun a ↦ ⟨a.val.val,a.property⟩
  have hs : Function.Surjective f := fun a ↦ ⟨⟨mk a.val,a.property⟩,rfl⟩
  have := h.out (val ⁻¹' A)
  exact hs.denseRange.separableSpace ((continuous_val.comp continuous_subtypeVal).subtype_mk _)

theorem reflectPseudocompact (h : PseudocompactSpace (CofiniteRefinement X)) :
    PseudocompactSpace X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨⟨a,ha⟩,⟨b,hb⟩⟩ := h.bddAbove_and_bddBelow_range
    ⟨f ∘ val, f.continuous.comp continuous_val⟩
  exact ⟨⟨a,forall_mem_range.mpr fun x ↦ ha ⟨mk x,rfl⟩⟩,
    ⟨b,forall_mem_range.mpr fun x ↦ hb ⟨mk x,rfl⟩⟩⟩

theorem reflectStronglyConnected (h : StronglyConnectedSpace (CofiniteRefinement X)) :
    StronglyConnectedSpace X :=
  ⟨fun f x y ↦ h.apply_eq_apply ⟨f ∘ val,f.continuous.comp continuous_val⟩ (mk x) (mk y)⟩

theorem reflectCcc (h : ∀ S : Set (Set (CofiniteRefinement X)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_of_continuous_surjective continuous_val val_surjective h

private theorem lift_disconnected {A : Set X} (ha : IsTotallyDisconnected A) :
    IsTotallyDisconnected (val ⁻¹' A) := by
  intro B hb hc x hx y hy
  have hs := ha (val '' B) (image_subset_iff.mpr hb) (hc.image _ continuous_val.continuousOn)
  exact val_injective (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem countableDispersion (h : HasCountableDispersionSet X) :
    HasCountableDispersionSet (CofiniteRefinement X) := by
  obtain ⟨D,hd,ht⟩ := h.exists_set
  exact ⟨val ⁻¹' D,hd.preimage val_injective,lift_disconnected ht⟩

theorem isolated (h : HasIsolatedPoint X) : HasIsolatedPoint (CofiniteRefinement X) := by
  obtain ⟨p,hp⟩ := h.exists_isOpen_singleton
  have he : ({mk p} : Set (CofiniteRefinement X)) = val ⁻¹' {p} := by
    ext x
    exact ⟨fun h ↦ congrArg val (show x = mk p from h), fun h ↦ val_injective h⟩
  exact ⟨mk p,he.symm ▸ hp.preimage continuous_val⟩

theorem scattered (h : ScatteredSpace X) : ScatteredSpace (CofiniteRefinement X) := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro A ha
  obtain ⟨_,⟨x,hx,rfl⟩,U,hu,hs⟩ := scatteredSpace_iff_exists_isolated.mp h _ (ha.image val)
  exact ⟨x,hx,val ⁻¹' U,continuous_val.continuousAt hu,fun y hy ↦
    val_injective (hs ⟨hy.1,mem_image_of_mem _ hy.2⟩)⟩

theorem finiteRank (h : FiniteCantorBendixsonRankSpace X) :
    FiniteCantorBendixsonRankSpace (CofiniteRefinement X) := by
  have aux (n : ℕ) : cbDerivedSetIter n (univ : Set (CofiniteRefinement X)) ⊆
      val ⁻¹' cbDerivedSetIter n univ := by
    induction n with
    | zero => exact subset_univ _
    | succ n ih =>
      rw [cbDerivedSetIter, cbDerivedSetIter]
      intro x hx
      refine ⟨ih hx.1, closure_mono ?_
        (image_closure_subset_closure_image continuous_val (mem_image_of_mem _ hx.2))⟩
      rintro _ ⟨y,hy,rfl⟩
      exact ⟨ih hy.1,fun he ↦ hy.2 (val_injective he)⟩
  obtain ⟨n,hn⟩ := h.exists_cbDerivedSetIter_eq_empty
  exact ⟨n,eq_empty_of_subset_empty (by simpa [hn] using aux n)⟩

omit [TopologicalSpace X] in
theorem subsingleton_iff : Subsingleton (CofiniteRefinement X) ↔ Subsingleton X :=
  equiv.subsingleton_congr

omit [TopologicalSpace X] in
theorem cardinalityC_iff :
    Cardinal.mk (CofiniteRefinement X) = Cardinal.continuum ↔
      Cardinal.mk X = Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

omit [TopologicalSpace X] in
theorem cardinalityLtC_iff :
    Cardinal.mk (CofiniteRefinement X) < Cardinal.continuum ↔
      Cardinal.mk X < Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

omit [TopologicalSpace X] in
theorem cardinalityLeC_iff :
    Cardinal.mk (CofiniteRefinement X) ≤ Cardinal.continuum ↔
      Cardinal.mk X ≤ Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

omit [TopologicalSpace X] in
theorem cardinalityLePowerC_iff :
    Cardinal.mk (CofiniteRefinement X) ≤ 2 ^ Cardinal.continuum ↔
      Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

/-- An injective sequence in the original space converges to exactly the same
points in the refinement. -/
theorem nontrivialConvergentSequence_iff :
    HasNontrivialConvergentSequence (CofiniteRefinement X) ↔ HasNontrivialConvergentSequence X := by
  constructor
  · intro h
    obtain ⟨f,x,hi,ht⟩ := h.out
    exact ⟨val ∘ f,x.val,val_injective.comp hi,continuous_val.continuousAt.tendsto.comp ht⟩
  intro h
  obtain ⟨f,x,hi,ht⟩ := h.out
  refine ⟨mk ∘ f,mk x,equiv.symm.injective.comp hi,lift_limit ht ?_⟩
  intro a
  rw [← Nat.cofinite_eq_atTop]
  exact hi.tendsto_cofinite (show {a}ᶜ ∈ (cofinite : Filter X) by simp)

theorem sequentiallyDiscrete (h : SequentiallyDiscreteSpace X) :
    SequentiallyDiscreteSpace (CofiniteRefinement X) :=
  ⟨fun f x ht ↦ (h.eventually_eq_of_tendsto (val ∘ f) x.val
    (continuous_val.continuousAt.tendsto.comp ht)).mono fun _ h ↦ val_injective h⟩

theorem uniqueSequentialLimits (h : UniqueSequentialLimitsSpace X) :
    UniqueSequentialLimitsSpace (CofiniteRefinement X) :=
  ⟨fun h₁ h₂ ↦ val_injective (h.eq_of_tendsto (continuous_val.continuousAt.tendsto.comp h₁)
    (continuous_val.continuousAt.tendsto.comp h₂))⟩

end TopologyByExample.CofiniteRefinement

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.SelectionCardinalResults
section _Consolidated_009

/-!
# Cardinal and selection theorem statements

These conjunctions collect the established cardinal bounds, covering
implications, image characterisations and critical cardinals in the form
used by their mathematical exposition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.CardinalCharacteristics

/-- The elementary bounds for the three cardinal characteristics. -/
theorem bounding_dominating_splitting_bounds :
    aleph 1 ≤ boundingNumber ∧ boundingNumber ≤ dominatingNumber ∧
      dominatingNumber ≤ continuum ∧ aleph 1 ≤ splittingNumber ∧
      splittingNumber ≤ continuum :=
  ⟨aleph_one_le_boundingNumber, boundingNumber_le_dominatingNumber,
    dominatingNumber_le_continuum, aleph_one_le_splittingNumber,
    splittingNumber_le_continuum⟩

end TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- Basic implications of the open-cover selection principles on Lindelöf spaces. -/
theorem basic_selection_implications {X : Type} [TopologicalSpace X] [LindelofSpace X] :
    (Rothberger X → Menger X) ∧ (Hurewicz X → Menger X) ∧
      (GerlitsNagy X → Rothberger X ∧ Hurewicz X) ∧
      (SOne (gammaCovers X) (gammaCovers X) → Hurewicz X) ∧
      (SOne (gammaCovers X) (openCovers X) → Menger X) :=
  ⟨Rothberger.menger, Hurewicz.menger, fun h ↦ ⟨h.rothberger, h.hurewicz⟩,
    hurewicz_of_sOne_gamma_gamma, menger_of_sOne_gamma_open⟩

/-- The two continuous-image characterisations on zero-dimensional Lindelöf spaces. -/
theorem continuous_image_characterisations {X : Type} [TopologicalSpace X]
    [ZeroDimensionalSpace X] [LindelofSpace X] :
    (Hurewicz X ↔ ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f)) ∧
      (Menger X ↔ ∀ f : X → ℕ → ℕ, Continuous f → ¬IsDominating (range f)) :=
  ⟨hurewicz_iff_continuous_images_bounded, menger_iff_continuous_images_not_dominating⟩

/-- The eight open-cover critical cardinals determined by b and d. -/
theorem bounding_dominating_critical_cardinals :
    criticalRealCardinal (fun S ↦ Hurewicz S) = boundingNumber ∧
      criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (gammaCovers S)) = boundingNumber ∧
      criticalRealCardinal (fun S ↦ Menger S) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (openCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (omegaCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SFinite (gammaCovers S) (omegaCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SFinite (omegaCovers S) (omegaCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ UFinite (openCovers S) (omegaCovers S)) = dominatingNumber :=
  ⟨nonHurewiczReal_eq_boundingNumber, critical_sOne_gamma_gamma,
    nonMengerReal_eq_dominatingNumber, critical_sOne_gamma_open,
    critical_sOne_gamma_omega, critical_sFinite_gamma_omega,
    critical_sFinite_omega_omega, critical_uFinite_open_omega⟩

/-- Small second-countable spaces satisfy the selection principles below their critical sizes. -/
theorem small_selection_bounds {X : Type} [TopologicalSpace X] [SecondCountableTopology X] :
    (#X < boundingNumber → Hurewicz X ∧ SOne (gammaCovers X) (gammaCovers X)) ∧
      (#X < dominatingNumber → Menger X ∧
        SOne (gammaCovers X) (omegaCovers X) ∧ SFinite (omegaCovers X) (omegaCovers X)) :=
  ⟨fun h ↦ ⟨hurewicz_of_cardinal_lt_boundingNumber h,
      sOne_gamma_gamma_of_cardinal_lt_boundingNumber h⟩,
    fun h ↦ ⟨menger_of_cardinal_lt_dominatingNumber h,
      sOne_gamma_omega_of_cardinal_lt_dominatingNumber h,
      sFinite_omega_omega_of_cardinal_lt_dominatingNumber h⟩⟩

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.SigmaVectors
section _Consolidated_010

/-!
# Countably supported vectors in a product of real lines

The Σ-product is a real topological vector space. With uncountably many coordinates
its closed unit cube is countably compact but noncompact, obstructing Dieudonné completeness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PointGames

variable {Γ : Type*}

/-- Countably supported functions form a real linear subspace. -/
theorem sigma_vector : RealVectorTopologySpace (sigmaGroup Γ) := by
  let M : Submodule ℝ (Γ → ℝ) :=
    ⟨(sigmaGroup Γ).toAddSubmonoid, fun c x hx ↦ by
      have hs : {i | x i ≠ 0}.Countable := hx
      change {i | (c • x) i ≠ 0}.Countable
      apply hs.mono
      intro i hi
      exact fun hx ↦ hi (by simp [hx])⟩
  change RealVectorTopologySpace M
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- Vectors with coordinates in the closed unit interval. -/
def sigmaCube (Γ : Type*) : Set (sigmaGroup Γ) :=
  {x | ∀ i, x.val i ∈ Icc (0 : ℝ) 1}

private theorem compact_limit : IsCountablyCompact (sigmaCube Γ) := by
  classical
  apply isCountablyCompact_iff_seq_clusterPt.mpr
  intro x hx
  let J := ⋃ n : ℕ, {i | (x n).val i ≠ 0}
  have hJ : J.Countable := countable_iUnion fun n ↦ (x n).property
  let A (i : Γ) := if i ∈ J then Icc (0 : ℝ) 1 else {0}
  let K := {y : Γ → ℝ | ∀ i, y i ∈ A i}
  have hc : IsCompact K := isCompact_pi_infinite (s := A) fun i ↦ by
    unfold A
    split
    · exact isCompact_Icc
    exact isCompact_singleton
  have hr : K ⊆ range (Subtype.val : sigmaGroup Γ → Γ → ℝ) := by
    intro y hy
    refine ⟨⟨y, ?_⟩, rfl⟩
    change {i | y i ≠ 0}.Countable
    refine hJ.mono fun i hi ↦ by_contra fun hn ↦ hi ?_
    simpa [A, hn] using hy i
  have hv := IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hc hr
  have hseq : ∀ᶠ n in atTop, (x n).val ∈ K := by
    filter_upwards [hx] with n hn i
    by_cases h : i ∈ J
    · simpa [A, h] using hn i
    have he : (x n).val i = 0 :=
      by_contra fun he ↦ h (mem_iUnion.mpr ⟨n, he⟩)
    simp [A, h, he]
  obtain ⟨y, hy, hcl⟩ := isCountablyCompact_iff_seq_clusterPt.mp hv.isCountablyCompact x hseq
  refine ⟨y, fun i ↦ ?_, hcl⟩
  have hm : y.val i ∈ A i := hy i
  by_cases h : i ∈ J
  · simpa [A, h] using hm
  have he : y.val i = 0 := by simpa [A, h] using hm
  simp [he]

/-- With uncountably many indices, the closed cube is countably compact but noncompact. -/
theorem sigma_cube_properties [Uncountable Γ] :
    IsClosed (sigmaCube Γ) ∧ IsCountablyCompact (sigmaCube Γ) ∧ ¬ IsCompact (sigmaCube Γ) := by
  classical
  have hev (i : Γ) : Continuous (fun x : sigmaGroup Γ ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  refine ⟨?_, compact_limit, ?_⟩
  · rw [sigmaCube, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_Icc.preimage (hev i)
  intro hc
  let U (i : Γ) := {x : sigmaGroup Γ | x.val i < 1}
  have hcov : sigmaCube Γ ⊆ ⋃ i, U i := by
    intro x _
    apply mem_iUnion.mpr
    by_contra! hn
    have hs : {i | x.val i ≠ 0}.Countable := x.property
    apply Set.not_countable_univ (α := Γ)
    apply hs.mono
    intro i _
    exact fun e ↦ hn i (show x.val i < 1 by simp [e])
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover U (fun i ↦ isOpen_lt (hev i) continuous_const) hcov
  let x : sigmaGroup Γ :=
    ⟨fun i ↦ if i ∈ s then 1 else 0, show {i | (if i ∈ s then (1 : ℝ) else 0) ≠ 0}.Countable from
      s.finite_toSet.countable.mono fun i hi ↦
        by_contra fun hn ↦ hi (ite_eq_right hn)⟩
  have hx : x ∈ sigmaCube Γ := by
    intro i
    by_cases h : i ∈ s <;> simp [x, h]
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hs hx)
  simp [x, U, hi] at he

/-- An uncountable Σ-product of real lines is not Dieudonné complete. -/
theorem sigma_not_dieudonne [Uncountable Γ] : ¬ DieudonneCompleteSpace (sigmaGroup Γ) := by
  intro h
  obtain ⟨hc, hcc, hn⟩ := sigma_cube_properties (Γ := Γ)
  have := DieudonneCompleteSpace.of_closedEmbedding hc.isClosedEmbedding_subtypeVal
  have := isCountablyCompact_iff_countablyCompactSpace.mp hcc
  exact hn (isCompact_iff_compactSpace.mpr SatV2.compactSpace_of_countablyCompact_dieudonneComplete)

end TopologyByExample.PointGames

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.SpecialAronszajnCountablyParacompact
section _Consolidated_011

/-!
# Under `♢`, special Aronszajn trees are not countably paracompact

A *special* `ω₁`-tree is one that is a countable union of antichains. With the tree topology (a
node with predecessors has the intervals `(s, t]`, `s < t`, as a neighbourhood base), Watson showed
that if `♢_S` holds for every stationary `S ⊆ ω₁`, then no special Aronszajn tree is countably
paracompact. We prove this from `♢_S` for functions (`TopologyByExample.SpecialAronszajn.DiamondOn`)
for every stationary `S`; this follows from Fleissner's `♢` for stationary systems at `ℵ₁`, by
applying it to the constant system with value `S`.

The proof. Colour each node by the first antichain containing it. Choosing one node `τ α` on each
limit level `α`, some colour occurs on a stationary set `S` of levels, so `D = τ[S]` is an
antichain, and every subset of an antichain is closed. Fix a function `g : S → ℕ`, to be chosen.
The closed sets `Fₖ = τ[{α ∈ S | k ≤ g α}]` decrease to the empty set; if the tree were countably
paracompact there would be decreasing open sets `Gₖ ⊇ Fₖ` with `⋂ cl Gₖ = ∅`. For `α ∈ S` choose
`m α` with `τ α ∉ cl G (m α)` and `s α < τ α` with `(s α, τ α] ⊆ G (g α) \ cl G (m α)`; then the
intervals of `α` and `β` are disjoint whenever `m β ≤ g α`. The value `g α` is chosen from the
`♢`-guess of `(s β, m β)` for `β < α`: the least `k` such that for every `h < α` some `β < α` in
`S` with `m β ≤ k` has a node of height above `h` in its interval and below `τ α`. Where the guess
is right this value would make the intervals of `α` and some `β` meet, so no such `k` exists there;
but pressing down on the stationary set of right guesses, fixing the height of `s α` and the value
of `m α`, and going to a closure point of a suitable function gives a stage where `m α` itself is
such a `k`.

## Main statements

* `TopologyByExample.SpecialAronszajn.not_countablyParacompactSpace_of_diamondOn`: the theorem for
  trees with heights in a regular order of cofinality `ℵ₁`.
* `TopologyByExample.SpecialAronszajn.diamondOn_of_diamondStat`: `♢` for stationary systems at `ℵ₁`
  gives `♢_S` for functions for every stationary `S`.
* `TopologyByExample.SpecialAronszajn.not_countablyParacompactSpace_of_diamondStat`: the theorem for
  trees with heights in `OmegaOne`, under `♢` for stationary systems.

## References

* W. S. Watson, *Separation in countably paracompact spaces*, Trans. Amer. Math. Soc. 290 (1985),
  as reported in Watson's chapter of *Open Problems in Topology* (1990), Problem 27; the proof here
  is written independently of the paper.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Order
open scoped Ordinal

namespace TopologyByExample.SpecialAronszajn

variable {W : Type} [LinearOrder W] [WellFoundedLT W]

/-- `♢_S` for functions: a sequence of guesses `γ α : Iio α → W` such that every function
`f : W → W` is guessed correctly below `α` for stationarily many `α ∈ S`. -/
def DiamondOn (S : Set W) : Prop :=
  ∃ γ : (α : W) → Iio α → W, ∀ f : W → W,
    IsStationary {α | α ∈ S ∧ ∀ β : Iio α, f β = γ α β}

/-- Every subset of an antichain is closed in the tree topology. -/
private theorem isClosed_of_subset_antichain {T : Type} [PartialOrder T] [TopologicalSpace T]
    (htop : ∀ U : Set T, IsOpen U ↔
      ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x : T | s < x ∧ x ≤ t} ⊆ U)
    {A B : Set T} (hA : ∀ x ∈ A, ∀ y ∈ A, x ≤ y → x = y) (hB : B ⊆ A) : IsClosed B := by
  rw [← isOpen_compl_iff, htop]
  intro t ht
  by_cases hp : ∃ s, s < t
  · right
    by_cases hb : ∃ b ∈ B, b < t
    · obtain ⟨b, hbB, hbt⟩ := hb
      exact ⟨b, hbt, fun x hx hxB ↦ hx.1.ne (hA b (hB hbB) x (hB hxB) hx.1.le)⟩
    · obtain ⟨s, hs⟩ := hp
      refine ⟨s, hs, fun x hx hxB ↦ ?_⟩
      rcases hx.2.lt_or_eq with h | rfl
      · exact hb ⟨x, hxB, h⟩
      · exact ht hxB
  · left
    exact fun s hs ↦ hp ⟨s, hs⟩

omit [WellFoundedLT W] in
/-- In an order of cofinality `ℵ₁`, every countable set has a strict upper bound. -/
private theorem exists_gt_of_countable [NoMaxOrder W] (hcof : Order.cof W = ℵ₁) {Z : Set W}
    (hZ : Z.Countable) : ∃ b, ∀ z ∈ Z, z < b := by
  by_contra! h
  have hc : IsCofinal Z := fun a ↦ by
    obtain ⟨b, hb⟩ := exists_gt a
    obtain ⟨z, hz, hbz⟩ := h b
    exact ⟨z, hz, hb.le.trans hbz⟩
  have h1 := Order.cof_le hc
  rw [hcof] at h1
  exact (h1.trans (le_aleph0_iff_set_countable.2 hZ)).not_gt aleph0_lt_aleph_one

/-- **Watson's theorem**, for trees with heights in a regular order `W` of cofinality `ℵ₁`: if
`♢_S` holds for functions for every stationary `S ⊆ W`, then a special tree of height `W` with
countable nonempty levels is not countably paracompact in the tree topology. -/
theorem not_countablyParacompactSpace_of_diamondOn [IsRegularCardinalOrder W] [NoMaxOrder W]
    (hcof : Order.cof W = ℵ₁) {T : Type} [PartialOrder T] [TopologicalSpace T] (ht : T → W)
    (hmono : ∀ s t : T, s < t → ht s < ht t)
    (hpred : ∀ (t : T) (β : W), β < ht t → ∃ s < t, ht s = β)
    (hlin : ∀ t a b : T, a < t → b < t → a ≤ b ∨ b ≤ a)
    (hlev : ∀ α : W, (ht ⁻¹' {α}).Countable ∧ (ht ⁻¹' {α}).Nonempty)
    (hspec : ∃ A : ℕ → Set T, (⋃ n, A n = Set.univ) ∧ ∀ n, ∀ x ∈ A n, ∀ y ∈ A n, x ≤ y → x = y)
    (htop : ∀ U : Set T, IsOpen U ↔
      ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x : T | s < x ∧ x ≤ t} ⊆ U)
    (hdiam : ∀ S : Set W, IsStationary S → DiamondOn S) :
    ¬ TopologyByExample.CountablyParacompactSpace T := by
  classical
  intro hCP
  have hcf : Order.cof W ≠ ℵ₀ := by rw [hcof]; exact aleph0_lt_aleph_one.ne'
  have hle : ∀ {a b : T}, a ≤ b → ht a ≤ ht b := fun h ↦ by
    rcases h.lt_or_eq with h | rfl
    · exact (hmono _ _ h).le
    · exact le_rfl
  obtain ⟨A, hAU, hA⟩ := hspec
  have hcov : ∀ t : T, ∃ n, t ∈ A n := fun t ↦ mem_iUnion.1 (hAU.symm ▸ mem_univ t)
  let col : T → ℕ := fun t ↦ Nat.find (hcov t)
  have hcolA : ∀ t, t ∈ A (col t) := fun t ↦ Nat.find_spec (hcov t)
  choose τ hτ using fun α ↦ (hlev α).2
  have hτ' : ∀ α, ht (τ α) = α := hτ
  have hτinj : ∀ {α β : W}, τ α = τ β → α = β := fun {α β} h ↦ by rw [← hτ' α, h, hτ']
  -- the club of limit stages
  have hWne : Nonempty W := by
    have h1 := Order.cof_le_cardinalMk (α := W)
    rw [hcof] at h1
    exact Cardinal.mk_ne_zero_iff.1 (aleph_pos 1 |>.trans_le h1).ne'
  obtain ⟨w₀⟩ := hWne
  have : Nonempty W := ⟨w₀⟩
  choose nx hnx using fun b : W ↦ exists_gt b
  let L : Set W := {a | ∀ b < a, a ∈ Ioi (nx b)} ∩ Ioi w₀
  have hL : IsClub L := (IsClub.diag hcf fun b ↦ isClub_Ioi (nx b)).inter hcf (isClub_Ioi w₀)
  obtain ⟨n, hn⟩ : ∃ n, IsStationary (L ∩ {α | col (τ α) = n}) := by
    have hLs := hL.isStationary hcf
    have : L = ⋃ n, (L ∩ {α | col (τ α) = n}) := by ext; simp
    rw [this] at hLs
    exact (isStationary_iUnion_iff_of_countable hcf).1 hLs
  set S := L ∩ {α | col (τ α) = n} with hSdef
  have hSA : ∀ α ∈ S, τ α ∈ A n := fun α hα ↦ hα.2 ▸ hcolA (τ α)
  -- encoding pairs as stages
  have hTN : #(T × ℕ) ≤ #W := by
    have hW : ℵ₀ ≤ #W := by
      have h1 := Order.cof_le_cardinalMk (α := W)
      rw [hcof] at h1
      exact aleph0_lt_aleph_one.le.trans h1
    have h1 : #T ≤ #W * ℵ₀ := mk_le_mk_mul_of_mk_preimage_le ht fun α ↦
      le_aleph0_iff_set_countable.2 (hlev α).1
    rw [mul_aleph0_eq hW] at h1
    calc #(T × ℕ) = #T * ℵ₀ := by simp
      _ ≤ #W * ℵ₀ := mul_le_mul_left h1 _
      _ = #W := mul_aleph0_eq hW
  obtain ⟨code⟩ := (Cardinal.le_def _ _).1 hTN
  have hTne : Nonempty (T × ℕ) := ⟨(τ w₀, 0)⟩
  let dec : W → T × ℕ := Function.invFun code
  have hdec : ∀ p, dec (code p) = p := Function.leftInverse_invFun code.injective
  obtain ⟨γ, hγ⟩ := hdiam S hn
  -- the guessed data and the choice of `g`
  let gs : W → W → T := fun α β ↦ if h : β < α then (dec (γ α ⟨β, h⟩)).1 else τ β
  let gm : W → W → ℕ := fun α β ↦ if h : β < α then (dec (γ α ⟨β, h⟩)).2 else 0
  let Reach : (W → T) → (W → ℕ) → W → ℕ → Prop := fun σ μ α k ↦
    ∀ h < α, ∃ β < α, β ∈ S ∧ μ β ≤ k ∧ ∃ x, σ β < x ∧ x ≤ τ β ∧ x < τ α ∧ h < ht x
  have hReach : ∀ σ σ' : W → T, ∀ μ μ' : W → ℕ, ∀ α k,
      (∀ β < α, σ β = σ' β ∧ μ β = μ' β) → Reach σ μ α k → Reach σ' μ' α k := by
    intro σ σ' μ μ' α k H hR h hh
    obtain ⟨β, hβ, hS, hμ, x, hx⟩ := hR h hh
    obtain ⟨e1, e2⟩ := H β hβ
    rw [e1] at hx
    rw [e2] at hμ
    exact ⟨β, hβ, hS, hμ, x, hx⟩
  let g : W → ℕ := fun α ↦ if hk : ∃ k, Reach (gs α) (gm α) α k then Nat.find hk else 0
  -- the closed sets
  let F : ℕ → Set T := fun k ↦ τ '' {α | α ∈ S ∧ k ≤ g α}
  have hFc : ∀ k, IsClosed (F k) := fun k ↦ isClosed_of_subset_antichain htop (hA n)
    (by rintro _ ⟨α, hα, rfl⟩; exact hSA α hα.1)
  have hFa : Antitone F := fun a b hab ↦ image_mono fun α hα ↦ ⟨hα.1, hab.trans hα.2⟩
  have hF : ⋂ k, F k = ∅ := eq_empty_of_forall_notMem fun y hy ↦ by
    obtain ⟨α, -, rfl⟩ := mem_iInter.1 hy 0
    obtain ⟨α', hα', hαα⟩ := mem_iInter.1 hy (g α + 1)
    obtain rfl := hτinj hαα
    exact Nat.not_succ_le_self _ hα'.2
  obtain ⟨G, hGo, hFG, hGa, hG⟩ := hCP.exists_open_iInter_closure_eq_empty hFc hFa hF
  -- the data `s`, `m`
  have hdata : ∀ α, ∃ p : T × ℕ, α ∈ S → p.1 < τ α ∧
      {x | p.1 < x ∧ x ≤ τ α} ⊆ G (g α) ∩ (closure (G p.2))ᶜ := by
    intro α
    by_cases hα : α ∈ S
    · have hmem : τ α ∈ G (g α) := hFG _ ⟨α, ⟨hα, le_rfl⟩, rfl⟩
      obtain ⟨k, hk⟩ : ∃ k, τ α ∉ closure (G k) := by
        by_contra! h
        exact (eq_empty_iff_forall_notMem.1 hG) (τ α) (mem_iInter.2 h)
      have hVo : IsOpen (G (g α) ∩ (closure (G k))ᶜ) :=
        (hGo _).inter isClosed_closure.isOpen_compl
      obtain ⟨s₀, hs₀, -⟩ := hpred (τ α) w₀ (by rw [hτ']; exact hα.1.2)
      obtain ⟨s, hs, hsU⟩ := ((htop _).1 hVo (τ α) ⟨hmem, hk⟩).resolve_left
        fun h ↦ h s₀ hs₀
      exact ⟨(s, k), fun _ ↦ ⟨hs, hsU⟩⟩
    · exact ⟨(τ α, 0), fun h ↦ (hα h).elim⟩
  choose p hp using hdata
  let s : W → T := fun α ↦ (p α).1
  let m : W → ℕ := fun α ↦ (p α).2
  have hP : ∀ α ∈ S, ∀ β ∈ S, m β ≤ g α → ∀ x, s α < x → x ≤ τ α → s β < x → x ≤ τ β →
      False := by
    intro α hα β hβ hmg x h1 h2 h3 h4
    have hxα := ((hp α hα).2 ⟨h1, h2⟩).1
    have hxβ := ((hp β hβ).2 ⟨h3, h4⟩).2
    exact hxβ (subset_closure (hGa hmg hxα))
  -- the stationary set of right guesses
  let fcode : W → W := fun β ↦ code (p β)
  let R : Set W := {α | α ∈ S ∧ ∀ β : Iio α, fcode β = γ α β}
  have hR : IsStationary R := hγ fcode
  have hRdata : ∀ α ∈ R, ∀ β < α, gs α β = s β ∧ gm α β = m β := by
    intro α hα β hβ
    have h := hα.2 ⟨β, hβ⟩
    have h' : dec (γ α ⟨β, hβ⟩) = p β := by rw [← h]; exact hdec _
    simp only [gs, gm, hβ, ↓reduceDIte, h', s, m, and_self]
  -- (A): at a right guess no `k` reaches up
  have hA' : ∀ α ∈ R, ∀ k, ¬ Reach s m α k := by
    intro α hα k hk
    have hk' : ∃ k, Reach (gs α) (gm α) α k :=
      ⟨k, hReach s _ m _ α k (fun β hβ ↦ ⟨(hRdata α hα β hβ).1.symm,
        (hRdata α hα β hβ).2.symm⟩) hk⟩
    have hg : g α = Nat.find hk' := by simp only [g, hk', ↓reduceDIte]
    have hRg : Reach s m α (g α) := hReach _ _ _ _ α _ (fun β hβ ↦ hRdata α hα β hβ)
      (hg ▸ Nat.find_spec hk')
    have hsα := (hp α hα.1).1
    obtain ⟨β, -, hβS, hmβ, x, h1, h2, h3, h4⟩ :=
      hRg (ht (s α)) ((hmono _ _ hsα).trans_eq (hτ' α))
    have hsx : s α < x := by
      rcases hlin (τ α) (s α) x hsα h3 with h | h
      · exact h.lt_of_ne fun e ↦ (e ▸ h4).false
      · exact absurd (hle h) h4.not_ge
    exact hP α hα.1 β hβS hmβ x hsx h3.le h1 h2
  -- (B): pressing down
  have hρ : ∀ α ∈ R, ht (s α) < α := fun α hα ↦
    (hmono _ _ (hp α hα.1).1).trans_eq (hτ' α)
  obtain ⟨β₀, hR1⟩ := exists_isStationary_preimage_singleton hcf hR hρ
  obtain ⟨m₀, hR2⟩ : ∃ m₀, IsStationary ((R ∩ (fun α ↦ ht (s α)) ⁻¹' {β₀}) ∩ m ⁻¹' {m₀}) := by
    have : R ∩ (fun α ↦ ht (s α)) ⁻¹' {β₀} =
        ⋃ k, ((R ∩ (fun α ↦ ht (s α)) ⁻¹' {β₀}) ∩ m ⁻¹' {k}) := by ext; simp
    rw [this] at hR1
    exact (isStationary_iUnion_iff_of_countable hcf).1 hR1
  set R2 := (R ∩ (fun α ↦ ht (s α)) ⁻¹' {β₀}) ∩ m ⁻¹' {m₀} with hR2def
  let N : T → Set W := fun x ↦ {β | β ∈ R2 ∧ x ≤ τ β}
  have hζ : ∀ x, ∃ z : W, ((N x).Countable → ∀ β ∈ N x, β < z) ∧
      (¬ (N x).Countable → ∃ β ∈ N x, β < z) := by
    intro x
    by_cases hc : (N x).Countable
    · obtain ⟨z, hz⟩ := exists_gt_of_countable hcof hc
      exact ⟨z, fun _ ↦ hz, fun h ↦ (h hc).elim⟩
    · obtain ⟨β, hβ⟩ : (N x).Nonempty :=
        Set.ne_empty_iff_nonempty.1 fun h ↦ hc (by rw [h]; exact Set.countable_empty)
      exact ⟨nx β, fun h ↦ (hc h).elim, fun _ ↦ ⟨β, hβ, hnx β⟩⟩
  choose ζ hζ using hζ
  have hZ : ∀ h : W, ∃ z, ∀ x, ht x = h → ζ x < z := fun h ↦ by
    obtain ⟨z, hz⟩ := exists_gt_of_countable hcof ((hlev h).1.image ζ)
    exact ⟨z, fun x hx ↦ hz _ ⟨x, hx, rfl⟩⟩
  choose Z hZ using hZ
  have hC : IsClub {a : W | ∀ b < a, a ∈ Ioi (Z b)} := IsClub.diag hcf fun b ↦ isClub_Ioi (Z b)
  obtain ⟨α, hαR2, hαC⟩ := hR2 hC
  have hαR : α ∈ R := hαR2.1.1
  have hαS : α ∈ S := hαR.1
  have hβ₀ : β₀ < α := by
    have : ht (s α) = β₀ := hαR2.1.2
    rw [← this]; exact hρ α hαR
  refine hA' α hαR m₀ fun h hh ↦ ?_
  have hmax : max h β₀ < α := max_lt hh hβ₀
  set h' := nx (max h β₀)
  have hh' : h' < α := hαS.1.1 _ hmax
  have hhh' : h < h' := (le_max_left _ _).trans_lt (hnx _)
  have hβ₀h' : β₀ < h' := (le_max_right _ _).trans_lt (hnx _)
  obtain ⟨x, hxα, hxh⟩ := hpred (τ α) h' (by rw [hτ']; exact hh')
  have hαN : α ∈ N x := ⟨hαR2, hxα.le⟩
  have hζZ : ζ x < Z h' := hZ h' x hxh
  have hZα : Z h' < α := hαC h' hh'
  by_cases hc : (N x).Countable
  · exact absurd ((hζ x).1 hc α hαN) (hζZ.trans hZα).not_gt
  obtain ⟨β, ⟨hβR2, hxβ⟩, hβz⟩ := (hζ x).2 hc
  have hβα : β < α := hβz.trans (hζZ.trans hZα)
  have hβS : β ∈ S := hβR2.1.1.1
  have hsβ : ht (s β) = β₀ := hβR2.1.2
  have hmβ : m β = m₀ := hβR2.2
  have hsβτ := (hp β hβS).1
  have hsx : s β < x := by
    rcases hxβ.lt_or_eq with hlt | heq
    · rcases hlin (τ β) (s β) x hsβτ hlt with h1 | h1
      · exact h1.lt_of_ne fun e ↦ by rw [← e, hsβ] at hxh; exact hβ₀h'.ne hxh
      · exact absurd (hle h1) (by rw [hsβ, hxh]; exact hβ₀h'.not_ge)
    · exact heq ▸ hsβτ
  exact ⟨β, hβα, hβS, hmβ.le, x, hsx, hxβ, hxα, hxh ▸ hhh'⟩

section AlephOne

open OrdinalCombinatorics

/-- The stages of `ℵ₁`, the index type of `♢` for stationary systems at `ℵ₁`. -/
abbrev Stage := (ℵ₁ : Cardinal.{0}).ord.ToType

private instance : IsRegularCardinalOrder Stage :=
  ⟨by rw [Ordinal.type_toType, Ordinal.cof_toType, isRegular_aleph_one.cof_ord]⟩

private instance : NoMaxOrder Stage := by
  have hlim : Order.IsSuccLimit (ℵ₁ : Cardinal.{0}).ord :=
    Cardinal.isSuccLimit_ord aleph0_lt_aleph_one.le
  refine ⟨fun a ↦ ?_⟩
  let o : Ordinal.{0} := (Ordinal.ToType.mk.symm a : Ordinal.{0})
  have ho : o < (ℵ₁ : Cardinal.{0}).ord := (Ordinal.ToType.mk.symm a).property
  refine ⟨Ordinal.ToType.mk ⟨Order.succ o, hlim.succ_lt ho⟩, ?_⟩
  rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
  exact Subtype.mk_lt_mk.2 (Order.lt_succ o)

private theorem cof_stage : Order.cof Stage = ℵ₁ := by
  rw [Ordinal.cof_toType, isRegular_aleph_one.cof_ord]

/-- `♢` for stationary systems at `ℵ₁` gives `♢_S` for functions for every stationary `S`: apply
it to the constant system with value `S`. -/
theorem diamondOn_of_diamondStat (h : DiamondForStationarySystemsAt (ℵ₁ : Cardinal.{0}))
    (S : Set Stage) (hS : IsStationary S) : DiamondOn S := by
  obtain ⟨g, hg⟩ := h (fun _ ↦ S) ⟨fun _ ↦ hS, fun _ _ _ _ ↦ Iff.rfl⟩
  exact ⟨g, hg⟩

/-- The order isomorphism between `OmegaOne` and the stages of `ℵ₁`. -/
private def omegaOneIso : OmegaOne ≃o Stage :=
  OmegaOne.mk.symm.trans <|
    ({ toFun := fun x ↦ ⟨x.val, by simp [Cardinal.ord_aleph]⟩
       invFun := fun x ↦ ⟨x.val, by simpa [Cardinal.ord_aleph] using x.property⟩
       left_inv := fun _ ↦ rfl
       right_inv := fun _ ↦ rfl
       map_rel_iff' := Iff.rfl } :
      Iio (ω₁ : Ordinal.{0}) ≃o Iio (ℵ₁ : Cardinal.{0}).ord).trans Ordinal.ToType.mk

/-- **Watson's theorem.** Under `♢` for stationary systems, a special `ω₁`-tree with countable
nonempty levels (heights in `OmegaOne`) is not countably paracompact in the tree topology. -/
theorem not_countablyParacompactSpace_of_diamondStat (h : DiamondForStationarySystems)
    {T : Type} [PartialOrder T] [TopologicalSpace T] (ht : T → OmegaOne)
    (hmono : ∀ s t : T, s < t → ht s < ht t)
    (hpred : ∀ (t : T) (β : OmegaOne), β < ht t → ∃ s < t, ht s = β)
    (hlin : ∀ t a b : T, a < t → b < t → a ≤ b ∨ b ≤ a)
    (hlev : ∀ α : OmegaOne, (ht ⁻¹' {α}).Countable ∧ (ht ⁻¹' {α}).Nonempty)
    (hspec : ∃ A : ℕ → Set T, (⋃ n, A n = Set.univ) ∧ ∀ n, ∀ x ∈ A n, ∀ y ∈ A n, x ≤ y → x = y)
    (htop : ∀ U : Set T, IsOpen U ↔
      ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x : T | s < x ∧ x ≤ t} ⊆ U) :
    ¬ TopologyByExample.CountablyParacompactSpace T := by
  let e := omegaOneIso
  have hpre : ∀ α : Stage, (e ∘ ht) ⁻¹' {α} = ht ⁻¹' {e.symm α} := fun α ↦ by
    ext t; simp [e, OrderIso.eq_symm_apply]
  refine not_countablyParacompactSpace_of_diamondOn cof_stage (e ∘ ht)
    (fun s t hst ↦ e.strictMono (hmono s t hst)) (fun t β hβ ↦ ?_) hlin
    (fun α ↦ hpre α ▸ hlev (e.symm α)) hspec htop
    (diamondOn_of_diamondStat (h _ aleph0_lt_aleph_one isRegular_aleph_one))
  obtain ⟨s, hs, hsβ⟩ := hpred t (e.symm β) (by
    rw [← e.lt_iff_lt, OrderIso.apply_symm_apply]; exact hβ)
  exact ⟨s, hs, by simp [hsβ]⟩

end AlephOne

end TopologyByExample.SpecialAronszajn

end

end _Consolidated_011
