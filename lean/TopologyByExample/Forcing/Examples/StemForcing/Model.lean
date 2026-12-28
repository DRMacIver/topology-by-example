/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PseudoIntersectionPower
public import TopologyByExample.Forcing.Cohen.ChainCondition
public import TopologyByExample.Forcing.Cohen.ClubGuessing
public import TopologyByExample.Forcing.Cohen.NSVTower
public import TopologyByExample.Forcing.CountablyClosed.Diamond
public import TopologyByExample.Forcing.CountablyClosed.DiamondNames
public import TopologyByExample.Forcing.CountablyClosed.Models
public import TopologyByExample.Forcing.Examples.StemForcing.Reals
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
public import TopologyByExample.Forcing.Preservation.PowerBounds
import TopologyByExample.Forcing.Combinatorics.DiamondCH
import TopologyByExample.Forcing.Combinatorics.SouslinTree.Diamond
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# A model with a Souslin tree in which `ℵ₁ < 𝔰`, `ℵ₁ < 𝔟` and `𝔠 = ℵ₂ < 2 ^ ℵ₁`

Add `ℵ₃` subsets of `ω₁` to the constructible universe, and then iterate the product of Mathias
forcing with an ultrafilter and Hechler forcing with finite supports `ω₂` times. All iterands are
σ-centred, so that a Souslin tree of the constructible universe remains a Souslin tree. The iterands
add reals which show that the splitting number and the bounding number are larger than `ℵ₁`.

* `exists_ctm_stemForcing_iteration`: the model with its iteration.
* `exists_ctm_st_not_s1_large_2aleph1`: the properties of the model.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- A model `N` of `ℵ₁ < 𝔰`, `ℵ₁ < 𝔟` and `𝔠 = ℵ₂ < 2^ℵ₁` with a Souslin tree, given with the
finite support iteration of length `ω₂` of stem forcings whose generic extension it is. The ground
model is obtained from the constructible universe by adding `ℵ₃` subsets of `ω₁`. -/
theorem exists_ctm_stemForcing_iteration :
    ∃ (M : CTM.{u}) (book e : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
      (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) G), e ∈ M.carrier ∧
      IsSurjection (aleph1In M.carrier)
        (ZFSet.prod (ZFSet.prod (finSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
          (aleph1In M.carrier)) e ∧
      IsStemIteration M hb hbf e ∧
      ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
      ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn (M.extend _ hG).carrier := by
  -- the ground model `M₁` satisfies `CH`, and `ℵ₃ ≤ 2 ^ ℵ₁` and `2 ^ ℵ₂ ≤ ℵ₅` in it
  obtain ⟨M₀, _, hGCH₀, _, hD₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD₀
  let pos1 := addOmega1Poset M₀.carrier (aleph3In M₀.carrier) aleph3In_mem
  have hClosed₁ : IsCountablyClosedIn M₀.carrier pos1 :=
    addOmega1Poset_isCountablyClosed aleph3In_mem
  have hcc₁ : HasAleph2CC M₀.carrier pos1 := addOmega1Poset_aleph2_cc_of_ch hCH₀ aleph3In_mem
  obtain ⟨G₁, hG₁, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hG₁
  have : TransitiveModel M₁.carrier := M₁.model
  have hCH₁ : CHIn M₁.carrier := countablyClosed_preserves_chIn M₀ pos1 hClosed₁ hG₁ hCH₀
  have hS₁M : S₀ ∈ M₁.carrier := subset_genericExtension pos1 hG₁.one_mem hS₀M
  have hS₁ : IsBinarySouslinTreeIn M₁.carrier S₀ :=
    countablyClosed_preserves_souslin_tree M₀ pos1 hClosed₁ hG₁ hS₀M hS₀
  have h3Eq₁ : aleph3In M₁.carrier = aleph3In M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed₁ hcc₁ hG₁ 3
  have h3ToPow1₁ : HasInjectionIn M₁.carrier (aleph3In M₁.carrier)
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) :=
    h3Eq₁.symm ▸ addOmega1Poset_adds_kappa_subsets M₀ aleph3In_mem hG₁
  have hPow2To5₁ : HasInjectionIn M₁.carrier
      (TransitiveModel.powersetIn M₁.carrier (aleph2In M₁.carrier)) (alephNatIn M₁.carrier 5) :=
    addOmega1_aleph3_pow2_le_aleph5 M₀ hGCH₀ hG₁
  -- the iteration
  obtain ⟨eStems, heM, heSurj, he0⟩ := exists_eStems (M := M₁.carrier)
  obtain ⟨book, hBookM, hBookFunc, hBook⟩ := exists_stemForcing_book M₁ hCH₁ heM heSurj he0
  let hω2Ins : aleph2In M₁.carrier ∈ insert (aleph2In M₁.carrier) (aleph2In M₁.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M₁.carrier book hBookM hBookFunc (aleph2In M₁.carrier) hω2Ins
  have hCCC₂ : HasCCC M₁.carrier P₂ :=
    fsIter_hasCCC M₁ hBookM hBookFunc (aleph2In M₁.carrier) hω2Ins
  obtain ⟨G₂, hG₂, _⟩ := exists_generic M₁ P₂ P₂.one_mem_P
  let M₂ := M₁.extend P₂ hG₂
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension P₂ hG₂.one_mem
  have h1Eq : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ P₂ hCCC₂ hG₂
  have h2Eq : aleph2In M₂.carrier = aleph2In M₁.carrier := ccc_aleph2In_eq M₁ P₂ hCCC₂ hG₂
  have h3Eq : aleph3In M₂.carrier = aleph3In M₁.carrier := ccc_alephNatIn_eq M₁ P₂ hCCC₂ hG₂ 3
  have h5Eq : alephNatIn M₂.carrier 5 = alephNatIn M₁.carrier 5 :=
    ccc_alephNatIn_eq M₁ P₂ hCCC₂ hG₂ 5
  have hST : ExistsBinarySouslinTreeIn M₂.carrier :=
    ⟨S₀, hSub12 hS₁M, fsIter_sigmaCentred_preserves_binarySouslinTree M₁ hBookM hBookFunc
      (fun β hβ _ Gβ hGβ ↦ (hBook.stageGood heM heSurj hβ).choose_spec Gβ hGβ)
      hω2Ins hG₂ hS₁M hS₁⟩
  have hNotS1 : ¬ SplittingNumberEqAleph1In M₂.carrier :=
    hBook.not_splittingNumberEqAleph1In heM heSurj hG₂
  have hNotB1 : ¬ BoundingNumberEqAleph1In M₂.carrier :=
    hBook.not_boundingNumberEqAleph1In heM heSurj hG₂
  have hNotCH : ¬ CHIn M₂.carrier := fun hCH => hNotB1 (chIn_implies_boundingNumberEqAleph1In hCH)
  have hPowWLe2 : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier ZFSet.omega) (aleph2In M₂.carrier) :=
    h2Eq.symm ▸ ch_ccc_powerset_omega_bound M₁ P₂ hCCC₂ aleph2In_mem
      (omega_subset_alephNatIn 2) (hasInjectionIn_funsIn_omega_aleph2_of_ch hCH₁)
      hasInjectionIn_fsDomain_aleph2 hG₂
  have hC2 : ContinuumEqAleph2In M₂.carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH, hPowWLe2⟩
  -- `𝔠 = ℵ₂ < ℵ₃ ≤ 2 ^ ℵ₁`
  have hNotPow1 : ¬ PowerAleph1EqContinuumIn M₂.carrier := by
    intro hEq1
    obtain ⟨e3, he3M, he3Inj⟩ := h3ToPow1₁
    have h3ToPow1₂ : HasInjectionIn M₂.carrier (aleph3In M₂.carrier)
        (TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier)) := by
      rw [h3Eq, h1Eq]
      exact hasInjectionIn_trans (hSub12 aleph3In_mem) (hSub12
        (TransitiveModel.powersetIn_mem aleph1In_mem))
        (TransitiveModel.powersetIn_mem (hSub12 aleph1In_mem)) ⟨e3, hSub12 he3M, he3Inj⟩
        (hasInjectionIn_of_subset (hSub12 (TransitiveModel.powersetIn_mem aleph1In_mem)) fun X hX =>
          by
          obtain ⟨hXM,
            hXSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) aleph1In_mem).mp hX
          exact (TransitiveModel.mem_powersetIn (M :=
            M₂.carrier) (hSub12 aleph1In_mem)).mpr ⟨hSub12 hXM, hXSub⟩)
    have h3To2 : HasInjectionIn M₂.carrier (aleph3In M₂.carrier) (aleph2In M₂.carrier) :=
      hasInjectionIn_trans aleph3In_mem
        (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem h3ToPow1₂
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
          (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hEq1 hPowWLe2)
    exact (isCardinalIn_alephNatIn (M := M₂.carrier) 3).2 (aleph2In M₂.carrier)
      (alephNatIn_mem_succ 2) h3To2
  -- `2 ^ 𝔠 = 2 ^ ℵ₂ ≤ ℵ₅`
  have hPow2To5₂ : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier (aleph2In M₂.carrier)) (alephNatIn M₂.carrier 5) := by
    obtain ⟨e, heM, heInj⟩ := hPow2To5₁
    rw [h2Eq, h5Eq]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub12 aleph2In_mem))
      (hSub12 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub12 (alephNatIn_mem 5))
      (forcing_powersetIn_bound_of_small M₁ P₂ hG₂ aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hasInjectionIn_fsDomain_aleph2) ⟨e, hSub12 heM, heInj⟩
  have hNotPowCGeW : ¬ PowerContinuumGeAlephOmegaIn M₂.carrier :=
    not_powerContinuumGeAlephOmegaIn_of_le (M := M₂.carrier) (j := 2) hC2.2 hPow2To5₂
  exact ⟨M₁, book, eStems, hBookM, hBookFunc, G₂, hG₂, heM, heSurj, hBook, hST,
    hNotS1, hNotB1, hC2, hNotPow1, hNotPowCGeW⟩

/-- There is a model with a Souslin tree in which `ℵ₁ < 𝔰`, `ℵ₁ < 𝔟`, `𝔠 = ℵ₂ < 2 ^ ℵ₁` and
`2 ^ 𝔠 < ℵ_ω`. In it `𝔭 < 𝔠`, and Martin's axiom fails at `ℵ₁` and for σ-centred posets. -/
theorem exists_ctm_st_not_s1_large_2aleph1 :
    ∃ M : CTM.{u},
      ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ CHIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier := by
  obtain ⟨M₁, book, e, hb, hbf, G, hG, -, -, -, hST, hNotS1, hNotB1, hC2, hNotPow1, hNotPowCGeW⟩ :=
    exists_ctm_stemForcing_iteration.{u}
  let M := M₁.extend _ hG
  have hNotCH : ¬ CHIn M.carrier := fun hCH ↦ hNotB1 (chIn_implies_boundingNumberEqAleph1In hCH)
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn M.carrier := fun hPC =>
    hNotPow1
      (pseudoIntersectionNumberEqContinuumIn_and_not_chIn_implies_powerAleph1EqContinuumIn hPC
      hNotCH)
  have hNotMASC : ¬ MartinAxiomSigmaCentredIn M.carrier := fun hMASC =>
    hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMASC)
  have hNotMA1 : ¬ MartinAxiomAleph1In M.carrier := fun hMA1 =>
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA1 hST
  have hNotDiam : ¬ DiamondIn M.carrier := fun hD => hNotCH (diamondIn_implies_chIn hD)
  exact ⟨M, hST, hNotS1, hNotB1, hC2, hNotCH, hNotPow1, hNotPC, hNotMASC, hNotMA1, hNotDiam,
    hNotPowCGeW⟩

end TopologyByExample.Forcing
