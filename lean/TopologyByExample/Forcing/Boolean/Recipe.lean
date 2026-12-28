/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.History

/-!
# Finite recipes with a changing ground

At each stage a recipe supplies a forcing and a continuation for every generic.
The continuation can use the entire intermediate model. For definiteness
we count only strict extensions. A run produces a witnessed history, and
Boolean completion works one step at a time, preserving the specification.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace CTM

/-- The same forcing changes the model and gives the requested property at every generic. -/
def ForcesStrict (M : CTM.{u}) (P : ForcingPoset M.carrier) (φ : CTM.{u} → Prop) : Prop :=
  ∀ (G : Set ZFSet) (hG : IsGeneric P G),
    M.carrier ⊂ (M.extend P hG).carrier ∧ φ (M.extend P hG)

theorem forcesStrict_boolean_iff (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (φ : CTM.{u} → Prop) :
    M.ForcesStrict P.booleanPoset φ ↔ M.ForcesStrict P φ :=
  (P.booleanEmbedding_dense.forall_generic_iff
    (fun N => M.carrier ⊂ N.carrier ∧ φ N)).symm

/-- A finite uniform construction with fixed length and a specified endpoint property. -/
inductive Recipe (φ : CTM.{u} → Prop) : ℕ → CTM.{u} → Type (u + 1) where
  /-- Already at the endpoint. -/
  | done {M : CTM.{u}} (goal : φ M) : Recipe φ 0 M
  /-- Take a strict step and continue, with the generic available in the continuation. -/
  | step {M : CTM.{u}} {n : ℕ} (P : ForcingPoset M.carrier)
      (strict : ∀ G (hG : IsGeneric P G), M.carrier ⊂ (M.extend P hG).carrier)
      (next : ∀ G (hG : IsGeneric P G), Recipe φ n (M.extend P hG)) :
      Recipe φ (n + 1) M

namespace Recipe

variable {φ ψ : CTM.{u} → Prop} {M : CTM.{u}} {m n : ℕ}

/-- Start a recipe at a single known forcing. -/
def single (P : ForcingPoset M.carrier) (h : M.ForcesStrict P φ) : Recipe φ 1 M :=
  .step P (fun G hG => (h G hG).1) fun G hG => .done (h G hG).2

/-- Continue at every possible endpoint. -/
def bind (r : Recipe φ m M) (k : ∀ N, φ N → Recipe ψ n N) : Recipe ψ (m + n) M := by
  induction r with
  | done h => rw [Nat.zero_add]; exact k _ h
  | step P h _ ih => rw [Nat.succ_add]; exact .step P h ih

/-- Recursively replace every poset by its canonical Boolean presentation. -/
def boolean (r : Recipe φ m M) : Recipe φ m M := by
  induction r with
  | done h => exact .done h
  | @step W n P h _ ih =>
    refine .step P.booleanPoset ?_ ?_
    · exact (P.booleanEmbedding_dense.forall_generic_iff
        (fun N => W.carrier ⊂ N.carrier)).mp h
    · intro H hH
      rw [← P.booleanEmbedding_dense.extend_preimage hH]
      exact ih _ _

/-- A run records all of its intermediate grounds, posets and generics. -/
theorem realise (r : Recipe φ m M) :
    ∃ N, φ N ∧ ∃ t : History M N, t.length = m := by
  induction r with
  | done h => exact ⟨_, h, .nil _, rfl⟩
  | @step W n P _ _ ih =>
    obtain ⟨G, hG, _⟩ := exists_generic W P P.one_mem_P
    obtain ⟨N, hN, t, ht⟩ := ih G hG
    exact ⟨N, hN, .cons (.ofGeneric W P hG) t, congrArg Nat.succ ht⟩

end Recipe

end CTM

end TopologyByExample.Forcing
