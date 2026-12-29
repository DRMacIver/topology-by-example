/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Base

/-!
# Finite spherical surfaces

A closed triangulated surface of Euler characteristic two can be specified by four
conditions on its faces. The connectivity condition tests cuts in the dual graph.
It says that every proper nonempty collection of triangles leaves an edge exposed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

/-- A pure two-dimensional complex with paired edges, connected dual graph
and Euler characteristic two. -/
structure SphericalSurface {V : Type*} [Finite V] (K : PreAbstractSimplicialComplex V) :
    Prop where
  /-- Each face belongs to a triangle. -/
  pure : ∀ t ∈ K, ∃ s ∈ K, s.card = 3 ∧ t ⊆ s
  /-- Each edge belongs to two triangles. -/
  paired : ∀ e ∈ cells K 2, (above (cells K 3) e).card = 2
  /-- The dual graph is connected. -/
  connected : ∀ A : Finset (Finset V), A ⊆ cells K 3 → A.Nonempty → A ≠ cells K 3 →
    ∃ e ∈ cells K 2, (above A e).card = 1
  /-- Euler's formula. -/
  euler : (cells K 1).card + (cells K 3).card = (cells K 2).card + 2

end TopologyByExample.PL
