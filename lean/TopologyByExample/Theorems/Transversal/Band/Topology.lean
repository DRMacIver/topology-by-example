/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Basic
public import TopologyByExample.Theorems.Transversal.Apex
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The one-point topology for the scale tests

A set that fails a test has an infinite subset meeting each good set
only finitely often. We can thus prescribe the good sets as exactly
the sets converging to the origin.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

open Topology

/-- The origin of the grid. -/
def origin : D := ((0, 0), 0)

/-- Only the origin has a neighbourhood condition. -/
@[instance_reducible] def top (f : BoundingIndex → ℕ → ℕ) : TopologicalSpace D :=
  Apex.top origin (Good f)

variable {f : BoundingIndex → ℕ → ℕ} {A : Set D}

theorem isolated (f : BoundingIndex → ℕ → ℕ) (x : D) (hx : x ≠ origin) :
    @IsOpen D (top f) {x} :=
  Apex.isolated origin (Good f) x hx

theorem hausdorff (f : BoundingIndex → ℕ → ℕ) : @T2Space D (top f) :=
  Apex.hausdorff origin (Good f)

theorem frechet (f : BoundingIndex → ℕ → ℕ) : @FrechetUrysohnSpace D (top f) :=
  Apex.frechet origin (Good f)

theorem almostDiscrete (f : BoundingIndex → ℕ → ℕ) : @AlmostDiscreteSpace D (top f) := by
  let p (m : ℕ) : D := ((1, 0), m)
  have hg : Good f (range p) := by
    intro i
    refine (finite_singleton 1).subset ?_
    rintro n ⟨k, m, ⟨u, h⟩, -, -⟩
    exact (congrArg (fun x : D ↦ x.1.1) h).symm
  exact Apex.almost origin (Good f) hg
    (infinite_range_of_injective (fun _ _ h ↦ congrArg Prod.snd h))

theorem Good.converges (h : Good f A) : @Converges D (top f) origin A :=
  Apex.converges origin (Good f) h

/-- A failed test gives a convergent-set obstruction by choosing one
exception at each of infinitely many distinct first coordinates. -/
theorem converges_iff :
    @Converges D (top f) origin A ↔ Good f A := by
  refine ⟨fun ha i ↦ ?_, Good.converges⟩
  let := top f
  let S := {n | ∃ k m, ((n, k), m) ∈ A ∧ k ≤ f i n ∧ f i (n + 1) < m}
  choose! k m hm using show ∀ n ∈ S, ∃ k m,
    ((n, k), m) ∈ A ∧ k ≤ f i n ∧ f i (n + 1) < m from fun _ h ↦ h
  let p (n : ℕ) : D := ((n, k n), m n)
  let U := (p '' S)ᶜ ∪ {origin}
  have ho : IsOpen U := by
    intro _ B hb
    refine ((hb i).image p).subset ?_
    intro z hz
    obtain ⟨n, hn, rfl⟩ := not_not.mp (fun h ↦ hz.2 (.inl h) : ¬z ∉ p '' S)
    exact ⟨n, ⟨k n, m n, hz.1, (hm n hn).2⟩, rfl⟩
  have hf := (ha U (ho.mem_nhds (.inr rfl))).union (finite_singleton origin)
  refine (hf.image (fun z ↦ z.1.1)).subset fun n hn ↦ ⟨p n, ?_, rfl⟩
  by_cases he : p n = origin
  · exact .inr he
  exact .inl ⟨(hm n hn).1, (not_or.mpr ⟨not_not.mpr (mem_image_of_mem p hn), he⟩)⟩

end TopologyByExample.Alpha.Transversal.Band
