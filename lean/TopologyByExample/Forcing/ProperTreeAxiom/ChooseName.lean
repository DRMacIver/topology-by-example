/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import all TopologyByExample.Forcing.Iteration.MixName
import all TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Names chosen for all generic filters at once

If every generic extension contains a subset of a fixed set with a property given by a formula, then
one name gives such subsets in all generic extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {M : CTM.{u}}

/-- **The maximum principle.** If every extension of `M` contains a subset of `S` with a property,
then some name in `M` names sets with this property in all extensions. -/
theorem PureFormula.exists_name {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R)
    (P : ForcingPoset M.carrier) {S : ZFSet.{u}} (hS : S ∈ M.carrier) {c : ℕ → ZFSet.{u}}
    (hc : ∀ i, c i ∈ M.carrier) (hcn : ∀ i, IsName P.P (c i))
    (h : ∀ G (hG : IsGeneric P G), ∃ a ∈ (M.extend P hG).carrier, a ⊆ S ∧
      R (M.extend P hG).carrier (envCons a (val G ∘ c))) :
    ∃ A ∈ M.carrier, IsName P.P A ∧ ∀ G (hG : IsGeneric P G),
      R (M.extend P hG).carrier (envCons (val G A) (val G ∘ c)) := by
  obtain ⟨φ, hφ⟩ := hR.exists_formula
  have hm {σ} (hσ : σ ∈ M.carrier) (i) : envCons σ c i ∈ M.carrier := by
    cases i <;> [exact hσ; exact hc _]
  have hn {σ} (hσ : IsName P.P σ) (i) : IsName P.P (envCons σ c i) := by
    cases i <;> [exact hσ; exact hcn _]
  have he (G : Set ZFSet.{u}) (σ) : val G ∘ envCons σ c = envCons (val G σ) (val G ∘ c) := by
    funext i
    cases i <;> rfl
  have key {G σ} (hG : IsGeneric P G) (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) :
      R (M.extend P hG).carrier (envCons (val G σ) (val G ∘ c)) ↔
        ∃ r ∈ G, Forces P φ r (envCons σ c) := by
    rw [← truth_lemma hG φ (hm hσ) (hn hσn), ← he]
    exact (hφ _ (M.extend P hG).model.trans _ fun i ↦ ⟨_, hm hσ i, hn hσn i, rfl⟩).symm
  have hpool := subCheckPool_mem P hS
  obtain ⟨A, τ, hA, hAa, hAs, hAd, hτ, hτn⟩ := mixName_exists M P P.one_mem_P hpool
    (fun σ hσ ↦ isName_of_mem_subCheckPool P hS hσ) (definable_forces_cons M P φ hc)
    fun r hr _ ↦ by
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hr
      obtain ⟨_, ⟨σ, hσ, hσn, rfl⟩, haS, ha⟩ := h G hG
      obtain ⟨s, hsG, hs⟩ := (key hG hσ hσn).mp ha
      obtain ⟨s', hsG', hs'⟩ := exists_mem_forces_subset_check M P hG hσ hσn hS haS
      obtain ⟨t, htG, hts, hts'⟩ := hG.directed hsG hsG'
      obtain ⟨w, hwG, hwt, hwr⟩ := hG.directed htG hrG
      have hwP := hG.subset hwG
      obtain ⟨π, hπ, hπe⟩ := exists_subCheckPool_forcesEq_of_forces_subset M P hS hwP hσ hσn
        (hs'.mono (hwt.trans hts'))
      have hπM := trans hpool hπ
      have hπn := isName_of_mem_subCheckPool P hS hπ
      refine ⟨w, hwP, hwr, π, hπ, ?_⟩
      refine (forces_iff_forall_generic M P φ hwP (hm hπM) (hn hπn)).mpr fun K hK hwK ↦ ?_
      rw [he, (truth_eq hK hπM hσ hπn hσn).mpr ⟨w, hwK, hπe⟩, ← he]
      exact (truth_lemma hK φ (hm hσ) (hn hσn)).mpr ⟨w, hwK, hs.mono (hwt.trans hts)⟩
  refine ⟨τ, hτ, hτn, fun G hG ↦ ?_⟩
  obtain ⟨a, ha, haG⟩ := CSIterMix.meets hA hAa hAd hG
  obtain ⟨-, σ, hσ, hf, hτσ⟩ := hAs a ha
  have hσM := trans hpool hσ
  have hσn := isName_of_mem_subCheckPool P hS hσ
  rw [(truth_eq hG hτ hσM hτn hσn).mpr ⟨a, haG, hτσ⟩]
  exact (key hG hσM hσn).mpr ⟨a, haG, hf⟩

end TopologyByExample.Forcing
