/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofiniteLayerTransfers
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.RadialMore

/-!
# Cantor space with a countably infinite cofinite layer

The old space and the new singletons form a countable closed partition
even though all nonempty open sets contain almost all new points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.CantorCountableLayer

open CofiniteLayer

/-- Cantor space with a countably infinite cofinite layer. -/
abbrev Space := CofiniteLayer (ℕ → Bool) ℕ

theorem nontrivial : Nontrivial Space :=
  ⟨fresh 0, fresh 1, fun he ↦ Nat.zero_ne_one (fresh.inj he)⟩

/-- Every two nonempty open sets meet in the added layer. -/
theorem hyperconnected : PreirreducibleSpace Space := CofiniteLayer.hyperconnected

/-- The original Cantor space embeds as a closed subspace. -/
theorem cantor : ContainsCantorSet Space := ⟨old, closed_old.isEmbedding⟩

/-- The old copy and all new singletons give a nontrivial closed partition. -/
theorem not_sigmaConnected : ¬RadialMore.SigmaConnected Space := by
  intro h
  let f : Space → ℕ
    | old _ => 0
    | fresh n => n + 1
  have hc (n) : IsClosed {x | f x = n} := by
    cases n with
    | zero =>
      have he : {x | f x = 0} = range old := by
        ext x
        cases x <;> simp [f]
      rw [he]
      exact closed_old.isClosed_range
    | succ n =>
      have he : {x | f x = n + 1} = {fresh n} := by
        ext x
        cases x <;> simp [f]
      rw [he]
      exact isClosed_singleton
  exact Nat.zero_ne_one (h.out f hc (old fun _ ↦ false) (fresh 0))

end TopologyByExample.CantorCountableLayer
