/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Recipe

/-!
# Uniform constructions over a class of grounds

A reusable rule starts at any ground satisfying a precondition. It has a
fixed positive length and supplies a continuation for every generic at each
stage. Composing rules retains the common ground and all intermediate data.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace CTM

/-- One proper forcing step, over a specified ground. -/
def Next (M : CTM.{u}) (φ : CTM.{u} → Prop) : Prop :=
  ∃ P : ForcingPoset M.carrier, M.ForcesStrict P φ

/-- A rule from a precondition to a postcondition. The same number of steps
works in every ground satisfying the precondition. -/
def Builds (α φ : CTM.{u} → Prop) : Prop :=
  ∃ n : ℕ, ∀ M, α M → Nonempty (Recipe φ (n + 1) M)

variable {M : CTM.{u}} {α φ ψ : CTM.{u} → Prop}

/-- A changed property certifies strictness. -/
theorem Next.of_change (M : CTM.{u}) (P : ForcingPoset M.carrier) (h : ¬ φ M)
    (hf : ∀ G (hG : IsGeneric P G), φ (M.extend P hG)) : M.Next φ := by
  refine ⟨P, fun G hG => ⟨⟨subset_genericExtension P hG.one_mem, fun hs => ?_⟩, hf G hG⟩⟩
  have he : M = M.extend P hG :=
    eq_of_carrier_eq (Set.Subset.antisymm (subset_genericExtension P hG.one_mem) hs)
  exact h (he.symm ▸ hf G hG)

/-- Keep just the last forcing of a nonempty recipe. -/
theorem Recipe.last {n : ℕ} (r : Recipe φ n M) (h : 0 < n) :
    ∃ N : CTM.{u}, (∃ t : History M N, t.length + 1 = n) ∧ N.Next φ := by
  induction r with
  | done => exact (Nat.lt_irrefl _ h).elim
  | @step W n P h₁ r ih =>
    cases n with
    | zero =>
      refine ⟨W, ⟨.nil _, rfl⟩, P, fun G hG => ⟨h₁ G hG, ?_⟩⟩
      cases r G hG with
      | done hgoal => exact hgoal
    | succ n =>
      obtain ⟨G, hG, _⟩ := exists_generic W P P.one_mem_P
      obtain ⟨N, ⟨t, ht⟩, hN⟩ := ih G hG (Nat.succ_pos _)
      exact ⟨N, ⟨.cons (.ofGeneric W P hG) t, congrArg Nat.succ ht⟩, hN⟩

/-- One strict step over any allowed ground is a uniform construction. -/
theorem Builds.single (h : ∀ M, α M → M.Next φ) : Builds α φ := by
  refine ⟨0, fun M hM => ?_⟩
  obtain ⟨P, hP⟩ := h M hM
  exact ⟨Recipe.single P hP⟩

/-- Compose two rules using their shared intermediate assertion. -/
theorem Builds.trans (h : Builds α φ) (k : Builds φ ψ) : Builds α ψ := by
  obtain ⟨m, h⟩ := h
  obtain ⟨n, k⟩ := k
  refine ⟨m + 1 + n, fun M hM => ?_⟩
  obtain ⟨r⟩ := h M hM
  exact ⟨r.bind (n := n + 1) fun N hN => (k N hN).some⟩

/-- Add a step whose choice may use the entire intermediate model. -/
theorem Builds.step (h : Builds α φ) (k : ∀ N, φ N → N.Next ψ) : Builds α ψ :=
  h.trans (single k)

/-- Keep the same construction and derive more facts at its endpoint. -/
theorem Builds.mono (h : Builds α φ) (k : ∀ N, φ N → ψ N) : Builds α ψ := by
  obtain ⟨m, h⟩ := h
  refine ⟨m, fun M hM => ?_⟩
  obtain ⟨r⟩ := h M hM
  exact ⟨r.bind (n := 0) fun N hN => .done (k N hN)⟩

/-- Starting in any allowed ground gives a uniform final Boolean forcing. -/
theorem Builds.last_boolean (h : Builds α φ) (hM : α M) :
    ∃ N : CTM.{u}, Nonempty (History M N) ∧
      ∃ P : ForcingPoset N.carrier, N.ForcesStrict P.booleanPoset φ := by
  obtain ⟨n, r⟩ := h
  obtain ⟨N, ⟨t, _⟩, P, hP⟩ := (r M hM).some.last (Nat.succ_pos n)
  exact ⟨N, ⟨t.boolean⟩, P, (N.forcesStrict_boolean_iff P φ).mpr hP⟩

end CTM

end TopologyByExample.Forcing
