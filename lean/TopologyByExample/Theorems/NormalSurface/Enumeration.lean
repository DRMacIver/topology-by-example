/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Chart
public import TopologyByExample.Theorems.CountableStages
public import Mathlib.Analysis.Real.Cardinality

/-!
# Scheduling the rays and the countable subsets

The continuum hypothesis allows one ray to be introduced and one
countable set to be recorded at each countable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open SpecialAronszajn CountableStages Cardinal Filter Topology

/-- The two enumerations used in the construction. -/
structure Plan where
  /-- Stage at which the ray over each real number appears. -/
  rank : ℝ ≃ Stage
  /-- Countable sequences of points, listed without reference to the topology. -/
  seq : Stage ≃ (ℕ → Point)

theorem plan (h : (𝔠 : Cardinal.{0}) = ℵ₁) : Nonempty Plan := by
  let e : Point ≃ ℝ × ℝ :=
    ⟨fun p ↦ (p.x, p.y), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have hs : #Point = 𝔠 := by
    rw [mk_congr e, mk_prod, mk_real, lift_id, continuum_mul_self]
  have hr : #ℝ = #Stage := by rw [mk_real, h, stages]
  have ht : #Stage = #(ℕ → Point) := by
    rw [stages, mk_arrow, mk_nat, lift_aleph0, lift_id, hs]
    rw [← h, continuum_power_aleph0]
  exact ⟨⟨(Cardinal.eq.mp hr).some, (Cardinal.eq.mp ht).some⟩⟩

namespace Plan

variable (e : Plan)

/-- The chart domain after stage i. -/
def seen (i : Stage) : Set Point := {p | p.y < 0 ∨ e.rank p.x ≤ i}

/-- The chart domain just before stage i. -/
def prior (i : Stage) : Set Point := {p | p.y < 0 ∨ e.rank p.x < i}

/-- The collection to be considered at a stage. -/
def sets (i : Stage) := (fun j ↦ range (e.seq j)) '' Iio i

theorem countable (i : Stage) : (e.sets i).Countable := (countable_Iio i).image _

theorem listed {D : Set Point} (hd : D.Countable) (hne : D.Nonempty) :
    ∃ i, D = range (e.seq i) := by
  obtain ⟨s, rfl⟩ := hd.exists_eq_range hne
  exact ⟨e.seq.symm s, by rw [e.seq.apply_symm_apply]⟩

theorem seen_later {i j : Stage} (h : i < j) : e.seen i ⊆ e.prior j :=
  fun _ hp ↦ hp.imp_right (fun h' ↦ lt_of_le_of_lt h' h)

theorem bound {D : Set Point} (hd : D.Countable) :
    ∃ b : Stage, ∀ p ∈ D, e.rank p.x < b := by
  obtain ⟨b, hb⟩ := bounded (hd.image fun p ↦ e.rank p.x)
  exact ⟨b, fun _ hp ↦ hb (mem_image_of_mem _ hp)⟩

end Plan

end TopologyByExample.NormalSurface
