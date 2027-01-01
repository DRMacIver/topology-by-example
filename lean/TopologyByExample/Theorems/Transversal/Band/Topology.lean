/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Basic
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.FrechetSequentialSets
public import TopologyByExample.Theorems.SmallClasses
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
@[instance_reducible] def top (f : BoundingIndex → ℕ → ℕ) : TopologicalSpace D where
  IsOpen U := origin ∈ U → ∀ S, Good f S → (S \ U).Finite
  isOpen_univ := fun _ S _ ↦ by rw [sdiff_univ]; exact finite_empty
  isOpen_inter U V hu hv := by
    intro ho S hS
    rw [sdiff_inter]
    exact (hu ho.1 S hS).union (hv ho.2 S hS)
  isOpen_sUnion T ht := by
    rintro ⟨U, hu, ho⟩ S hS
    exact (ht U hu ho S hS).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

variable {f : BoundingIndex → ℕ → ℕ} {A : Set D}

theorem isolated (f : BoundingIndex → ℕ → ℕ) (x : D) (hx : x ≠ origin) :
    @IsOpen D (top f) {x} :=
  fun ho ↦ (hx (Eq.symm ho)).elim

theorem hausdorff (f : BoundingIndex → ℕ → ℕ) : @T2Space D (top f) := by
  let := top f
  have hc (x : D) : IsOpen ({x}ᶜ : Set D) :=
    fun _ _ _ ↦ (finite_singleton x).subset fun _ hy ↦ not_not.mp hy.2
  constructor
  intro x y h
  by_cases hx : x = origin
  · exact ⟨{y}ᶜ, {y}, hc y, isolated f y (fun he ↦ h (hx.trans he.symm)),
      h, rfl, disjoint_compl_left⟩
  exact ⟨{x}, {x}ᶜ, isolated f x hx, hc x, rfl, h.symm, disjoint_compl_right⟩

theorem frechet (f : BoundingIndex → ℕ → ℕ) : @FrechetUrysohnSpace D (top f) :=
  @frechet_of_converging_sets D (top f) origin (Good f) fun _ ↦ Iff.rfl

theorem almostDiscrete (f : BoundingIndex → ℕ → ℕ) : @AlmostDiscreteSpace D (top f) := by
  let := top f
  refine ⟨origin, fun ho ↦ ?_, isolated f⟩
  let p (m : ℕ) : D := ((1, 0), m)
  have hg : Good f (range p) := by
    intro i
    refine (finite_singleton 1).subset ?_
    rintro n ⟨k, m, ⟨u, h⟩, -, -⟩
    exact (congrArg (fun x : D ↦ x.1.1) h).symm
  apply infinite_range_of_injective (f := p) (fun _ _ h ↦ congrArg Prod.snd h)
  refine (ho rfl _ hg).subset ?_
  rintro _ ⟨m, rfl⟩
  exact ⟨mem_range_self _, fun h ↦ Nat.one_ne_zero (congrArg (fun x : D ↦ x.1.1)
    (show p m = origin from h))⟩

theorem Good.converges (h : Good f A) : @Converges D (top f) origin A := by
  let := top f
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact (ho hx A h).subset (sdiff_subset_sdiff_right hv)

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
