/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountabilityMaps
import Mathlib.Tactic.TypeStar

/-!
# Countable powers are retracts of their neighbourhoods

A neighbourhood contains a cylinder on finitely many coordinates.
Freeze an initial segment containing those coordinates and project to
the remaining tail. Thus local properties inherited by retracts hold
globally on the power as soon as they hold on one neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A neighbourhood in a countable power contains a retract homeomorphic to the power. -/
theorem countablePower_retract_nhds {x : ℕ → X} {S : Set (ℕ → X)} (hs : S ∈ 𝓝 x) :
    ∃ e : (ℕ → X) → S, IsEmbedding e ∧ ∃ f : S → (ℕ → X),
      Continuous f ∧ Function.LeftInverse f e := by
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨s, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hx
  let n := s.sup id + 1
  let g (y : ℕ → X) (i : ℕ) := if i < n then x i else y (i - n)
  have hg (y : ℕ → X) : g y ∈ S := by
    refine hu (hsub fun i hi ↦ ?_)
    have hl : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
    simpa only [g, ite_eq_left hl] using (hv i hi).2
  let e (y : ℕ → X) : S := ⟨g y, hg y⟩
  let f (p : S) (i : ℕ) := p.val (i + n)
  have he : Continuous e := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases hi : i < n
    · simp only [g, ite_eq_left hi]
      exact continuous_const
    simp only [g, ite_eq_right hi]
    exact continuous_apply _
  have hf : Continuous f := continuous_pi fun _ ↦ (continuous_apply _).comp continuous_subtypeVal
  have hfg : Function.LeftInverse f e := by
    intro y
    funext i
    simp only [f, e, g, ite_eq_right (Nat.not_lt.mpr (Nat.le_add_left n i)), Nat.add_sub_cancel]
  exact ⟨e, IsEmbedding.of_comp he hf (hfg.id ▸ IsEmbedding.id), f, hf, hfg⟩

/-- On a countable power, one can test properties inherited by retracts on neighbourhoods. -/
theorem HasNeighbourhoods.on_power {P : Set (ℕ → X) → Prop} {Q : Prop}
    (h : HasNeighbourhoods P) (hempty : IsEmpty (ℕ → X) → Q)
    (hsub : ∀ S : Set (ℕ → X), P S → ∀ e : (ℕ → X) → S, IsEmbedding e →
      ∀ f : S → (ℕ → X), Continuous f → Function.LeftInverse f e → Q) : Q := by
  rcases isEmpty_or_nonempty (ℕ → X) with he | hx
  · exact hempty he
  obtain ⟨x⟩ := hx
  obtain ⟨S, hs, hp⟩ := h.out x
  obtain ⟨e, he, f, hf, hfe⟩ := countablePower_retract_nhds hs
  exact hsub S hp e he f hf hfe

/-- A locally second countable countable power is second countable. -/
theorem LocallySecondCountableSpace.power (h : LocallySecondCountableSpace (ℕ → X)) :
    SecondCountableTopology (ℕ → X) :=
  h.on_power (fun _ ↦ inferInstance) fun _ _ _ he _ _ _ ↦ he.secondCountableTopology

/-- A local countable k-network suffices on a countable power. -/
theorem LocallyCountableKNetwork.power (h : LocallyCountableKNetwork (ℕ → X)) :
    CountableKNetwork (ℕ → X) :=
  h.on_power (fun _ ↦ CountableKNetwork.of_secondCountable) fun _ _ _ he _ _ _ ↦
    CountableKNetwork.of_isInducing he.isInducing

/-- A local countable network suffices on a countable power. -/
theorem LocallyCountableNetwork.power (h : LocallyCountableNetwork (ℕ → X)) :
    CountableNetwork (ℕ → X) :=
  h.on_power (fun _ ↦ CountableNetwork.of_countable) fun _ _ _ he _ _ _ ↦
    CountableNetwork.of_isInducing he.isInducing

/-- A locally separable countable power is separable. -/
theorem LocallySeparableSpace.power (h : LocallySeparableSpace (ℕ → X)) :
    SeparableSpace (ℕ → X) :=
  h.on_power (fun _ ↦ inferInstance) fun _ _ _ _ _ hf hs ↦
    hs.surjective.denseRange.separableSpace hf

/-- On a countable power the local countable chain condition is global. -/
theorem LocallyCCCSpace.power (h : LocallyCCCSpace (ℕ → X)) :
    HasCountableChainCondition (ℕ → X) :=
  h.on_power (fun _ ↦ countableChainCondition_of_separableSpace) fun _ hp _ _ _ hf hs ↦
    ccc_of_continuous_surjective hf hs.surjective hp

/-- A locally Lindelöf countable power is Lindelöf. -/
theorem LocallyLindelofSpace.power (h : LocallyLindelofSpace (ℕ → X)) :
    LindelofSpace (ℕ → X) := by
  refine h.on_power (fun _ ↦ inferInstance) fun S hp _ _ f hf hs ↦ ?_
  have := isLindelof_iff_lindelofSpace.mp hp
  refine ⟨?_⟩
  simpa only [image_univ, hs.surjective.range_eq] using isLindelof_univ.image hf

/-- A locally σ-compact countable power is σ-compact. -/
theorem LocallySigmaCompactSpace.power (h : LocallySigmaCompactSpace (ℕ → X)) :
    SigmaCompactSpace (ℕ → X) := by
  refine h.on_power (fun _ ↦ inferInstance) fun S hp _ _ f hf hs ↦ ?_
  have := isSigmaCompact_iff_sigmaCompactSpace.mp hp
  rw [← isSigmaCompact_univ_iff]
  simpa only [image_univ, hs.surjective.range_eq] using isSigmaCompact_univ.image hf

end TopologyByExample
