/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Builds
public import TopologyByExample.Forcing.Boolean.Joint.Canonical
public import TopologyByExample.Forcing.Boolean.Joint.Strict

/-!
# Turning a joint certificate into a recipe

The canonical restriction for the questions together with strictness
is an actual one-step recipe. This works for an arbitrary poset and
is an exact test for that endpoint specification. A continuation can
use the recovered original filter and all of its signed answers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {p : ZFSet.{u}}
  {G : Set ZFSet.{u}} (rs ts : List (Request P))

/-- Endpoint together with the existence of a realizing original
generic. The ground and the original poset remain fixed. -/
def Endpoint (N : CTM.{u}) : Prop :=
  ∃ G, ∃ hg : IsGeneric P G, M.extend P hg = N ∧ Holds rs G

variable (h : value (strict P :: rs) ≠ ⊥)

theorem forcesStrict : M.ForcesStrict (restrict (strict P :: rs) h) (Endpoint rs) := by
  intro H hh
  have hg := recover_generic _ h hh
  have he := extend_recover _ h hh
  obtain ⟨ha, hb⟩ := (holds_cons _ _).mp (recover_holds _ h hh)
  exact ⟨by rw [he]; exact (strict_holds_iff hg).mp ha, _, hg, he.symm, hb⟩

/-- A canonical one-step recipe for all requested signs, requiring
one nonzero value including the strictness test. -/
def recipe : CTM.Recipe (Endpoint rs) 1 M :=
  .single _ (forcesStrict rs h)

/-- No strict witness is lost by using the canonical restriction. -/
theorem next_iff : M.Next (Endpoint rs) ↔ value (strict P :: rs) ≠ ⊥ := by
  refine ⟨?_, fun hv => ⟨_, forcesStrict rs hv⟩⟩
  rintro ⟨Q, hq⟩
  obtain ⟨H, hh, _⟩ := exists_generic M Q Q.one_mem_P
  obtain ⟨hs, G, hg, he, hr⟩ := hq H hh
  rw [← he] at hs
  exact (strict_value_iff rs).mpr ⟨G, hg, hs, hr⟩

/-- Continue with the original generic in hand. The branch sees the
actual extension by that generic, as well as all its signed answers. -/
def continueWith {φ : CTM.{u} → Prop} {n : ℕ}
    (next : ∀ G, ∀ hg : IsGeneric P G, Holds rs G → CTM.Recipe φ n (M.extend P hg)) :
    CTM.Recipe φ (n + 1) M := by
  refine .step (restrict (strict P :: rs) h) (fun H hh => (forcesStrict rs h H hh).1) ?_
  intro H hh
  rw [extend_recover _ h hh]
  exact next _ (recover_generic _ h hh) ((holds_cons _ _).mp (recover_holds _ h hh)).2

/-- Splitting throughout removes the need for a separate strictness test. -/
def recipeOfSplits (hs : P.Splits) (hv : value rs ≠ ⊥) :
    CTM.Recipe (Endpoint rs) 1 M :=
  recipe rs (by rwa [strict_value_of_splits rs hs])

theorem next_iff_of_splits (hs : P.Splits) :
    M.Next (Endpoint rs) ↔ ∃ G, IsGeneric P G ∧ Holds rs G := by
  rw [next_iff, strict_value_of_splits rs hs, value_ne_bot_iff_exists_generic]

end TopologyByExample.Forcing.Joint
