/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Forcing.Ambient.Cardinals
import TopologyByExample.Forcing.Principles.Sentences

/-!
# The equation `𝔟 = 𝔠` in a transitive model

Since `𝔟 ≤ 𝔠`, the equation `𝔟 = 𝔠` says that every unbounded family of functions has the size of
the continuum. This is stated for a transitive model of ZFC and expressed by a closed sentence of
set theory. In the universe of all sets it is the equation `𝔟 = 𝔠`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The equation `𝔟 = 𝔠` in the model `M`: the power set of `ω` injects into each unbounded family
of functions from `ω` to `ω`. -/
@[expose] def BoundingNumberEqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ F ∈ M, IsUnboundedIn M F → HasInjectionIn M (powersetIn M ZFSet.omega) F

/-- A closed sentence expressing `𝔟 = 𝔠` in every transitive model. -/
theorem BoundingNumberEqContinuumIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ BoundingNumberEqContinuumIn M :=
  HasSentence.of_uniform (by
    unfold BoundingNumberEqContinuumIn IsUnboundedIn; uform_auto)

open CardinalCharacteristics Cardinal

/-- Unbounded families in the universe are exactly the codes of unbounded families of functions
from `ℕ` to `ℕ`. -/
theorem forall_unboundedIn_univ_iff {p : ZFSet.{0} → Prop} :
    (∀ F ∈ (Set.univ : Set ZFSet.{0}), IsUnboundedIn Set.univ F → p F) ↔
      ∀ F : Set (ℕ → ℕ), IsUnbounded F → p (codeNatFunFamily F) := by
  have hu {F : Set (ℕ → ℕ)} :
      IsUnboundedIn (Set.univ : Set ZFSet.{0}) (codeNatFunFamily F) ↔ IsUnbounded F := by
    refine (and_iff_right (codeNatFunFamily_subset F)).trans ⟨?_, fun h g hg ↦ ?_⟩
    · rintro h ⟨g, hg⟩
      obtain ⟨f, hf, hfg⟩ := h _ (codeNatFun_mem_omegaFunsIn g)
      have he := codeNatFun_decodeNatFun (codeNatFunFamily_subset F hf)
      rw [← he] at hf hfg
      exact hfg (eventuallyLe_codeNatFun_iff.mpr
        (hg _ (codeNatFun_mem_codeNatFunFamily_iff.mp hf)))
    · have h' : ¬ ∀ f ∈ F, f ≤ᶠ[Filter.atTop] decodeNatFun g := fun hf ↦ h ⟨_, hf⟩
      push Not at h'
      obtain ⟨f, hf, hfg⟩ := h'
      refine ⟨_, codeNatFun_mem_codeNatFunFamily_iff.mpr hf, fun hle ↦ hfg ?_⟩
      rwa [← codeNatFun_decodeNatFun hg, eventuallyLe_codeNatFun_iff] at hle
  constructor
  · exact fun h F hF ↦ h _ (Set.mem_univ _) (hu.mpr hF)
  · intro h F _ hF
    have he : codeNatFunFamily {f | codeNatFun f ∈ F} = F := by
      ext g
      refine ⟨fun hg ↦ ?_, fun hg ↦ ?_⟩
      · obtain ⟨-, f, hf, rfl⟩ := ZFSet.mem_sep.mp hg
        exact hf
      · have he := codeNatFun_decodeNatFun (hF.1 hg)
        rw [← he] at hg ⊢
        exact codeNatFun_mem_codeNatFunFamily_iff.mpr hg
    rw [← he] at hF ⊢
    exact h _ (hu.mp hF)

/-- In the universe of all sets the internal equation is `𝔟 = 𝔠`. -/
theorem boundingNumberEqContinuumIn_univ_iff :
    BoundingNumberEqContinuumIn (Set.univ : Set ZFSet.{0}) ↔ boundingNumber = 𝔠 := by
  unfold BoundingNumberEqContinuumIn
  rw [forall_unboundedIn_univ_iff]
  constructor
  · intro h
    refine boundingNumber_le_continuum.antisymm ?_
    obtain ⟨F, hF, hc⟩ := exists_unbounded_cardinal_eq
    have := h F hF
    rwa [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, card_codeNatFunFamily,
      hc] at this
  · intro h F hF
    rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, card_codeNatFunFamily, ← h]
    exact hF.boundingNumber_le

end TopologyByExample.Forcing
