/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Global
public import TopologyByExample.Forcing.Preservation.CountableDecision

/-!
# Uniform bounds for countable ordinals

If a collection of countable ordinals read by an open code is bounded
in every extension, the ccc already bounds all its possible members
in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {D E p q r α β : ZFSet.{u}}
variable {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- A condition excludes all members from a given ordinal onwards. -/
def Bounds (P : ForcingPoset V) (E p β : ZFSet.{u}) : Prop :=
  ∀ α ∈ aleph1In V, β ⊆ α → Refutes P E p α

/-- The bounding relation is first-order. -/
theorem def_bounds (P : ForcingPoset V) (he : E ∈ V) : Definable2 V (Bounds P E) := by
  have h1 := aleph1In_mem (M := V)
  unfold Bounds
  zfdef [def_refutes P]

/-- If the generic avoids a tail of the code, one condition in the
filter already excludes the whole tail. -/
theorem local_bound (he : E ∈ M.carrier) (hg : IsGeneric P G)
    (hβ : β ∈ aleph1In M.carrier)
    (hb : ∀ α ∈ aleph1In M.carrier, β ⊆ α → ¬ Happens E G α) :
    ∃ p ∈ G, Bounds P E p β := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hv := trans h1 hβ
  have hd : Definable1 M.carrier fun p ↦ Bounds P E p β ∨
      ∃ α ∈ aleph1In M.carrier, β ⊆ α ∧ At E p α := by
    zfdef [def_bounds P he, def_at]
  obtain ⟨p, hp, h | ⟨α, hα, hs, ha⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem hd
    fun q hq _ ↦ by
      by_cases h : Bounds P E q β
      · exact ⟨_, hq, .refl hq, .inl h⟩
      unfold Bounds Refutes at h
      push Not at h
      obtain ⟨α, hα, hs, r, hr, hrq, h⟩ := h
      exact ⟨_, hr, hrq, .inr ⟨_, hα, hs, h⟩⟩
  · exact ⟨_, hp, h⟩
  exact (hb _ hα hs ⟨_, hp, ha⟩).elim

/-- Uniform bound in the ground model. -/
theorem bounded (hc : HasCCC M.carrier P) (he : Code P (aleph1In M.carrier) E)
    (hb : ∀ G, IsGeneric P G → ∃ β ∈ aleph1In M.carrier,
      ∀ α ∈ aleph1In M.carrier, β ⊆ α → ¬ Happens E G α) :
    ∃ β ∈ aleph1In M.carrier, ∀ α ∈ aleph1In M.carrier, β ⊆ α → ∀ p ∈ P.P, ¬ At E p α := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hd : Definable1 M.carrier fun p ↦ ∃ β ∈ aleph1In M.carrier, Bounds P E p β := by
    zfdef [def_bounds P he.mem]
  obtain ⟨D, hD, _, hc, h, hh⟩ := HasCCC.exists_countable_deciding hc hd
    (fun _ _ h ⟨β, hβ, hh⟩ ↦ ⟨_, hβ, fun _ hα hs ↦ (hh _ hα hs).mono h⟩) fun G hg ↦ by
      obtain ⟨β, hβ, h⟩ := hb _ hg
      obtain ⟨p, hp, hb⟩ := local_bound he.mem hg hβ h
      exact ⟨_, hp, _, hβ, hb⟩
  obtain ⟨β, hβ, hu⟩ := exists_countable_bound hD hc (def_bounds P he.mem) h
  refine ⟨_, hβ, fun α hα hle p hp ha ↦ ?_⟩
  obtain ⟨G, hg, hp⟩ := exists_generic M P hp
  obtain ⟨q, hq, hqg⟩ := hh _ hg
  obtain ⟨γ, hγ, hh⟩ := hu q hq
  exact (hh _ hα (fun _ h ↦ hle (sub_stage hβ hγ h))).false he hg.toIsFilter hqg ⟨_, hp, ha⟩

end TopologyByExample.Forcing.CaptureEvents
