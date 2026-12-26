/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ByRecipe
public import TopologyByExample.Forcing.Boolean.Strict

/-!
# Proof rules for building recipes

A continuation may use existential choices made after seeing the generic.
Work in Prop until the witnesses for a step have been chosen. This avoids
eliminating existentials into the data of the remaining recipe.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace CTM

variable {M : CTM.{u}} {φ : CTM.{u} → Prop} {n : ℕ}

/-- Use a strict step as the last step of a construction. -/
theorem Next.recipe (h : M.Next φ) : Nonempty (Recipe φ 1 M) := by
  obtain ⟨P, hp⟩ := h
  exact ⟨.single P hp⟩

/-- A final forcing which splits everywhere and establishes the goal. -/
theorem Next.of_splits (P : ForcingPoset M.carrier) (h : P.Splits)
    (hf : ∀ G (hG : IsGeneric P G), φ (M.extend P hG)) : M.Next φ :=
  ⟨P, fun G hG => ⟨h.strict hG, hf G hG⟩⟩

/-- Start a construction, postponing all later choices. -/
theorem Recipe.prepend (P : ForcingPoset M.carrier)
    (hs : ∀ G (hG : IsGeneric P G), M.carrier ⊂ (M.extend P hG).carrier)
    (k : ∀ G (hG : IsGeneric P G), Nonempty (Recipe φ n (M.extend P hG))) :
    Nonempty (Recipe φ (n + 1) M) :=
  ⟨.step P hs (fun G hG => (k G hG).some)⟩

/-- Prepend a forcing having incompatible refinements below each condition. -/
theorem Recipe.split (P : ForcingPoset M.carrier) (hs : P.Splits)
    (k : ∀ G (hG : IsGeneric P G), Nonempty (Recipe φ n (M.extend P hG))) :
    Nonempty (Recipe φ (n + 1) M) :=
  Recipe.prepend P (fun _ hG => hs.strict hG) k

/-- Restrict a uniform construction to a stronger class of grounds. -/
theorem Builds.pre {α β : CTM.{u} → Prop} (h : Builds α φ) (k : ∀ N, β N → α N) :
    Builds β φ := by
  obtain ⟨n, hn⟩ := h
  exact ⟨n, fun N hb => hn N (k N hb)⟩

end CTM

end TopologyByExample.Forcing
