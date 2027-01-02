/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Statement
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.JointProfiles.OneBoundModels
public import TopologyByExample.Forcing.PowerFunction.PowerAleph1
public import TopologyByExample.Forcing.Principles.BorelConjecture
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.MartinAxiom.Sentences
import TopologyByExample.Forcing.Principles.Meagre
import TopologyByExample.Forcing.Sentences.Cardinals
import TopologyByExample.Forcing.Sentences.Reals
import TopologyByExample.Forcing.Universe.Partition

/-!
# The horizontal model of the mixed iteration

We need a single formula for the assertion forced by the horizontal order. The
conjunction can be built directly from the sentences for individual principles
and the uniform definitions of the other properties. This also keeps the
localisation given by the iteration, beyond the cardinal characteristics it implies.

The original profile and transfer arguments were written by Gemini (Google's AI model).
This file was revised by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel UniverseProfile CaptureStart TreePoset FormulaMeta

/-- The cardinal characteristics and localisation obtained in the horizontal model. -/
structure HorProfile (V : Set ZFSet.{u}) [TransitiveModel V] : Prop where
  /-- Borel's conjecture fails. -/
  not_borel : ¬ BorelIn V
  /-- The meagre covering number equals `ℵ₁`. -/
  covering : MeagreCoveringEqAleph1In V
  /-- The bounding number is strictly larger than `ℵ₁`. -/
  not_bounding : ¬ BoundingNumberEqAleph1In V
  /-- The splitting number is strictly larger than `ℵ₁`. -/
  not_splitting : ¬ SplittingNumberEqAleph1In V
  /-- The continuum equals `ℵ₂`. -/
  continuum : ContinuumEqAleph2In V
  /-- `2^ℵ₁ ≥ ℵ₃`. -/
  aleph3_inj : HasInjectionIn V (alephNatIn V 3) (powersetIn V (aleph1In V))
  /-- Localisation below one bound holds. -/
  localization : OneBoundLocalizationIn V

/-- A uniform definition, including the size of the power set of `ω₁`. -/
theorem uniform_horProfile : Uniform.{u} fun V _ _ ↦ HorProfile V := by
  have hb := Uniform.of_sentence (Φ := BoundingNumberEqAleph1In.{u})
    isSentence_boundingNumberEqAleph1Sentence fun _ _ ↦ satisfies_boundingNumberEqAleph1Sentence_iff
  have hs := Uniform.of_sentence (Φ := SplittingNumberEqAleph1In.{u})
    isSentence_splittingNumberEqAleph1Sentence fun _ _ ↦
      satisfies_splittingNumberEqAleph1Sentence_iff
  have hc := Uniform.of_sentence (Φ := fun M _ ↦ ContinuumEqAleph2In.{u} M)
    isSentence_continuumEqAleph2Sentence fun _ _ ↦ satisfies_continuumEqAleph2Sentence_iff
  have h3 : CaptureFormula.Term.{u} fun V _ _ ↦ alephNatIn V 3 := term_cardSuccIn term_aleph2
  have hi : Uniform.{u} fun V _ _ ↦ HasInjectionIn V (alephNatIn V 3)
      (powersetIn V (aleph1In V)) := by uform_auto [h3]
  refine (BorelIn.uniform.not.and (uniform_meagreCovering.and (hb.not.and
    (hs.not.and (hc.and (hi.and OneBoundLocalizationIn.uniform)))))).of_iff fun _ _ _ _ ↦ ?_
  exact ⟨fun ⟨a, b, c, d, e, f, g⟩ ↦ ⟨a, b, c, d, e, f, g⟩,
    fun ⟨a, b, c, d, e, f, g⟩ ↦ ⟨a, b, c, d, e, f, g⟩⟩

/-- `HorProfile V` entails the full nine-property non-tree cell of `withTree`. -/
theorem HorProfile.cell {V : Set ZFSet.{u}} [TransitiveModel V] (h : HorProfile V) :
    (withTree true false true true false true false false).Cell V := by
  have hc := mt chIn_implies_boundingNumberEqAleph1In h.not_bounding
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In h.not_bounding
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h.not_bounding
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hpow : ¬ PowerAleph1EqContinuumIn V := fun hp ↦ by
    have h1 := hasInjectionIn_trans (alephNatIn_mem 3) (powersetIn_mem aleph1In_mem)
      (powersetIn_mem omega_mem) h.aleph3_inj hp
    have h2 := hasInjectionIn_trans (alephNatIn_mem 3) (powersetIn_mem omega_mem)
      aleph2In_mem h1 h.continuum.2
    exact not_hasInjectionIn_cardSuccIn (M := V) aleph2In_mem h2
  constructor <;>
    simp [withTree, hc, hpow, h.not_splitting, h.not_bounding, hd, h.covering, hn,
      h.not_borel, hP]

/-! ### The profile in a larger model with the same countable sets -/

/-- An injection into a power set gives one into the power set computed in a larger model. -/
theorem injection_powersetIn_up {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {a b : ZFSet.{u}} (h : HasInjectionIn V a (powersetIn V b)) (hVW : V ⊆ W) (ha : a ∈ V)
    (hb : b ∈ V) : HasInjectionIn W a (powersetIn W b) :=
  hasInjectionIn_trans (hVW ha) (hVW (powersetIn_mem hb)) (powersetIn_mem (hVW hb))
    (h.in_larger_model hVW) (hasInjectionIn_old_powerset hVW hb)

/-- Let `W` be a larger model with the same countable sets and the same `ω₂` and `ω₃` as `V`. The
parts of the profile of `V` other than those on the bounding and splitting numbers hold in `W`. -/
theorem horProfile_of_fixedCounts {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : FixedCounts V W) (hV : HorProfile V) (h2 : aleph2In W = aleph2In V)
    (h3 : alephNatIn W 3 = alephNatIn V 3) (hb : ¬ BoundingNumberEqAleph1In W)
    (hs : ¬ SplittingNumberEqAleph1In W) : HorProfile W := by
  refine ⟨fun hB ↦ hV.not_borel fun X hX hXs hXz hsm hn hp ↦ ?_, ?_, hb, hs, ?_, ?_,
    SameReals.oneBoundLocalizationIn ⟨h.sub, h.omegaFuns, h.aleph1⟩ hV.localization⟩
  · rw [← h.omegaFuns] at hXs hp
    exact h.down hX (hB X (h.sub hX) hXs (h.aleph1.symm ▸ hXz.in_larger_model h.sub) hsm hn hp)
  · obtain ⟨F, hF, hz, hd, hc⟩ := hV.covering
    exact ⟨F, h.sub hF, h.aleph1.symm ▸ hz.in_larger_model h.sub, hd,
      fun x hx ↦ hc x (h.cantorReals ▸ hx)⟩
  · change HasInjectionIn W (aleph2In W) (powersetIn W ZFSet.omega) ∧
      HasInjectionIn W (powersetIn W ZFSet.omega) (aleph2In W)
    rw [h.reals, h2]
    exact ⟨hV.continuum.1.in_larger_model h.sub, hV.continuum.2.in_larger_model h.sub⟩
  · rw [h3, h.aleph1]
    exact injection_powersetIn_up hV.aleph3_inj h.sub (alephNatIn_mem 3) aleph1In_mem

end TopologyByExample.Forcing.CaptureSymmetry
