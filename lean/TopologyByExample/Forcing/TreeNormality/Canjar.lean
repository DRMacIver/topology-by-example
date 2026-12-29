/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeNormality.Traces
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.CanjarIteration.Ground
import TopologyByExample.Forcing.CanjarQSet.Model
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.HechlerSouslin.Stages
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.CanjarIteration.TracePreservation

/-!
# Separation with a small bounding number and a large splitting number

Interleave orders with countable traces preserving a coherent Souslin tree with Canjar
stages. Both types of iterands keep the fixed unbounded family. The latter stages are
σ-centred, so the tree survives, and their unsplit reals defeat small splitting families.
The forcing axiom for orders with countable traces destroys all Souslin trees when
a branch is added to the designated tree. This last extension gives separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree CoherentNormality

namespace HechlerSouslin

open CanjarIteration

/-- Martin's axiom for orders with countable traces and ccc product with a coherent tree is
compatible with `𝔟 = ℵ₁ < 𝔰`. -/
theorem exists_ctm_traces_large_splitting :
    ∃ (N : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S),
      Coherent S ∧ MartinAxiomTraces N.carrier (souslinTreePoset S hS hT) ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  obtain ⟨A, hA, hu, hi, hd, f, hf, hff, hAf⟩ := CanjarIteration.exists_family hCH
  let L : Book.Rule M := fun B _ F _ hα ↦
    ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) A →
        Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega rndBinSeqs A
          (B.listed (B.index_lt hα) F K)
  have hL : L.Followable := by
    refine (Book.followable_has pure_stageProperty
      (pair_mem omega_mem (pair_mem rndBinSeqs_mem hA)) fun B _ hα _ hK ↦
      exists_stageProperty M hCH hA hd B.mem B.func hα hK).congr fun _ _ _ _ _ _ _ ↦
        forall₂_congr fun K hK ↦ stageProperty_iff (T := (M.extend _ hK).carrier)
          rndBinSeqs_mem (subset_genericExtension _ hK.one_mem hA)
  obtain ⟨B, hB, hhit, -, hlate⟩ := Book.exists_keeping_book
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
    (Book.isRule_has pureFormula_adm hS) hL fun _ : Fin 1 ↦ hL
  have hstep (β) (hβ : β ∈ aleph2In M.carrier) :
      FSBook.Always M B.mem B.func Adm S (apply B.f β) hβ ∨ L B ∅ (apply B.f β) β hβ := by
    obtain ⟨_, _, h | h | ⟨_, h⟩⟩ := hB β hβ
    exacts [.inl h, .inr h, .inr h]
  have hU := B.unbounded_of_traces_or_keep hA hi hu fun β hβ _ K hK h ↦
    (hstep β hβ).imp (fun ht ↦ Admissible.traces (ht K hK)) fun hs ↦ (hs K hK h).keep
  have hbook (β) (hβ : β ∈ aleph2In M.carrier) (_ : B.Good β) :
      FSBook.Always M B.mem B.func Adm S (apply B.f β) hβ ∨
        CentredStage B.mem B.func (apply B.f β) hβ := by
    refine (hstep β hβ).imp_right fun hs K hK Q hQ hr ↦ ?_
    exact (hs K hK (hU (B.index_lt hβ) hK)).isSigmaCentredIn hQ hr
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  let N := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hTN := stage_souslin B.mem B.func hbook hS hT B.index_top hG
  have hMA : MartinAxiomTraces N (souslinTreePoset S (hsub hS) hTN) :=
    fun Q hQc hQt hQ _ h𝒟 h𝒟i h𝒟d ↦ exists_filter (Q := Q) B.mem B.func
      hbook hhit hS hT hG hQ hQc hQt h𝒟 h𝒟i h𝒟d
  have hcov := hMA.not_meagreCovering (souslinTreePoset_hasCCC S (hsub hS) hTN)
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering hGCH hG hcov
  refine ⟨M.extend _ hG, S, hsub hS, hTN, coherent_of_merging hS hT hm, hMA, hc, hp,
    boundingNumberEqAleph1In hsub h1 (hU B.index_top hG) hf hff hAf,
    CanjarQSet.not_splitting (B := B) (A := A) (Q := rndBinSeqs) ?_ hG, hcov⟩
  intro γ hγ
  obtain ⟨α, hα, hγα, hs⟩ := hlate 0 _ FSBook.empty_nice γ hγ
  exact ⟨α, hα, hγα, fun K hK ↦ hs K hK (hU (B.index_lt hα) hK)⟩

end HechlerSouslin

/-- Separation, unpredictability and missed Borel guesses with `𝔟 = ℵ₁ < 𝔰` and
`𝔡 = cov(ℳ) = non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`, no uncountable Q-set and no Souslin tree. -/
theorem UniverseProfile.exists_canjar_noTree_separation :
    ∃ N : CTM.{u}, (UniverseProfile.withoutTree false false false true true true false false).Holds
      N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨V, S, hS, hT, hco, hMA, hc, hp, hb, hs, -⟩ :=
    HechlerSouslin.exists_ctm_traces_large_splitting.{u}
  obtain ⟨N, h, hN⟩ := hMA.exists_withoutTree (V := V) (n := true) hco hc hp
    (iff_of_false Bool.false_ne_true hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
  exact ⟨N, hN, h.continuumEqAleph2In hc, h.borelGuessesMissedIn, h.separationPrincipleIn,
    h.unpredictabilityPrincipleIn⟩

assert_standard_axioms UniverseProfile.exists_canjar_noTree_separation

end TopologyByExample.Forcing
