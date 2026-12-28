/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Weights
public import TopologyByExample.Theorems.HlcDimension.Exceptional
public import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Tactic.TypeStar

/-!
# Choosing zero-dimensional levels

Use countably many bumps distinguishing points from closed sets.
The weighted series is small enough for one additional bump to force
an entire neighborhood inside a prescribed open set. On a selected
level, deleting a term from the series separates any given point
from the complement of a neighborhood by a relative clopen set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B : Set X} {𝓑 : Set (Set X)}

variable {ι : Type*}

/-- A family of controlled functions distinguishing points from closed sets. -/
structure Family (f : ι → X → ℝ) : Prop where
  /-- Each function is a controlled bump. -/
  bump : ∀ i, Bump (f i)
  /-- A function with zero value at a point can separate it from
  the complement of any neighborhood. -/
  separates : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ i, f i x = 0 ∧ ∀ y ∉ U, f i y = 1

theorem SeparatorBasis.family [SecondCountableTopology X] (h : SeparatorBasis 𝓑) :
    ∃ f : (countableBasis X × ℕ) → X → ℝ, Family f := by
  have covers (U : countableBasis X) :
      ∃ f : ℕ → X → ℝ, (∀ n, Bump (f n) ∧ ∀ y ∉ U.val, f n y = 1) ∧
        ∀ x ∈ U.val, ∃ n, f n x = 0 := by
    have ho := isOpen_of_mem_countableBasis U.property
    have hn : U.val.Nonempty := ne_empty_iff_nonempty.mp
      fun he ↦ empty_notMem_countableBasis X (he ▸ U.property)
    obtain ⟨K, hk, hc⟩ := h.sequence hn ho Subset.rfl
    choose f hf hz he using fun n ↦ h.bump (h.separated (hk n).1) ho (hk n).2
    refine ⟨f, fun n ↦ ⟨hf n, he n⟩, fun x hx ↦ ?_⟩
    obtain ⟨n, hn'⟩ := hc x hx
    exact ⟨n, hz n x (interior_subset hn')⟩
  choose f hf hz using covers
  refine ⟨fun i ↦ f i.1 i.2, fun i ↦ (hf i.1 i.2).1, fun x V hv hx ↦ ?_⟩
  obtain ⟨U, hu, hxu, huv⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hx hv
  obtain ⟨n, hn⟩ := hz ⟨U, hu⟩ x hxu
  exact ⟨(⟨U, hu⟩, n), hn, fun y hy ↦ (hf _ n).2 y fun h ↦ hy (huv h)⟩

variable {f : ι → X → ℝ}

private theorem zero_level (hf : Family f) {g : X → ℝ} {r : ℝ} {F : Set X}
    (hr : ∀ x ∈ F, g x = r) {w : ι → ℝ} (hw : ∀ i, 0 < w i)
    (hc : ∀ i, Clean (fun x ↦ g x - w i * f i x) F) : ZeroDimensionalSpace F := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hx hu ↦ ?_
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨i, hix, hi⟩ := hf.separates x.val V hv hx
  have hlt : r - w i < g x.val - w i * f i x.val := by
    rw [hr x.val x.property, hix, mul_zero, sub_zero]
    exact sub_lt_self _ (hw i)
  obtain ⟨W, hcW, hxw, hs⟩ := hc i x.val x.property _ hlt
  refine ⟨_, hcW, hxw, fun y hy ↦ ?_⟩
  by_contra hy'
  have h : r - w i < g y.val - w i * f i y.val := hs y.val hy
  rw [hr y.val y.property, hi y.val hy', mul_one] at h
  exact h.false

variable [Countable ι] [SecondCountableTopology X]

/-- Controlled separating families give open neighborhoods with
zero-dimensional frontier. -/
theorem Family.neighborhood (hf : Family f) (x : X) (hv : IsOpen A) (hx : x ∈ A) :
    ∃ U : Set X, IsOpen U ∧ ZeroDimensionalSpace (frontier U) ∧ x ∈ U ∧ U ⊆ A := by
  obtain ⟨i, hi, he⟩ := hf.separates x A hv hx
  obtain ⟨w, g, hw, hg, hb, hc⟩ := weighted hf.bump
  let u (y : X) := f i y + g y
  have hu : Continuous u := (hf.bump i).continuous.add hg
  have hctrl (j : ι) : Controlled (fun y ↦ u y - w j * f j y) := by
    simp only [u, add_sub_assoc]
    exact (hf.bump i).controlled.add (hc j)
  obtain ⟨r, hr, hr', hs⟩ := clean_level hctrl u
  let U := {y | u y < r}
  have hfr : ∀ y ∈ frontier U, u y = r := fun _ hy ↦ frontier_lt_subset_eq hu continuous_const hy
  refine ⟨U, isOpen_lt hu continuous_const, zero_level hf hfr hw (hs _ hfr), ?_, ?_⟩
  · change f i x + g x < r
    rw [hi, zero_add]
    exact (hb x).2.trans_lt hr
  · intro y hy
    by_contra hn
    change f i y + g y < r at hy
    rw [he y hn] at hy
    exact hr'.not_ge ((le_add_of_nonneg_right (hb y).1).trans hy.le)

/-- The small inductive dimension of a second-countable space with the
countable separation property is at most one. -/
theorem SeparatorBasis.ind_le_one (h : SeparatorBasis 𝓑) :
    HasSmallInductiveDimensionLE X 1 := by
  obtain ⟨f, hf⟩ := h.family
  let 𝒰 := {U : Set X | IsOpen U ∧ ZeroDimensionalSpace (frontier U)}
  have hb : IsTopologicalBasis 𝒰 := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx hu ↦ ?_
    obtain ⟨V, hv, hd, hxv, hvu⟩ := hf.neighborhood x hu hx
    exact ⟨V, ⟨hv, hd⟩, hxv, hvu⟩
  exact .succ 1 𝒰 hb (fun _ h ↦ h.2)

end TopologyByExample.HlcDimension
