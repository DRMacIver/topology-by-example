/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Ellentuck.Silver
public import TopologyByExample.Theorems.AlphaPairs
public import TopologyByExample.Theorems.MengerNotHurewicz

/-!
# Colouring infinite sets by convergence of the paired diagonal

If every infinite set contains the indices of some good paired diagonal,
the Baire property in the Ellentuck topology upgrades this to convergence
of a whole upper triangle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

open Ellentuck

/-- Increasing enumeration as a map from the Ellentuck space. -/
def enumeration (A : Ellentuck) := ScaleSets.supportEnum (toCantor A)

/-- Each output coordinate depends only on a finite initial segment. -/
theorem continuous_enumeration : Continuous enumeration :=
  ScaleSets.continuous_supportEnum.comp continuous_toCantor

/-- The enumeration is strictly increasing. -/
theorem enumeration_strictMono (A : Ellentuck) : StrictMono (enumeration A) :=
  ScaleSets.strictMono_supportEnum _

/-- All elements are listed. -/
theorem enumeration_range (A : Ellentuck) : range (enumeration A) = val A :=
  (ScaleSets.range_supportEnum (toCantor A)).trans (support_characteristic A)

/-- Uniqueness of the increasing enumeration. -/
theorem enumeration_of_strictMono {t : ℕ → ℕ} (ht : StrictMono t) :
    enumeration ⟨range t, infinite_range_of_injective ht.injective⟩ = t :=
  ScaleSets.eq_of_strictMono_of_range_eq (enumeration_strictMono _) ht (enumeration_range _)

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → ℕ → X}

/-- The infinite sets giving a convergent paired diagonal. -/
def pairColor (x : X) (s : ℕ → ℕ → X) : Set Ellentuck :=
  {A | Tendsto (paired s (enumeration A)) atTop (𝓝 x)}

/-- A homogeneous refinement of an arbitrary infinite set gives a
triangle, provided the negative colour is nowhere homogeneous. -/
theorem triangle_of_baireMeasurableSet
    (hb : BaireMeasurableSet (pairColor x s))
    (hg : ∀ M : Set ℕ, M.Infinite → ∃ t : ℕ → ℕ, StrictMono t ∧
      range t ⊆ M ∧ Tendsto (paired s t) atTop (𝓝 x)) {A : Set ℕ} (ha : A.Infinite) :
    ∃ M ⊆ A, M.Infinite ∧ Triangle x s M := by
  obtain ⟨M, hm, hi, h⟩ := (completelyRamsey_of_baireMeasurableSet hb).ramsey A ha
  rcases h with h | h
  · refine ⟨M, hm, hi, triangle_iff_paired.mpr fun t ht hr ↦ ?_⟩
    have hp := h ⟨range t, infinite_range_of_injective ht.injective⟩ hr
    change Tendsto (paired s (enumeration ⟨range t, _⟩)) atTop (𝓝 x) at hp
    rwa [enumeration_of_strictMono ht] at hp
  obtain ⟨t, ht, hr, hl⟩ := hg M hi
  refine (h ⟨range t, infinite_range_of_injective ht.injective⟩ hr ?_).elim
  change Tendsto (paired s (enumeration ⟨range t, _⟩)) atTop (𝓝 x)
  rwa [enumeration_of_strictMono ht]

end TopologyByExample.Alpha
