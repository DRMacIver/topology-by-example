/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Fourth.Selection
public import TopologyByExample.Theorems.FrechetAlpha
public import TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaTiming.Bound
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The fourth α-gap with the full transversal dichotomy

Under 𝔭 = 𝔠 a tall almost disjoint family with the escape property
yields a countably infinite Hausdorff example with one nonisolated
point. It has α₄ and the full dichotomy but fails α₃ and the partial
dichotomy. Even its countable power is strongly Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open scoped Cardinal

namespace TopologyByExample.Alpha.Transversal.Sparse

open TopologyByExample.Alpha.Matrix Timing PowerMatrices CardinalCharacteristics

variable {F : Set (Set D)}

/-- Realize the finite-union plan, preserving cofinite amalgamation on
all arrays whose union lies in the ideal. -/
theorem Fourth.realize (h : ThinFamily F) (hp : pseudoIntersectionNumber = 𝔠) :
    ∃ m : Data, m.plan = Fourth.plan h ∧ Amalgamates m := by
  obtain ⟨m, he, hm, -⟩ := Timing.realize hp (Fourth.plan h) rfl _
    (Timing.Bound.feasible _ rfl)
  exact ⟨m, he, hm⟩

/-- A countable Hausdorff example with exactly one nonisolated point.
On every array admitting full selection after each thinning, a single
converging set almost contains every row. Another disjoint array has
only finite sets of indices admitting even infinite capture. -/
theorem ThinFamily.fourth_model (h : ThinFamily F) (hp : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Timing.Model x ∧ Infinite X ∧
      StronglyFrechetUrysohn X ∧ FanTightness .one X ∧ ¬StrictlyFrechetUrysohn X ∧
      Space .four X ∧ ¬Space .three X ∧ FullTransversalDichotomy X ∧
      ¬PartialTransversalDichotomy X ∧
      (∀ s, Rows x s → (HasFull x s ↔ univ ∈ rowIdeal .cofinite x s)) ∧
      ∃ s, Rows x s ∧ Pairwise (Disjoint on s) ∧
        rowIdeal .cofinite x s = {I | I.Finite} ∧ rowIdeal .infinite x s = {I | I.Finite} := by
  obtain ⟨m, he, hm⟩ := Fourth.realize h hp
  have hx := Timing.model m
  have := hx.frechet
  have h₄ : Space .four (PowerMatrices.Point m) := positive_of_plan m he
  have hn : ¬Space .three (PowerMatrices.Point m) := negative_of_plan m he
  exact ⟨_, _, corner m, hx, inferInstanceAs (Infinite D),
    StronglyFrechetUrysohn.of_alphaFour, FanTightness.of_frechet_alphaFour h₄,
    fun hs ↦ hn (two_three hs.alphaTwo), h₄, hn,
    (full_iff_at hx.isolated).mpr (Fourth.fullAt h he hm),
    fun ht ↦ hn (three_of_four_partial h₄ ht), fun _ ↦ Fourth.hasFull_iff h he hm,
    row, Timing.rows m, disjoint_rows, Fourth.standard_ideals h he⟩

/-- One point witnesses the fourth gap together with the full dichotomy. -/
theorem ThinFamily.fourth_point (h : ThinFamily F) (hp : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      FullAt x ∧ Selects .four x ∧ ¬Selects .three x := by
  obtain ⟨X, t, x, hx, -, -, -, -, h₄, hn, hf, -⟩ := h.fourth_model hp
  exact ⟨X, t, x, hf.out x, h₄.out x, mt (space_iff_at hx.isolated .three).mpr hn⟩

end TopologyByExample.Alpha.Transversal.Sparse
