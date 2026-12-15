/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.UrysohnsLemma

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.WeakDimension`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: WeakDimension/Separation.lean
section _Consolidated_001

/-!
# Countable families of continuous separators

An open cover of the complement of the diagonal yields countably many
continuous functions that separate ordered pairs of distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

/-- A compact metrizable space admits a countable family of continuous real-valued functions
taking the values zero and one on any prescribed ordered pair of distinct points. -/
theorem exists_separators (X : Type) [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X] :
    ∃ t : ℕ → X → ℝ, (∀ j, Continuous (t j)) ∧
      ∀ x y : X, x ≠ y → ∃ j, t j x = 0 ∧ t j y = 1 := by
  let S : Set (X × X) := {p | p.1 ≠ p.2}
  let U (f : C(X, ℝ)) : Set (X × X) :=
    (fun p : X × X ↦ f p.1) ⁻¹' Iio 0 ∩ (fun p : X × X ↦ f p.2) ⁻¹' Ioi 1
  have hopen (f : C(X, ℝ)) : IsOpen (U f) :=
    (isOpen_Iio.preimage (f.continuous.comp continuous_fst)).inter
      (isOpen_Ioi.preimage (f.continuous.comp continuous_snd))
  have hcover : S ⊆ ⋃ f, U f := by
    rintro ⟨x, y⟩ hxy
    obtain ⟨g, hg₀, hg₁, _⟩ := exists_continuous_zero_one_of_isClosed
      isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hxy)
    let f : C(X, ℝ) :=
      ⟨fun z ↦ 3 * g z - 1, (continuous_const.mul g.continuous).sub continuous_const⟩
    have hx : g x = 0 := hg₀ (mem_singleton x)
    have hy : g y = 1 := hg₁ (mem_singleton y)
    refine mem_iUnion.mpr ⟨f, ?_⟩
    change 3 * g x - 1 < 0 ∧ 1 < 3 * g y - 1
    norm_num [hx, hy]
  obtain ⟨f, hf⟩ := (HereditarilyLindelofSpace.isLindelof S).indexed_countable_subcover
    U hopen hcover
  refine ⟨fun j x ↦ max 0 (min 1 (f j x)),
    fun j ↦ continuous_const.max (continuous_const.min (f j).continuous), fun x y hxy ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hf (show (x, y) ∈ S from hxy))
  have hx : f j x < 0 := hj.1
  have hy : 1 < f j y := hj.2
  refine ⟨j, max_eq_left ((min_le_right _ _).trans hx.le), ?_⟩
  change max 0 (min 1 (f j y)) = 1
  rw [min_eq_left hy.le, max_eq_right zero_le_one]

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_001
