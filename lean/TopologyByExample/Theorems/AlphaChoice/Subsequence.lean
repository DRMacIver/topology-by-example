/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Uniform
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Uniform tails on a subsequence of disjoint rows

For applications of α₁.₅ we can choose the rows in increasing
order and then retain a whole tail from each selected row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → ℕ → X}

/-- If the whole array is injective, α₁.₅ gives uniform convergence
on a tail of each of infinitely many rows. -/
theorem Selects.uniform_subsequence (h : Selects .half x)
    (hs : ∀ i, Tendsto (s i) atTop (𝓝 x))
    (he : ∀ i j k l, s i j = s k l → i = k ∧ j = l) :
    ∃ φ d : ℕ → ℕ, StrictMono φ ∧
      ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, ∀ j ≥ d i, s (φ i) j ∈ U := by
  have hi (i) : Injective (s i) := fun _ _ h ↦ (he _ _ _ _ h).2
  have hd : Pairwise (Disjoint on (range ∘ s)) := by
    intro i k hn
    refine disjoint_left.mpr ?_
    rintro _ ⟨j, rfl⟩ ⟨l, heq⟩
    exact hn (he i j k l heq.symm).1
  obtain ⟨A, -, -, -, ha, hc⟩ := h (range ∘ s) (fun i ↦ ⟨countable_range _,
    infinite_range_of_injective (hi i), converges_range_of_tendsto (hs i)⟩) fun _ ↦ hd
  let I := {i | (range (s i) \ A).Finite}
  have hh : I ∈ rowIdeal .cofinite x (range ∘ s) := ⟨A, ha, fun _ h ↦ h⟩
  obtain ⟨d, hd⟩ := rowIdeal.uniformTails hs hh
  obtain ⟨φ, hφ, hm⟩ := extraction_of_frequently_atTop
    (show ∃ᶠ i in atTop, i ∈ I from Nat.frequently_atTop_iff_infinite.mpr hc)
  exact ⟨φ, d ∘ φ, hφ, fun U hu ↦ (hφ.tendsto_atTop.eventually (hd U hu)).mono
    fun i h ↦ h (hm i)⟩

end TopologyByExample.Alpha
