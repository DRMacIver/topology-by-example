/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Slice.Induced
public import TopologyByExample.Theorems.Transversal.Slice.Network

/-!
# The two transversal dichotomies on the space of slices

The countable k-network gives countable cs*-character. Thus the partial
dichotomy and even the unrestricted full dichotomy hold, while convergence
on the grid is governed by a separate finiteness test for each slice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Slice

/-- The grid comprises all points other than the distinguished one. -/
theorem range_p : range p = {x}ᶜ := by
  ext z
  refine ⟨by rintro ⟨d, rfl⟩; exact point_ne d, ?_⟩
  cases z with
  | none => exact fun h ↦ (h rfl).elim
  | some d => exact fun _ ↦ ⟨d, rfl⟩

/-- The full dichotomy holds even for overlapping rows. -/
theorem unrestricted : UnrestrictedFullTransversalDichotomy Space :=
  unrestricted_of_csStar csStar

/-- The full transversal dichotomy on the space of slices. -/
theorem full : FullTransversalDichotomy Space := unrestricted.full

/-- The partial transversal dichotomy on the space of slices. -/
theorem partialDichotomy : PartialTransversalDichotomy Space :=
  (CountableCsStar.transversal csStar).2

/-- A countable Hausdorff Fréchet space with a countable k-network and
a prescribed convergence test on its grid of isolated points. -/
theorem exists_space :
    ∃ (X : Type) (_ : TopologicalSpace X) (z : X) (f : D → X),
      Countable X ∧ T2Space X ∧ FrechetUrysohnSpace X ∧
      ¬IsOpen ({z} : Set X) ∧ (∀ w, w ≠ z → IsOpen ({w} : Set X)) ∧
      CountableKNetwork X ∧ CountableCsStar X ∧ UnrestrictedFullTransversalDichotomy X ∧
      PartialTransversalDichotomy X ∧ Injective f ∧ range f = {z}ᶜ ∧
      ∀ A, Converges z (f '' A) ↔ ∀ n, {k | ∃ m, ((n, k), m) ∈ A}.Finite :=
  ⟨Space, inferInstance, x, p, countable, t2, frechet, not_isolated, isolated,
    countableKNetwork, csStar, unrestricted, partialDichotomy, injective, range_p, converges_iff⟩

end TopologyByExample.Alpha.Transversal.Slice
