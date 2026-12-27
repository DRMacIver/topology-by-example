/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Topology.Order

/-!
# Limit operations and sign separation

Fix an ultrafilter and an operation assigning a limit to each family
indexed by its underlying set. A function into a topological space
preserves these limits if each image family tends to the designated value.
The three conditions below impose connectedness, a nonconstant real
function and a sign separator for every real function preserving limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.SignLimits

/-- A function sends each designated limit to a limit of the image family. -/
def Preserves {ι X Y : Type} [TopologicalSpace Y] (D : Ultrafilter ι)
    (L : (ι → X) → X) (f : X → Y) : Prop :=
  ∀ x : ι → X, Tendsto (f ∘ x) D (𝓝 (f (L x)))

/-- An operation of taking limits for a free ultrafilter, with connectedness
and sign separation formulated solely in terms of those limits. -/
structure Data (ι : Type) (D : Ultrafilter ι) (X : Type) where
  /-- The ultrafilter is free. -/
  free : (D : Filter ι) ≤ cofinite
  /-- A choice of limit for each family in the set. -/
  lim : (ι → X) → X
  /-- Every binary function preserving limits is constant. -/
  connected : ∀ f : X → Bool, Preserves D lim f → ∀ x y, f x = f y
  /-- Some real function preserving limits is nonconstant. -/
  varied : ∃ f : X → ℝ, Preserves D lim f ∧ ∃ x y, f x ≠ f y
  /-- Each such real function admits a sign separator preserving limits. -/
  signs : ∀ f : X → ℝ, Preserves D lim f → ∃ g : X → ℝ,
    Preserves D lim g ∧ (∀ x, 0 < f x → g x = 1) ∧ (∀ x, f x < 0 → g x = -1)

end TopologyByExample.SignLimits
