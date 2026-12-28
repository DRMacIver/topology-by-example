/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniversalSentence
import TopologyByExample.OpenProblems.Resolved.UniversalBranches
import TopologyByExample.OpenProblems.Resolved.UniversalGround
import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.PowerFunction.PeakSecond
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# A model with many branches and a power of cofinality ω₂

Start with a constructible model and a cardinal κ which absorbs powers at ℵ₁ and is a union of ω₂
smaller sets. Adding κ subsets of ω₁ keeps CH and makes 2^ℵ₁ equal to κ, and CH turns the
subsets of ω₁ into branches of a tree of size ℵ₁. Then add ℵ₂ Cohen reals. The continuum becomes
ℵ₂, the count of names still bounds 2^ℵ₁ by κ, and κ remains a cardinal, so that the old pieces
remain smaller than κ.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.UniversalCompacta

open Forcing Forcing.TransitiveModel

/-- A covering by small sections remains one in a larger model. -/
private theorem covers_extend {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (h : M ⊆ N) {I κ E : ZFSet.{u}} (hI : I ∈ M) (hκ : κ ∈ M) (hE : E ∈ M) (hc : Covers M I κ E) :
    Covers N I κ E := by
  refine ⟨hc.1, fun i hi S hS hSE ↦ ?_⟩
  have hiM := trans hI hi
  let F := ZFSet.sep (fun a ↦ ZFSet.pair i a ∈ E) (ran E)
  have hF : F ∈ M := sep_mem_of_definable (by zfdef) (ran_mem hE)
  obtain ⟨μ, hμ, hi'⟩ := hc.2 i hi F hF fun a ha ↦ (ZFSet.mem_sep.mp ha).2
  exact ⟨μ, hμ, hasInjectionIn_trans hS (h hF) (h (trans hκ hμ)) (hasInjectionIn_of_subset hS
    fun a ha ↦ ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨i, hSE a ha⟩, hSE a ha⟩) (hi'.in_larger_model h)⟩

/-- Some countable transitive model satisfies the tree statement together with 𝔠 = ℵ₂. -/
theorem exists_ctm_cover :
    ∃ N : CTM.{u}, CoverIn N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  obtain ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  obtain ⟨κ, hκ, hκc, h2κ, hpow, E, hE, hcov⟩ := exists_cardinal M.carrier
  have h2sub : aleph2In M.carrier ⊆ κ := hκc.1.isTransitive _ h2κ
  have h12 : aleph1In M.carrier ⊆ aleph2In M.carrier :=
    isCardinalIn_aleph2In.1.isTransitive _ aleph1In_mem_aleph2In
  have h1sub : aleph1In M.carrier ⊆ κ := fun _ h ↦ h2sub (h12 h)
  have hωsub : ZFSet.omega ⊆ κ := fun _ h ↦ h1sub (omega_subset_aleph1In h)
  -- first extension
  let P := addOmega1Poset M.carrier κ hκ
  have hcl : IsCountablyClosedIn M.carrier P := addOmega1Poset_isCountablyClosed hκ
  have hcc : HasAleph2CC M.carrier P := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let M₁ := M.extend P hG
  have hM₁ : M.carrier ⊆ M₁.carrier := subset_genericExtension P hG.one_mem
  have hCH₁ : CHIn M₁.carrier := countablyClosed_preserves_chIn M P hcl hG hCH
  have h1eq : aleph1In M₁.carrier = aleph1In M.carrier := countablyClosed_aleph1In_eq M P hcl hG
  have h2eq : aleph2In M₁.carrier = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M P hcl hcc hG 2
  have hκ₁ : IsCardinalIn M₁.carrier κ :=
    aleph2CC_preserves_cardinals_ge_aleph2 M P hcc hG hκ hκc h2sub
  have hlow : HasInjectionIn M₁.carrier κ (powersetIn M₁.carrier (aleph1In M₁.carrier)) :=
    addOmega1Poset_adds_kappa_subsets M hκ hG
  have hup : HasInjectionIn M₁.carrier (powersetIn M₁.carrier (aleph1In M₁.carrier)) κ := by
    rw [h1eq]
    exact aleph2CC_powerset_aleph1_bound M P hcc hG hκ hκc hωsub
      (hasInjectionIn_addOmega1Poset_of_power hκ hκc h1sub hpow) hpow
  have hpow₁ := hasInjectionIn_power_aleph1_of_equinumerous (hM₁ hκ) hlow hup
  obtain ⟨b, hb, htree⟩ := exists_tree hCH₁ (hM₁ hκ) hlow
  -- second extension
  let Q := cohenPoset M₁.carrier (aleph2In M₁.carrier) (aleph2In_mem (M := M₁.carrier))
  have hccc : HasCCC M₁.carrier Q := cohenPoset_hasCCC (M := M₁.carrier) aleph2In_mem
  have hcc₁ : HasAleph2CC M₁.carrier Q := fun A hA hAnt ↦
    hasInjectionIn_trans hA omega_mem aleph1In_mem (hccc A hA hAnt)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨J, hJ, _⟩ := exists_generic M₁ Q Q.one_mem_P
  let N := M₁.extend Q hJ
  have hN : M₁.carrier ⊆ N.carrier := subset_genericExtension Q hJ.one_mem
  have h1eq' : aleph1In N.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hccc hJ
  have h2eq' : aleph2In N.carrier = aleph2In M₁.carrier := ccc_aleph2In_eq M₁ Q hccc hJ
  have hκN : κ ∈ N.carrier := hN (hM₁ hκ)
  have hκ₂ : IsCardinalIn N.carrier κ := ccc_preserves_cardinals M₁ Q hccc hJ (hM₁ hκ) hκ₁
  have hQ : HasInjectionIn M₁.carrier Q.P κ := hasInjectionIn_trans Q.P_mem aleph2In_mem (hM₁ hκ)
    (hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2))
    (hasInjectionIn_of_subset aleph2In_mem (h2eq ▸ h2sub))
  have hup' : HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) κ := by
    rw [h1eq']
    exact aleph2CC_powerset_aleph1_bound M₁ Q hcc₁ hJ (hM₁ hκ) hκ₁ hωsub hQ hpow₁
  have hcov' : Covers N.carrier (aleph2In M.carrier) κ E :=
    covers_extend (fun _ h ↦ hN (hM₁ h)) aleph2In_mem hκ hE hcov
  refine ⟨N, ⟨κ, hκN, b, hN hb, E, hN (hM₁ hE), ?_, ?_, ?_, ?_, ?_⟩,
    cohenPoset_aleph2_continuumEqAleph2_of_ch M₁ hCH₁ hJ⟩
  · rw [h1eq']
    exact htree
  · exact ⟨_, powersetIn_mem aleph1In_mem, fun x hx ↦
      (mem_powersetIn aleph1In_mem).trans (and_iff_right hx), hup'⟩
  · rw [h2eq', h2eq]
    exact hκ₂.2 _ h2κ
  · rw [h2eq', h2eq]
    exact hcov'.1
  · rw [h2eq', h2eq]
    intro i hi S hS hSE hno
    obtain ⟨μ, hμ, hi'⟩ := hcov'.2 i hi S hS hSE
    exact hκ₂.2 μ hμ (hasInjectionIn_trans hκN hS (trans hκN hμ) hno hi')

end TopologyByExample.OpenProblems.Resolved.UniversalCompacta
