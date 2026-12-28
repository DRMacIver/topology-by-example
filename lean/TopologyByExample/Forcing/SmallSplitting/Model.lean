/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeMASplitting.Model
public import TopologyByExample.Forcing.PowerCollapse.Sequences
public import TopologyByExample.Forcing.Principles.SmallSplitting
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Collapse.Poset
import TopologyByExample.Forcing.SmallSplitting.Martin

/-!
# Martin's axiom at `ℵ₁` with `𝔰 = ℵ₂` and `𝔠 = ℵ₃`

The model of `exists_ctm_martin_splitting_profile` satisfies Martin's axiom at `ℵ₁` and `𝔰 = ℵ₂`,
but its continuum is larger than `ℵ_ω`. Collapsing the continuum to `ω₃` with conditions of size
`ℵ₂` adds no `ω₂`-sequences (`Collapse.result`). So Martin's axiom at `ℵ₁` and the splitting
family of size `ℵ₂` are kept, and `𝔠 = ℵ₃` in the extension.

* `SplittingNumberLeAleph2In.splittingNumberSmallIn`: if `𝔰 ≤ ℵ₂ < 𝔠` then `𝔰 < 𝔠` and `𝔰 < ℵ_ω`.
* `exists_extension_continuumEqAleph3In`: the collapse of the continuum.
* `exists_ctm_martinAxiom_smallSplitting`: the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- `𝔠 = ℵ₃` inside `M`: the sets `ω₃` and `𝒫(ω)` of `M` inject into each other in `M`. -/
@[expose] def ContinuumEqAleph3In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (aleph3In M) (powersetIn M ZFSet.omega) ∧
    HasInjectionIn M (powersetIn M ZFSet.omega) (aleph3In M)

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `𝔠 = ℵ₃` then `𝔠 > ℵ₂`. -/
theorem ContinuumEqAleph3In.continuumGtAleph2In (h : ContinuumEqAleph3In M) :
    ContinuumGtAleph2In M := fun hi ↦
  not_hasInjectionIn_cardSuccIn (M := M) aleph2In_mem
    (hasInjectionIn_trans aleph3In_mem (powersetIn_mem omega_mem) aleph2In_mem h.1 hi)

/-- If `𝔠 = ℵ₃` then `𝔠 < ℵ_ω`. -/
theorem ContinuumEqAleph3In.not_continuumGeAlephOmegaIn (h : ContinuumEqAleph3In M) :
    ¬ ContinuumGeAlephOmegaIn M := fun hi ↦
  isCardinalIn_alephOmegaIn.2 _ (alephNatIn_mem_alephOmegaIn 3)
    (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem omega_mem) aleph3In_mem hi h.2)

/-- If `𝔰 ≤ ℵ₂ < 𝔠` then `𝔰 < 𝔠` and `𝔰 < ℵ_ω`. -/
theorem SplittingNumberLeAleph2In.splittingNumberSmallIn (h : SplittingNumberLeAleph2In M)
    (hc : ContinuumGtAleph2In M) : SplittingNumberSmallIn M := by
  obtain ⟨S, hS, hi, h2, hs⟩ := h
  exact ⟨S, hS, hi, hs,
    fun h' ↦ hc (hasInjectionIn_trans (powersetIn_mem omega_mem) hS aleph2In_mem h' h2),
    fun h' ↦ isCardinalIn_alephOmegaIn.2 _ (alephNatIn_mem_alephOmegaIn 2)
      (hasInjectionIn_trans alephOmegaIn_mem hS aleph2In_mem h' h2)⟩

/-- A splitting family of size `ℵ₂` stays one in extensions with no new `ω₁`-sequences. -/
theorem NoNewAleph1Sequences.splittingNumberLeAleph2In {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : NoNewAleph1Sequences M N) (hs : SplittingNumberLeAleph2In M) :
    SplittingNumberLeAleph2In N := by
  obtain ⟨S, hS, hi, h2, hs⟩ := hs
  refine ⟨S, h.subset hS, hi, ?_, ?_⟩
  · rw [h.aleph2In_eq]
    exact h.up h2
  · rwa [h.powersetIn_omega_eq]

end

/-- A model of `𝔠 > ℵ₂` has an extension with no new `ω₁`-sequences in which `𝔠 = ℵ₃`. -/
theorem exists_extension_continuumEqAleph3In (M : CTM.{u}) (hc : ContinuumGtAleph2In M.carrier) :
    ∃ N : CTM.{u}, NoNewAleph1Sequences M.carrier N.carrier ∧ ContinuumEqAleph3In N.carrier := by
  have hA : powersetIn M.carrier ZFSet.omega ∈ M.carrier := powersetIn_mem omega_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h23 : aleph2In M.carrier ∈ aleph3In M.carrier :=
    mem_cardSuccIn_of_isOrdinal h2 isOrdinal_aleph2In
  have hr : IsRegularCardinalIn M.carrier (aleph3In M.carrier) :=
    (isRegularCardinalIn_cardSuccIn h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2)).1
  obtain ⟨G, hG, -⟩ := exists_generic M (Collapse.poset aleph3In_mem hr hA)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hs, -, hi⟩ := Collapse.result aleph3In_mem hr hA hG
  have h : NoNewAleph1Sequences M.carrier (M.extend _ hG).carrier := ⟨hs.subset,
    fun _ hZ _ hf hfZ ↦ hs.mem (isOrdinal_aleph3In.isTransitive.mem_trans aleph1In_mem_aleph2In h23)
      hZ hf hfZ⟩
  have h3 : aleph3In (M.extend _ hG).carrier = aleph3In M.carrier := by
    change cardSuccIn _ (aleph2In _) = _
    rw [h.aleph2In_eq]
    exact hs.successor h23
  refine ⟨_, h, ?_, ?_⟩ <;> rw [h.powersetIn_omega_eq, h3]
  · exact h.up (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA h2 hc)
  · exact hi

/-- **Martin's axiom at `ℵ₁` with `𝔰 = ℵ₂` and `𝔠 = ℵ₃`.** Some countable transitive model of ZFC
has the profile of Martin's axiom at `ℵ₁`, a splitting family of size at most `ℵ₂`, and `𝔠 = ℵ₃`. In
particular `𝔰 < 𝔠` and `𝔰 < ℵ_ω` there. -/
theorem exists_ctm_martinAxiom_smallSplitting :
    ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
      MartinAxiomAleph1In N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
      ContinuumEqAleph3In N.carrier ∧ ¬ ContinuumGeAlephOmegaIn N.carrier ∧
      SplittingNumberSmallIn N.carrier := by
  obtain ⟨M, hs, -, hc, hMA, -⟩ := exists_ctm_martin_splitting_profile.{u}
  obtain ⟨N, h, hN⟩ := exists_extension_continuumEqAleph3In M hc
  have hMA' := h.martinAxiomAleph1In hMA
  have hs' := h.splittingNumberLeAleph2In hs
  exact ⟨N, UniverseProfile.holds_martinAxiom hMA', hMA', hs', hN,
    hN.not_continuumGeAlephOmegaIn, hs'.splittingNumberSmallIn hN.continuumGtAleph2In⟩

end TopologyByExample.Forcing
