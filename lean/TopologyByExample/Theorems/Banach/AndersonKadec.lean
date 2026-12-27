/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactConvex
public import TopologyByExample.Theorems.Banach.CompactModel
public import TopologyByExample.Theorems.Banach.Graph
public import TopologyByExample.Theorems.Banach.BoundaryMatch
public import TopologyByExample.Theorems.Banach.PseudoBoundary

/-!
# The Anderson–Kadec theorem

Model a separable infinite-dimensional Banach space as the lower graph of
a convex function in a compact convex body. Keller's theorem identifies
the body with the Hilbert cube. Matching its absorbing remainder to the
pseudo-boundary identifies the graph with the countable product of lines.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

open Unknot ConvexModel

/-- The complement of any absorbing boundary of a Hilbert cube is a
countable product of real lines. -/
theorem homeomorph_realPower_of_boundary {X : Type*} [TopologicalSpace X]
    {A : Set X} (e : X ≃ₜ Cube) (hb : IsAbsorbingBoundary Aᶜ) :
    Nonempty (A ≃ₜ (ℕ → ℝ)) := by
  obtain ⟨g, hg⟩ := match_boundaries (hb.image e) isAbsorbingBoundary_pseudoBoundary
  let a := e.trans g
  have ha : a '' Aᶜ = pseudoBoundary := by rw [← hg, image_image]; rfl
  have hm (x : X) : x ∈ A ↔ a x ∈ pseudoBoundaryᶜ := by
    rw [mem_compl_iff, ← ha, a.injective.mem_set_image, mem_compl_iff, not_not]
  exact ⟨(a.subtype hm).trans pseudoInteriorReal⟩

/-- The usable form of the compact model criterion. -/
theorem homeomorph_realPower_of_compactConvex {V : Type*} [AddCommGroup V] [Module ℝ V]
    [TopologicalSpace V] [SeparatingDual ℝ V] {K : Set V} [SecondCountableTopology K]
    (hk : IsCompact K) (hc : Convex ℝ K) (hi : ¬ FiniteDimensional ℝ (vectorSpan ℝ K))
    {A : Set K} (hb : IsAbsorbingBoundary Aᶜ) : Nonempty (A ≃ₜ (ℕ → ℝ)) := by
  obtain ⟨e⟩ := compactConvex_homeomorph_hilbertCube hk hc hi
  exact homeomorph_realPower_of_boundary e hb

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E]
  [CompleteSpace E] [NormedAddCommGroup F] [NormedSpace ℝ F] [SeparableSpace F] [CompleteSpace F]

/-- Every separable infinite-dimensional real Banach space is homeomorphic
to the countable product of real lines with the product topology. -/
theorem homeomorph_realPower (hi : ¬ FiniteDimensional ℝ E) :
    Nonempty (E ≃ₜ (ℕ → ℝ)) := by
  obtain ⟨J, hj, hJ⟩ := exists_compact_normingMap E
  obtain ⟨p, hp, hc, hn, he⟩ := hJ.exists_height
  have hr := lt_add_one (p 0)
  obtain ⟨a⟩ := graph_homeomorph hp hc hn hr he
  have hk := body_compact (r := p 0 + 1) hj hn
  let : CompactSpace (body J p (p 0 + 1)) := isCompact_iff_compactSpace.mp hk
  obtain ⟨b⟩ := homeomorph_realPower_of_compactConvex hk (body_convex hc)
    (body_infinite hi hJ.injective hp hr)
    (isAbsorbingBoundary_compl_graph hi hj hJ.injective hp hc hn hr he)
  exact ⟨a.trans b⟩

/-- **Anderson–Kadec theorem**. Any two separable infinite-dimensional
real Banach spaces are homeomorphic. -/
theorem andersonKadec (hi : ¬ FiniteDimensional ℝ E) (hj : ¬ FiniteDimensional ℝ F) :
    Nonempty (E ≃ₜ F) := by
  obtain ⟨e⟩ := homeomorph_realPower hi
  obtain ⟨f⟩ := homeomorph_realPower hj
  exact ⟨e.trans f.symm⟩

end TopologyByExample.Banach
