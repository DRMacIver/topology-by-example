/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Legal
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Extend

/-!
# Countable approximations to a family of filters

States are countable consistent sets of steps. An increasing sequence of
states indexed by a countable ordinal can be continued from its union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

/-- All internal countable consistent sets of steps. -/
def states (V : Set ZFSet.{u}) [TransitiveModel V] (S B Ω π : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) :=
  ZFSet.sep (fun C ↦ IsCountableIn V C ∧ Consistent S B Ω π P C)
    (powersetIn V (ZFSet.prod Ω B))

namespace Context

variable (K : Context V S X B Ω π P I)
include K

/-- The state space belongs to the model. -/
theorem states_mem : states V S B Ω π P ∈ V := by
  have hω := omega_mem (M := V)
  apply sep_mem_of_definable _ (powersetIn_mem (prod_mem K.levels.indices K.stored.tests))
  unfold IsCountableIn
  zfdef [K.consistent_def, PartitionForcing.definable_hasInjectionIn (V := V)]

/-- State membership with countability and consistency stated separately. -/
theorem state_iff : C ∈ states V S B Ω π P ↔
    C ∈ V ∧ IsCountableIn V C ∧ Consistent S B Ω π P C := by
  rw [states, ZFSet.mem_sep, mem_powersetIn (prod_mem K.levels.indices K.stored.tests)]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.2.sub⟩, h.2⟩⟩

/-- A singleton approximation. -/
theorem start (hβ : β ∈ Ω) (hb : b ∈ B) (hv : Scheme S B P (row b)) :
    ({ZFSet.pair β b} : ZFSet.{u}) ∈ states V S B Ω π P := by
  have hm := pair_mem (trans K.levels.indices hβ) (trans K.stored.tests hb)
  exact K.state_iff.mpr ⟨singleton_mem hm, isCountableIn_singleton hm, K.singleton hβ hb hv⟩

/-- Add a covering scheme to the current approximation. -/
theorem add (hc : C ∈ states V S B Ω π P) (hβ : β ∈ Ω) (hb : b ∈ B)
    (hv : Scheme S B P (row b)) (he : Covers S π β b C) :
    insert (ZFSet.pair β b) C ∈ states V S B Ω π P := by
  obtain ⟨hC, hc, hcons⟩ := K.state_iff.mp hc
  have hm := pair_mem (trans K.levels.indices hβ) (trans K.stored.tests hb)
  exact K.state_iff.mpr ⟨insert_mem hm hC, isCountableIn_insert hm hC hc,
    K.extend hcons.sub hβ hb hv he⟩

/-- Combine at an indicated higher level. -/
theorem cover (hc : C ∈ states V S B Ω π P) (hβ : β ∈ Ω) (he : ∀ α ∈ dom C, α ⊆ β) :
    ∃ b ∈ B, Scheme S B P (row b) ∧ Covers S π β b C := by
  obtain ⟨hC, hc, hcons⟩ := K.state_iff.mp hc
  exact K.combine hC hc hcons hβ he

/-- Combine at some common level. -/
theorem raise (hc : C ∈ states V S B Ω π P) (hα : α ∈ Ω) :
    ∃ β ∈ Ω, α ⊆ β ∧ ∃ b ∈ B, Scheme S B P (row b) ∧ Covers S π β b C := by
  obtain ⟨hC, hc, hcons⟩ := K.state_iff.mp hc
  obtain ⟨β, hβ, he, hh⟩ := K.levels.above K.stored.tests hC hcons.sub hc hα
  exact ⟨β, hβ, he, K.combine hC hc hcons hβ hh⟩

/-- Unions of countable chains of states are states. -/
theorem union_chain (hA : A ∈ V) (ha : IsCountableIn V A) (hne : ∃ i, i ∈ A)
    (hs : A ⊆ states V S B Ω π P) (he : Capture.Comparable (· ⊆ ·) A) :
    ZFSet.sUnion A ∈ states V S B Ω π P :=
  K.state_iff.mpr ⟨sUnion_mem hA,
    isCountableIn_sUnion_of_isCountableIn hA ha fun _ h ↦ (K.state_iff.mp (hs h)).2.1,
    consistent_of_cover (f := id) hne he (fun _ h ↦ ZFSet.mem_sUnion.mp h)
      fun _ h ↦ (K.state_iff.mp (hs h)).2.2⟩

end Context

end TopologyByExample.Forcing.CaptureGuides
