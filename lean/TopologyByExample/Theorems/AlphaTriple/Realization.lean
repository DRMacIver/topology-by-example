/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Endpoints
public import TopologyByExample.Theorems.AlphaTriple.Refine
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Simultaneous realization of three row ideals

Under 𝔭 = 𝔠 the elementary ideal laws and inclusions are sufficient.
A single countable example realizes all compatible α-properties and
both families of timing rules. If the last ideal is tall even its
countable power is strongly Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal
open scoped Cardinal

namespace TopologyByExample.Alpha.Triple

open Timing CardinalCharacteristics

variable {B H T : Set (Set ℕ)}

/-- For a tall hit ideal we have a realization with a strongly
Fréchet–Urysohn countable power. -/
theorem tall_model (h : pseudoIntersectionNumber = 𝔠) (hc : Nested B H T) (ht : Tall T) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧ Optimal x B H T := by
  by_cases hb : B = univ
  · have hh := hc.infinite_full hb
    rw [hc.hit_full hh, hh, hb]
    exact ⟨_, _, _, Raw.full_model, full_optimal Raw.all_converge
      (Raw.rows ∅ fun _ _ h ↦ h.elim) disjoint_rows⟩
  obtain ⟨m, _, hm⟩ := construct h hc ht hb
  exact ⟨_, _, _, model m, hm.optimal⟩

/-- Every nested triple occurs on a disjoint convergent array in a
countable Hausdorff almost-discrete Fréchet–Urysohn space, with all
compatible selections holding at its nonisolated point. -/
theorem realize (h : pseudoIntersectionNumber = 𝔠) (hc : Nested B H T) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Optimal x B H T := by
  by_cases ht : Tall T
  · obtain ⟨X, t, x, hm, ho⟩ := tall_model h hc ht
    exact ⟨X, t, x, ground_of_model hm, ho⟩
  have hb : B ≠ univ := by
    intro he
    rw [hc.hit_full (hc.infinite_full he)] at ht
    exact ht fun A ha ↦ ⟨A, Subset.rfl, ha, mem_univ _⟩
  have he : Nested B H (enlarged T) :=
    ⟨hc.cofinite, hc.infinite, hc.hit.enlarged, hc.first, hc.second.trans (subset_enlarged _)⟩
  obtain ⟨m, _, hm⟩ := construct h he (tall_enlarged hc.hit) hb
  exact ⟨_, _, _, Raw.ground _ (refined_rows m T),
    (refined_displays hc hm).optimal_of_not_tall ht⟩

/-- A triple can be displayed precisely when it consists of nested
ideals containing all finite sets, allowing full ideals. -/
theorem displays_iff (h : pseudoIntersectionNumber = 𝔠) (B H T : Set (Set ℕ)) :
    (∃ (X : Type) (_ : TopologicalSpace X) (x : X), Displays x B H T) ↔ Nested B H T := by
  constructor
  · rintro ⟨_, _, _, hd⟩
    exact hd.nested
  intro hc
  obtain ⟨X, t, x, -, ho⟩ := realize h hc
  exact ⟨X, t, x, ho.displays⟩

/-- The criterion for occurrence in an α-space, for all five α-properties. -/
theorem space_iff (h : pseudoIntersectionNumber = 𝔠) (B H T : Set (Set ℕ)) (k : Kind) :
    (∃ (X : Type) (_ : TopologicalSpace X) (x : X), Space k X ∧ Displays x B H T) ↔
      Nested B H T ∧ Supports B H T k := by
  constructor
  · rintro ⟨_, _, x, hk, hd⟩
    exact ⟨hd.nested, hd.supports (hk.out x)⟩
  rintro ⟨hc, hk⟩
  obtain ⟨X, t, x, hg, ho⟩ := realize h hc
  exact ⟨X, t, x, (space_iff_at hg.isolated _).mpr ((ho.selects_iff k).mpr hk), ho.displays⟩

end TopologyByExample.Alpha.Triple
