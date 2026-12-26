/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SpaceFamilies
import all TopologyByExample.OpenProblems.Resolved.TightModel.Interpolate

/-!
# Countably many requirements on a limiting tuple

Meet increasing finite parts of the requirements, then thin the
resulting sequence. The limit has a single witness sequence for
all the requirements.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

/-- A joint limit with eventual success on a countable list of requirements. -/
theorem eventual (hc : D.Compact) (hw : W ∈ V) (hcw : IsCountableIn V W)
    (hi : I ∈ V) (hci : IsCountableIn V I)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V P)
    (he : ∀ J : Set ZFSet.{u}, J.Finite → (∀ i ∈ J, i ∈ I) →
      ∃ z ∈ D.tuples W, ∀ i ∈ J, P i z) :
    ∃ f ∈ D.strings W, ∃ B ∈ Indices.pool V, ∃ z ∈ D.tuples W, D.Joint W f B z ∧
      ∀ i ∈ I, ∃ n ∈ ZFSet.omega, ∀ k ∈ B, n ∈ k → P i (apply f k) := by
  obtain ⟨g, hg, hG⟩ := hci
  let R (n z : ZFSet.{u}) := ∀ i ∈ I, (∃ j ∈ n, ZFSet.pair i j ∈ g) → P i z
  have hr : Definable2 V R := by unfold R; zfdef [hd]
  obtain ⟨f, hf, hF, h⟩ := Singular.select_rel omega_mem (funsIn_mem hw D.names) hr (by
    intro n hn
    obtain ⟨z, hz, hx⟩ := he _ (initial_finite hG hn) fun _ hi ↦ hi.1
    exact ⟨z, hz, fun _ hi he ↦ hx _ ⟨hi, he⟩⟩)
  have hs : f ∈ D.strings W := (mem_funsIn omega_mem (funsIn_mem hw D.names)).mpr ⟨hf, hF⟩
  obtain ⟨B, hb, hbw, z, hz, hl⟩ := D.extract hc hw hcw hs
    (Indices.mem_pool.mpr ⟨omega_mem, Indices.omega_long⟩)
  exact ⟨f, hs, B, hb, z, hz, hl, fun i hi ↦ ⟨_, apply_mem_codomain hG.1 hi,
    fun k hk hnk ↦ h _ _ (CohenSymmetry.graph hF (hbw hk)) _ hi
      ⟨_, hnk, CohenSymmetry.graph hG.1 hi⟩⟩⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
