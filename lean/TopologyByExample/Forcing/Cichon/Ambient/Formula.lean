/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Iteration.UniformForces
public import TopologyByExample.Forcing.FormulaMeta.Expresses

/-!
# A single formula for forcing over any transitive model

The carrier and order of the forcing poset occur as variables. Reindexing the
forcing formula lets us compare forcing before and after an elementary collapse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The uniform forcing argument was revised by Codex (OpenAI's AI model) working under the
direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

namespace Expresses

/-- An internal closed set of names witnesses the predicate of being a name. -/
theorem isName (P t : ℕ) :
    Expresses.{u} (fun _ ρ => IsName (ρ P) (ρ t)) :=
  ⟨.isNameF P t, fun _ _ _ hρ _ ↦ realize_isNameF (hρ P) (hρ t)⟩

/-- For each fixed formula, a first-order definition of forcing uniform in
the model, poset, condition and assignment. -/
theorem uniformForces (φ : ZFFormula) (P le p : ℕ) (σ : ℕ → ℕ) :
    Expresses.{u} (fun N ρ => UniformForces N (ρ P) (ρ le) φ (ρ p) (ρ ∘ σ)) :=
  of_pure (PureFormula.uniformForces φ P le p σ)

end Expresses

end TopologyByExample.Forcing.Reflection
