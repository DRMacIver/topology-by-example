/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Collapse
public import TopologyByExample.Spaces.SnakeDg.Unit
public import TopologyByExample.Theorems.SequentialInverseLimit
import Mathlib.Tactic.TypeStar

/-!
# The chainable resolution

Apply the directed projection criterion first to the coordinate
projections of the tent inverse limit, then to the maps collapsing
all but finitely many stretched intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open SequentialInverseLimit

/-- Sequential inverse limits of copies of a compact chainable space
with surjective bonding maps are chainable. -/
theorem chainable_inverse_limit {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Nonempty X] (f : ℕ → C(X, X)) (hf : ∀ n, Surjective (f n)) (hx : Chainable X) :
    Chainable (Limit (X := fun _ ↦ X) f) := by
  have h : System (projection (X := fun _ ↦ X) f) := by
    refine ⟨surjective_projection _ hf, ?_, fun he ↦ Subtype.ext (funext he)⟩
    intro i j hij x y e
    induction j, hij using Nat.le_induction with
    | base => exact e
    | succ j _ ih =>
      exact ih ((x.property j).symm.trans ((congrArg (f j) e).trans (y.property j)))
  exact h.chainable hx

theorem chainable_base : Chainable Base :=
  chainable_inverse_limit (fun _ ↦ BucketHandle.tent)
    (fun _ ↦ BucketHandle.surjective_tent) chainable_unit

open scoped Classical in
theorem factor_system : System factor :=
  ⟨factor_surjective, @factor_mono, @factor_separates⟩

instance : ConnectedSpace Space := by
  classical
  exact factor_system.connected

/-- The resolution is a chainable continuum. -/
theorem chainable : Chainable Space := by
  classical
  exact factor_system.chainable chainable_base

end TopologyByExample.SnakeDg
