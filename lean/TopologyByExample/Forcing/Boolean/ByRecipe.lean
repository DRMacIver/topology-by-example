/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Replay

/-!
# Existential construction certificates

A client can leave the ground and number of steps implicit while proving
a whole conjunction in one extension. Only hide the ground at the boundary
where all subsequent steps can use the resulting model alone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace CTM

/-- A strictly increasing construction of positive finite length, allowing
the forcing at each stage to depend on all earlier generic choices. -/
def ByRecipe (φ : CTM.{u} → Prop) : Prop :=
  ∃ (M : CTM.{u}) (n : ℕ), Nonempty (Recipe φ (n + 1) M)

variable {M : CTM.{u}} {n : ℕ} {α φ ψ : CTM.{u} → Prop}

theorem Recipe.byRecipe (r : Recipe φ (n + 1) M) : ByRecipe φ :=
  ⟨M, n, ⟨r⟩⟩

theorem Next.byRecipe (h : M.Next φ) : ByRecipe φ := by
  obtain ⟨P, hP⟩ := h
  exact (Recipe.single P hP).byRecipe

theorem Builds.byRecipe (h : Builds α φ) (hM : α M) : ByRecipe φ := by
  obtain ⟨n, hn⟩ := h
  exact ⟨M, n, hn M hM⟩

theorem ByRecipe.trans (h : ByRecipe φ) (k : Builds φ ψ) : ByRecipe ψ := by
  obtain ⟨M, m, ⟨r⟩⟩ := h
  obtain ⟨n, k⟩ := k
  exact (r.bind (n := n + 1) fun N hN => (k N hN).some).byRecipe

theorem ByRecipe.step (h : ByRecipe φ) (k : ∀ N, φ N → N.Next ψ) : ByRecipe ψ :=
  h.trans (.single k)

theorem ByRecipe.mono (h : ByRecipe φ) (k : ∀ N, φ N → ψ N) : ByRecipe ψ := by
  obtain ⟨_, _, ⟨r⟩⟩ := h
  exact (r.bind (n := 0) fun N hN => .done (k N hN)).byRecipe

/-- A successful construction can always be replayed by Boolean forcings. -/
theorem ByRecipe.boolean (h : ByRecipe φ) :
    ∃ (M : CTM.{u}) (n : ℕ) (r : Recipe φ (n + 1) M), r.IsBoolean := by
  obtain ⟨M, n, ⟨r⟩⟩ := h
  exact ⟨M, n, _, r.boolean_isBoolean⟩

/-- Realise a construction, keeping a strict Boolean history. -/
theorem ByRecipe.realise (h : ByRecipe φ) :
    ∃ M N : CTM.{u}, φ N ∧ ∃ t : History M N, 0 < t.length ∧ t.StrictBoolean := by
  obtain ⟨M, n, r, hr⟩ := h.boolean
  obtain ⟨N, hN, t, ht, hb⟩ := hr.run
  exact ⟨M, N, hN, t, ht.symm ▸ Nat.succ_pos n, hb⟩

theorem ByRecipe.exists_model (h : ByRecipe φ) : ∃ N : CTM.{u}, φ N := by
  obtain ⟨_, N, hN, _⟩ := h.realise
  exact ⟨N, hN⟩

end CTM

end TopologyByExample.Forcing
