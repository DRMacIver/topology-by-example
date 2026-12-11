/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactCompletelyNormalFrontier
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import all TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN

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

namespace TopologyByExample.OpenProblems.Conditional.OtherProperties

open FrontierMined CompactHausdorff Forcing

/-- The same two hypotheses give opposite answers to each of 1342, 1343 and 4870.
The model certificate concerns the hypotheses, with the negative side relative to a
ground model carrying a supercompact cardinal. -/
theorem sequenceClosureSplit :
    (OrdinalCombinatorics.Diamond →
      ChZfcBoundary04CountTightAndNotSeqCompact ∧ ChZfcBoundary05NotSeqCompactAndT5 ∧
      OtherPropsFrontier17T5AndCompactAndNotSeqCompact) ∧
    ((SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) →
      ¬ ChZfcBoundary04CountTightAndNotSeqCompact ∧ ¬ ChZfcBoundary05NotSeqCompactAndT5 ∧
      ¬ OtherPropsFrontier17T5AndCompactAndNotSeqCompact) := by
  constructor
  · intro h
    exact ⟨⟨Fedorchuk.Space h, inferInstance, inferInstance, inferInstance,
      Fedorchuk.countablyTightSpace h, Fedorchuk.not_seqCompactSpace h⟩,
      op1343_of_diamond h, op4870_iff_1343.mpr (op1343_of_diamond h)⟩
  · rintro ⟨hp, ht, ho⟩
    have hn : ¬ ChZfcBoundary05NotSeqCompactAndT5 := by
      rintro ⟨X, _, _, _, hs, _⟩
      exact hs (seqCompact_of_pfa_tower_coloring hp ht ho)
    refine ⟨?_, hn, mt op4870_iff_1343.mp hn⟩
    rintro ⟨X, _, _, _, _, hs⟩
    exact hs (seqCompact_of_pfa_tower_tight hp ht)

end TopologyByExample.OpenProblems.Conditional.OtherProperties
