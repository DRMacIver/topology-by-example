/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Support

/-!
# A chain retraction onto rational homology

Choose cycle representatives for every homology class and a projection
which on cycles takes the homology class. A chain homotopy measures the
difference between the resulting projection onto representatives and
the identity on chains.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

/-- The cycle condition for ordinary (unaugmented) homology. -/
def ClosedChain {X : Type*} [TopologicalSpace X] : ∀ {n : ℕ}, Ch X n → Prop
  | 0, _ => True
  | n + 1, c => bd X n c = 0

/-- A splitting of the singular chain complex, natural on homology. -/
structure Retraction (X : Type*) [TopologicalSpace X] where
  /-- Projection extending the homology class map on cycles. -/
  proj : ∀ n, Ch X n →ₗ[ℚ] SingularHomology ℚ X n
  /-- Chosen representatives. -/
  rep : ∀ n, SingularHomology ℚ X n →ₗ[ℚ] Ch X n
  /-- Chain homotopy from the identity to projection onto representatives. -/
  hom : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1)
  /-- Representatives have the prescribed class. -/
  proj_rep : ∀ n z, proj n (rep n z) = z
  /-- Every representative is a cycle. -/
  closed_rep : ∀ n z, ClosedChain (rep n z)
  /-- Boundaries have zero class. -/
  proj_bd : ∀ n c, proj n (bd X n c) = 0
  /-- The homotopy identity at degree zero. -/
  zero : ∀ c, bd X 0 (hom 0 c) + rep 0 (proj 0 c) = c
  /-- The homotopy identity in positive degree. -/
  succ : ∀ n c, bd X (n + 1) (hom (n + 1) c) + hom n (bd X n c) +
    rep (n + 1) (proj (n + 1) c) = c
  /-- The homology class of a pushed-forward cycle. -/
  naturality : ∀ (f : C(X, X)) n (c : Ch X n), ClosedChain c →
    proj n (concreteMapChain ℚ f n c) = singularHomologyMap ℚ f n (proj n c)

end TopologyByExample.Lefschetz
