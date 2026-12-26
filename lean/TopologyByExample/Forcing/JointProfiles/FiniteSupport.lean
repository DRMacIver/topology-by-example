/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Bounding
public import TopologyByExample.Forcing.CoherentTree.Martin
public import TopologyByExample.Forcing.HechlerIteration.Poset
public import TopologyByExample.Forcing.HechlerSouslin.Trees
public import TopologyByExample.Forcing.RandomEscape.Extension
public import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.CanjarIteration.Model
import TopologyByExample.Forcing.CoherentTree.Models
import TopologyByExample.Forcing.FSRandom.Model
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.AllLargePower
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.CanjarIteration.Model
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Model
import all TopologyByExample.Forcing.HechlerSouslin.Model

/-!
# Finite-support iterations with their profiles

The finite-support iterations of length `ω₂` of random forcing, of Hechler forcing and of the
forcing notions which make `𝔰` large and keep `𝔟` small give models of `𝔠 = ℵ₂`. The theorems give
the ground model, the presentation of the iteration, the generic filter and the final model
together, so that further principles which hold in such extensions can be added to the profile.
For the models of a form of Martin's axiom they give the model of that axiom.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. The proofs about the iteration of random forcing are adapted from files written
by Gemini (Google's AI model) and Codex (OpenAI's AI model) under the same direction.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- A small ccc extension of a model of CH in which CH fails satisfies `𝔠 = ℵ₂`. -/
theorem continuumEqAleph2In_of_ccc {M : CTM.{u}} (hCH : CHIn M.carrier)
    {P : ForcingPoset M.carrier} (hccc : HasCCC M.carrier P)
    (hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (h : ¬ CHIn (M.extend P hG).carrier) :
    ContinuumEqAleph2In (M.extend P hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem h,
    (ccc_aleph2In_eq M P hccc hG).symm ▸
      b3_ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
        (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hP hG⟩

/-! ### Random forcing -/

/-- **The finite-support iteration of random forcing, with the profile.** The model `N` is obtained
by a last step from the extension of `M` by the iteration `b`. -/
theorem exists_fsRandom_tree (power : Bool) :
    ∃ (M : CTM.{u}) (b : RandomEscape.Book M) (i : ZFSet.{u}) (_ : RandomEscape.Bits b i)
      (G : Set ZFSet.{u}) (hG : IsGeneric (b.poset (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier power ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power true false true true true false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hst, hgd⟩ := exists_fsRandomBook_of_ch M hCH
  obtain ⟨e, he, hef, hw⟩ := exists_fsRandomEnumBook hb hbf hst
  obtain ⟨i, hi, hif, his⟩ := exists_fsRndBitIdx he hef hw
  let b' : RandomEscape.Book M := ⟨b, e, hb, hbf, he, hef, hw, hgd⟩
  have hκ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have hd := fsRandom_not_dominatingNumberEqAleph1In M hb hbf hef hw hgd hi hif his hG
  have hbd := fsRandom_boundingNumberEqAleph1In M hCH hb hbf he hw hG
  have hc := continuumEqAleph2In_of_ccc hCH hccc hasInjectionIn_fsDomain_aleph2 hG
    fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  obtain ⟨N, hN, h⟩ := hM.exists_withTree_of_ccc hccc hasInjectionIn_fsDomain_aleph2 hG hc
    (fun _ hT hTS ↦ fsRandom_preserves_binarySouslinTree M hb hbf hst hκ hG hT hTS)
    (.of_large (iff_of_true rfl (fsRandom_splittingNumberEqAleph1In M hCH hb hbf he hw hG))
      (iff_of_false Bool.false_ne_true (not_not_intro hbd))
      (iff_of_true rfl
        (fsRandom_not_meagreCoveringEqAleph1In M hb hbf hef hw hgd hi hif his hG))
      (iff_of_true rfl
        (fsRandom_not_meagreUniformityEqAleph1In M hb hbf hef hw hgd hi hif his hG)) hd
      (not_borelIn_of_boundingNumberEqAleph1In hbd)) (by simp) (by simp)
  exact ⟨M, b', i, ⟨hi, hif, his⟩, G, hG, N, hM, hc, hN, h⟩

/-! ### Hechler forcing -/

/-- Every iterand of the finite-support iteration given by `book` is σ-centred and isomorphic to
Hechler forcing. -/
@[expose] def IsHechlerBook (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book) : Prop :=
  ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
    ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α),
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
          (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hbf hα) hG.1 hK) ∧
        ∃ e ∈ (M.extend _ hK).carrier, Hechler.IsCopy (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book α) (genericSet (FSBook.before M hb hbf hα) K))
          (aleph1In M.carrier) e

/-- **The finite-support iteration of Hechler forcing, with the profile.** The model `N` is obtained
by a last step from the extension of `M` by the iteration. -/
theorem exists_hechler_tree (power : Bool) :
    ∃ (M : CTM.{u}) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) b) (G : Set ZFSet.{u})
      (hG : IsGeneric (fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _))
        G) (N : CTM.{u}),
      IsGround M.carrier power ∧ IsHechlerBook M hb hbf ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ LastStep (M.extend _ hG) N ∧
      (withTree power true true true true true false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbook⟩ := Hechler.exists_book M hCH
  obtain ⟨A, hA, hs⟩ := Hechler.exists_eventuallySplits hCH
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have hbook' (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) :=
    let ⟨h1, h2⟩ := hbook β hβ
    (⟨h1, fun K hK ↦ (h2 K hK).2⟩ : _ ∧ _)
  have hsplit := Hechler.eventuallySplits_iteration M hb hbf hA hs hbook' _ hκ G hG
  rw [← ccc_aleph1In_eq M P hccc hG] at hsplit
  obtain ⟨hB, hC⟩ := Hechler.not_bounding_and_not_meagreCovering M hb hbf hA hs hbook' hG
  have hc := continuumEqAleph2In_of_ccc hCH hccc hasInjectionIn_fsDomain_aleph2 hG
    fun h ↦ hB (chIn_implies_boundingNumberEqAleph1In h)
  obtain ⟨N, hN, h⟩ := hM.exists_withTree_of_ccc hccc hasInjectionIn_fsDomain_aleph2 hG hc
    (fun T hT hTS ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ _ Gβ hGβ ↦ ((hbook β hβ).choose_spec Gβ hGβ).1) hκ hG hT hTS)
    (.of_large (iff_of_true rfl
        (hsplit.splittingNumberEqAleph1In (subset_genericExtension P hG.one_mem hA)))
      (iff_of_true rfl hB) (iff_of_true rfl hC)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hB))
      (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hB)
      (not_borelIn_of_not_meagreCoveringEqAleph1In hC)) (by simp) (by simp)
  exact ⟨M, b, hb, hbf, G, hG, N, hM, hbook, hc, hN, h⟩

/-! ### Large splitting number and small bounding number -/

/-- **The finite-support iteration for `𝔟 = ℵ₁ < 𝔰`, with the profile.** The model `N` is obtained
by a last step from the extension of `M` by the iteration. The family `B` of functions remains
unbounded, and every stage adds a real which is not split by those of the preceding stages. -/
theorem exists_canjar_tree (power : Bool) :
    ∃ (M : CTM.{u}) (B : ZFSet.{u}) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) b) (G : Set ZFSet.{u})
      (hG : IsGeneric (fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _))
        G) (N : CTM.{u}),
      IsGround M.carrier power ∧ B ∈ M.carrier ∧
      CanjarIteration.Increasing (aleph1In M.carrier) B ∧
      (∀ (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
        (K : Set ZFSet.{u}) (hK : IsGeneric (fsIterPoset M.carrier b hb hbf α hα) K),
        CanjarIteration.Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B) ∧
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
        (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        CanjarIteration.Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega rndBinSeqs B
          (fsEvalRel M.carrier (apply b α) (genericSet (FSBook.before M hb hbf hα) K))) ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ LastStep (M.extend _ hG) N ∧
      (withTree power false false true true true false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  have hCH := hM.ch
  obtain ⟨B, hB, h0, hinc, hdown, S, hS, hSf, hBS⟩ := CanjarIteration.exists_family hCH
  obtain ⟨b, hb, hbf, hbook⟩ := CanjarIteration.exists_book M hCH hB hdown
  have hU := CanjarIteration.unbounded_iteration M hb hbf hB hinc h0 hbook
  have hstage (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hβ) K) :=
    hbook β hβ K hK (hU β (ZFSet.mem_insert_of_mem _ hβ) K hK)
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  obtain ⟨hs, hC⟩ := CanjarIteration.not_splitting_and_not_meagreCovering M hb hbf hstage hG
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hC
  have hbd := CanjarIteration.boundingNumberEqAleph1In (K := (M.extend P hG).carrier)
    (subset_genericExtension P hG.one_mem)
    (ccc_aleph1In_eq M P hccc hG) (hU _ hκ G hG) hS hSf hBS
  have hc := continuumEqAleph2In_of_ccc hCH hccc hasInjectionIn_fsDomain_aleph2 hG
    fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  obtain ⟨N, hN, h⟩ := hM.exists_withTree_of_ccc hccc hasInjectionIn_fsDomain_aleph2 hG hc
    (fun T hT hTS ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ _ Gβ hGβ ↦ (CanjarIteration.stageGood M hb hbf hβ (hstage β hβ)).choose_spec Gβ hGβ)
      hκ hG hT hTS)
    (.of_large (iff_of_false Bool.false_ne_true hs)
      (iff_of_false Bool.false_ne_true (not_not_intro hbd)) (iff_of_true rfl hC)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs)) hd
      (not_borelIn_of_boundingNumberEqAleph1In hbd)) (by simp) (by simp)
  exact ⟨M, B, b, hb, hbf, G, hG, N, hM, hB, hinc, hU, hstage, hc, hN, h⟩

/-! ### Models of forms of Martin's axiom -/

/-- If `𝔟` and `cov(ℳ)` are uncountable, only the splitting number remains undecided. -/
theorem InvariantValues.of_large_bounding {N : Set ZFSet.{u}} [TransitiveModel N] {s : Bool}
    (hs : s ↔ SplittingNumberEqAleph1In N) (hb : ¬ BoundingNumberEqAleph1In N)
    (hc : ¬ MeagreCoveringEqAleph1In N) :
    InvariantValues N s true true true true false false :=
  .of_large hs (iff_of_true rfl hb) (iff_of_true rfl hc)
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
    (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hc)

/-- **All invariants large, with a Souslin tree.** The model `N` is obtained by a last step from
`W`. If `2^ℵ₁ = 𝔠`, then `W` satisfies Martin's axiom for σ-centred posets. -/
theorem exists_all_large_tree (power : Bool) :
    ∃ W N : CTM.{u}, HasTrees W.carrier power ∧
      (power = false → MartinAxiomSigmaCentredIn W.carrier) ∧ ContinuumEqAleph2In W.carrier ∧
      LastStep W N ∧ (withTree power false true true true true false false).Holds N.carrier := by
  cases power
  · obtain ⟨W, ⟨T, hT, hTS, hN⟩, hc, hp, hMA, hCH, ht, hb⟩ :=
      exists_ctm_sigmaCentred_souslinPair.{u}
    have hW : HasTrees W.carrier false := ⟨iff_of_false Bool.false_ne_true (not_not_intro hp),
      fun _ ↦ hN W.carrier subset_rfl rfl hTS, fun _ ↦ ⟨T, hT, hTS⟩⟩
    obtain ⟨N, hN, h⟩ := hW.exists_withTree hc (.of_large_bounding
      (iff_of_false Bool.false_ne_true (mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In
        ht)) hb (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH))
      (by simp) (by simp)
    exact ⟨W, N, hW, fun _ ↦ hMA, hc, hN, h⟩
  · obtain ⟨W, hT, hc, hp, hs, hb, hcov⟩ := exists_ctm_all_large_power.{u}
    have hW : HasTrees W.carrier true := ⟨iff_of_true rfl hp, by simp, fun _ ↦ hT⟩
    obtain ⟨N, hN, h⟩ := hW.exists_withTree hc
      (.of_large_bounding (iff_of_false Bool.false_ne_true hs) hb hcov) (by simp) (by simp)
    exact ⟨W, N, hW, by simp, hc, hN, h⟩

/-- Forcing with a Souslin tree over a model without `CH` in which the extension has no Souslin
trees gives a profile of Souslin's hypothesis without uncountable `Q`-sets. -/
theorem holds_withoutTree_souslinTree {s : Bool} {V : CTM.{u}} {S : ZFSet.{u}}
    (hS : S ∈ V.carrier) (hT : IsBinarySouslinTreeIn V.carrier S)
    (hc : ContinuumEqAleph2In V.carrier)
    (hp : PowerAleph1EqContinuumIn V.carrier) (hs : s ↔ SplittingNumberEqAleph1In V.carrier)
    (hb : ¬ BoundingNumberEqAleph1In V.carrier) (hcov : ¬ MeagreCoveringEqAleph1In V.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)
    (hN : ¬ ExistsBinarySouslinTreeIn (V.extend _ hG).carrier) :
    LastStep V (V.extend _ hG) ∧
      (withoutTree false s true true true true false false).Holds (V.extend _ hG).carrier := by
  have hL : LastStep V (V.extend _ hG) := .souslinTree hS hT hG
  exact ⟨hL, (InvariantValues.of_large_bounding
      (hs.trans (souslinTree_splittingNumberEqAleph1In_iff V hS hT hG).symm)
      (mt (souslinTree_boundingNumberEqAleph1In_iff V hS hT hG).mp hb)
      (mt (souslinTree_meagreCoveringEqAleph1In_iff V hS hT hG).mp hcov)).holds_withoutTree
    (continuumEqAleph2In_implies_not_chIn (hL.continuumEqAleph2In hc))
    (iff_of_false Bool.false_ne_true (not_not_intro
      ((souslinTree_powerAleph1EqContinuumIn_iff V hS hT hG).mpr hp))) hN
    (souslinTree_not_existsQSetIn V hS hT hG)⟩

/-- **All invariants large, with Souslin's hypothesis.** Force with a coherent Souslin tree `S` over
a model of Martin's axiom for the posets whose product with `S` is ccc. -/
theorem exists_all_large_noTree :
    ∃ (V : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ V.carrier) (hT : IsBinarySouslinTreeIn V.carrier S)
      (G : Set ZFSet.{u}) (hG : IsGeneric (b3SouslinTreePoset S hS hT) G),
      CoherentTree.Coherent S ∧
      CoherentTree.MartinAxiomFor V.carrier (b3SouslinTreePoset S hS hT) ∧
      ContinuumEqAleph2In V.carrier ∧ LastStep V (V.extend _ hG) ∧
      (withoutTree false false true true true true false false).Holds (V.extend _ hG).carrier := by
  obtain ⟨V, S, hS, hT, hco, hMA, hCH, hc, hp⟩ :=
    CoherentTree.exists_ctm_martinAxiomFor_coherent.{u}
  have hMAs : b3MAaleph1SigmaCentred V.carrier := fun Q hQ ↦
    hMA Q (b3_prod_hasCCC_of_sigmaCentred Q _ hQ (b3SouslinTreePoset_hasCCC S hS hT))
  have hSC := b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc
  have ht : ¬ TowerNumberEqAleph1In V.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSC))
  obtain ⟨G, hG, -⟩ := exists_generic V (b3SouslinTreePoset S hS hT) (ForcingPoset.one_mem_P _)
  obtain ⟨hL, h⟩ := holds_withoutTree_souslinTree (s := false) hS hT hc hp
    (iff_of_false Bool.false_ne_true
      (mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht))
    (b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs)
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hSC hCH) hG
    (CoherentTree.not_existsBinarySouslinTreeIn V hS hT hco hMA hG)
  exact ⟨V, S, hS, hT, G, hG, hco, hMA, hc, hL, h⟩

/-- **Hechler forcing with Souslin's hypothesis.** Force with a coherent Souslin tree `S` over a
model of `𝔰 = ℵ₁` and of Martin's axiom for the posets which have countable traces and a ccc product
with `S`. -/
theorem exists_hechler_noTree :
    ∃ (V : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ V.carrier) (hT : IsBinarySouslinTreeIn V.carrier S)
      (G : Set ZFSet.{u}) (hG : IsGeneric (b3SouslinTreePoset S hS hT) G),
      CoherentTree.Coherent S ∧
      HechlerSouslin.MartinAxiomTraces V.carrier (b3SouslinTreePoset S hS hT) ∧
      ContinuumEqAleph2In V.carrier ∧ LastStep V (V.extend _ hG) ∧
      (withoutTree false true true true true true false false).Holds (V.extend _ hG).carrier := by
  obtain ⟨V, S, hS, hT, hco, hMA, hc, hp, hs, hb, hC⟩ :=
    HechlerSouslin.exists_ctm_martinAxiomTraces.{u}
  obtain ⟨G, hG, -⟩ := exists_generic V (b3SouslinTreePoset S hS hT) (ForcingPoset.one_mem_P _)
  obtain ⟨hL, h⟩ := holds_withoutTree_souslinTree (s := true) hS hT hc hp (iff_of_true rfl hs) hb hC
    hG (HechlerSouslin.not_existsBinarySouslinTreeIn V hS hT hco hMA hG)
  exact ⟨V, S, hS, hT, G, hG, hco, hMA, hc, hL, h⟩

end TopologyByExample.Forcing
