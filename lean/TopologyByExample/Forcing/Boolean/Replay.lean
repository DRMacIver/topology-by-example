/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Builds

/-!
# Replaying an entire recipe on Boolean completions

Check both the uniform branching construction and its runs. Every step uses
the positive part of the internal completion of the original poset. The
concrete history witnesses strictness at every intermediate model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace CTM

/-- The forcing of a stage is the canonical Boolean presentation of some poset. -/
def IsCompletion (M : CTM.{u}) (Q : ForcingPoset M.carrier) : Prop :=
  ∃ P : ForcingPoset M.carrier, Q = P.booleanPoset

variable {φ : CTM.{u} → Prop} {n : ℕ} {M N : CTM.{u}}

/-- Every branch at every step uses a Boolean presentation. -/
def Recipe.IsBoolean {n : ℕ} {M : CTM.{u}} : Recipe φ n M → Prop
  | .done _ => True
  | .step P _ k => IsCompletion _ P ∧ ∀ G (hG : IsGeneric P G), (k G hG).IsBoolean

/-- A concrete run with a strict Boolean step at every stage. -/
def History.StrictBoolean {M N : CTM.{u}} : History M N → Prop
  | .nil _ => True
  | @History.cons W V _ s t =>
    W.carrier ⊂ V.carrier ∧ W.IsCompletion s.poset ∧ t.StrictBoolean

/-- A Boolean recipe can be run with all intermediate witnesses retained. -/
theorem Recipe.IsBoolean.run {r : Recipe φ n M} (h : r.IsBoolean) :
    ∃ N, φ N ∧ ∃ t : History M N, t.length = n ∧ t.StrictBoolean := by
  induction r with
  | done hg => exact ⟨_, hg, .nil _, rfl, trivial⟩
  | @step W n P hs _ ih =>
    obtain ⟨G, hG, _⟩ := exists_generic W P P.one_mem_P
    obtain ⟨N, hN, t, ht, hB⟩ := ih G hG (h.2 G hG)
    exact ⟨N, hN, .cons (.ofGeneric W P hG) t, congrArg Nat.succ ht, hs G hG, h.1, hB⟩

private theorem boolean_cast (h : M = N) (r : Recipe φ n N) (hr : r.IsBoolean) :
    (Eq.mpr (congrArg (Recipe φ n) h) r).IsBoolean := by
  subst M
  exact hr

theorem Recipe.boolean_isBoolean (r : Recipe φ n M) : r.boolean.IsBoolean := by
  induction r with
  | done => exact trivial
  | @step W n P _ k ih =>
    refine ⟨⟨P, rfl⟩, fun H hH => ?_⟩
    exact boolean_cast (P.booleanEmbedding_dense.extend_preimage hH).symm _
      (ih _ (P.booleanEmbedding.preimage_isGeneric hH))

/-- The length stays uniform across grounds when every step is completed. -/
theorem Builds.boolean {α : CTM.{u} → Prop} (h : Builds α φ) :
    ∃ n : ℕ, ∀ M, α M → ∃ r : Recipe φ (n + 1) M, r.IsBoolean := by
  obtain ⟨n, hn⟩ := h
  refine ⟨n, fun W hW => ?_⟩
  obtain ⟨r⟩ := hn W hW
  exact ⟨r.boolean, r.boolean_isBoolean⟩

end CTM

end TopologyByExample.Forcing
