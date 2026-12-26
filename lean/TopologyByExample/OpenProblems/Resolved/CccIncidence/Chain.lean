/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Master
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# The ℵ₂-chain condition with common labels

Adapted from the proof in `Forcing.ProperIteration.ChainCondition`, written by Claude
under the direction of David R. MacIver. We only assume the isomorphism
condition for pairs fixing their common ground labels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}} {A : ZFSet.{u}}

/-- **The `ℵ₂`-chain condition from Shelah's isomorphism condition.** Over a model of the
continuum hypothesis, a countable support iteration of length `ω₂` whose iterands satisfy the
isomorphism condition has the `ℵ₂`-chain condition. -/
theorem csIter_hasAleph2CC_on (spec : CSIterSpec M (aleph2In M.carrier)) (hCH : CHIn M.carrier)
    (hAll : AllPicOn spec A) :
    HasKappaCC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)) (aleph2In M.carrier) := by
  have := M.model
  have hω := isOrdinal_aleph2In (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h2In := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  intro A hAM hA
  by_contra hNo
  obtain ⟨e, heM, he⟩ := hasInjectionIn_of_not_exists_lt_card h2M isCardinalIn_aleph2In hAM hNo
  obtain ⟨θ, N₁, N₂, h, i, j, F, labels, h₁, h₂, hsub⟩ := exists_label_frame hCH spec hAll.1 heM
  have hf := isFunction_of_isFunc he.1
  have hd := dom_eq_of_isFunc he.1
  obtain ⟨hpN, hhp⟩ := F.map_apply hf hd h₁ h₂
  have hp₁A : apply e i ∈ A := apply_mem_codomain he.1 F.left
  have hp₂A : apply e j ∈ A := apply_mem_codomain he.1 F.right
  have hp₁ := hA.1 hp₁A
  have hp₂ := hA.1 hp₂A
  have hiM : i ∈ M.carrier := trans h2M F.left
  have hiIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) F.left
  have hRN := elemSubmodel_restrict_mem F.iso.mem F.iso.regular F.iso.left hpN F.left_mem
    (trans hAM hp₁A) hiM
  obtain ⟨r, hr, -, hm⟩ := F.exists_master_on labels hAll (ZFSet.mem_insert i i) F.left_mem F.left
    (csIterP_restrict_mem spec F.ord_i hiM h2M hp₁) hRN
  have hr₂ := F.le_image hpN hp₁ hm hr
  rw [hhp] at hr₂
  have hdisj (γ) (hγ₁ : γ ∈ dom (apply e i)) (hγ₂ : γ ∈ dom (apply e j)) : γ ∈ i := by
    have hS := (mem_csIterP spec h2In).mp hp₁
    have hγN := elemSubmodel_dom_subset F.iso.mem F.iso.regular F.iso.omega F.iso.left hpN hS.1
      hS.2.2.2.1 hγ₁
    exact (F.dom_image hpN hp₁ (hhp.symm ▸ hγ₂) (hsub γ hγN (hS.2.2.1 hγ₁))).2.1
  obtain ⟨u, hu, hu₁, hu₂⟩ := csIter_disjoint_merge spec hiIn hp₁ hp₂ hr.mem_left hr hr₂ hdisj
  refine hA.2 _ hp₁A _ hp₂A (fun hEq ↦ ZFSet.mem_irrefl j ?_) ⟨u, hu, hu₁, hu₂⟩
  have hij : i = j := he.2 i F.left j F.right _ hp₂A
    (hEq ▸ pair_apply_mem hf (hd ▸ F.left)) (pair_apply_mem hf (hd ▸ F.right))
  exact hij ▸ F.lt

end TopologyByExample.Forcing.ProperIteration
