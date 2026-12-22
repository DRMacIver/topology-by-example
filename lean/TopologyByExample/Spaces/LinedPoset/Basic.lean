/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.UpperLower.CompleteLattice
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Sober
public import TopologyByExample.Theorems.GridProperties

/-!
# Ordered sets with lines attached below

Start with a partially ordered set `P`, with its upper sets as open sets, and a family of upper
sets `R a`. For each index `a` attach a line of points `low a n`, for integers `n`, below the
points of `R a`. The least neighbourhood of `low a n` contains all `low a m` with `n ≤ m`. The
points of the line converge upwards to a limit point `sup a`, and each `low a n` lies below an
isolated point `top a n`.

The lines have no closed points. This removes the minimal points of an ordered set which prevent
closed discrete sets from having disjoint neighbourhoods.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped Filter

namespace TopologyByExample.LinedPoset

variable {A P : Type} [PartialOrder P]

/-- The points of the ordered set, and the points of the attached lines. -/
inductive Space (R : A → UpperSet P)
  /-- A point of the ordered set. -/
  | pt (p : P)
  /-- A point of the line with the given index. -/
  | low (a : A) (n : ℤ)
  /-- The limit of a line. -/
  | sup (a : A)
  /-- The isolated point above one point of the line. -/
  | top (a : A) (n : ℤ)

open Space

variable {R : A → UpperSet P}

/-- The points of the line from `n` on, their limit, and everything attached above them. -/
def ray (R : A → UpperSet P) (a : A) (n : ℤ) : Set (Space R) :=
  {x | match x with
    | pt p => p ∈ R a
    | low b m => b = a ∧ n ≤ m
    | sup b => b = a
    | top b m => b = a ∧ n ≤ m}

/-- The points above a point of the ordered set. -/
def above (R : A → UpperSet P) (p : P) : Set (Space R) := pt '' Ici p

@[simp] theorem pt_mem_ray {a n p} : (pt p : Space R) ∈ ray R a n ↔ p ∈ R a := Iff.rfl
@[simp] theorem low_mem_ray {a b n m} : (low b m : Space R) ∈ ray R a n ↔ b = a ∧ n ≤ m := Iff.rfl
@[simp] theorem sup_mem_ray {a b n} : (sup b : Space R) ∈ ray R a n ↔ b = a := Iff.rfl
@[simp] theorem top_mem_ray {a b n m} : (top b m : Space R) ∈ ray R a n ↔ b = a ∧ n ≤ m := Iff.rfl
@[simp] theorem pt_mem_above {p q} : (pt q : Space R) ∈ above R p ↔ p ≤ q := by simp [above]
@[simp] theorem low_notMem_above {p a n} : (low a n : Space R) ∉ above R p := by simp [above]
@[simp] theorem sup_notMem_above {p a} : (sup a : Space R) ∉ above R p := by simp [above]
@[simp] theorem top_notMem_above {p a n} : (top a n : Space R) ∉ above R p := by simp [above]

theorem ray_anti {a : A} {m n : ℤ} (h : m ≤ n) : ray R a n ⊆ ray R a m := by
  rintro (p | ⟨b, k⟩ | b | ⟨b, k⟩) hx
  · exact pt_mem_ray.2 hx
  · exact low_mem_ray.2 ⟨hx.1, h.trans hx.2⟩
  · exact sup_mem_ray.2 hx
  · exact top_mem_ray.2 ⟨hx.1, h.trans hx.2⟩

instance : TopologicalSpace (Space R) where
  IsOpen U := (∀ p, pt p ∈ U → above R p ⊆ U) ∧ (∀ a n, low a n ∈ U → ray R a n ⊆ U) ∧
    ∀ a, sup a ∈ U → ∃ n, ray R a n ⊆ U
  isOpen_univ := ⟨fun _ _ ↦ subset_univ _, fun _ _ _ ↦ subset_univ _,
    fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun p h ↦ subset_inter (hU.1 p h.1) (hV.1 p h.2),
      fun a n h ↦ subset_inter (hU.2.1 a n h.1) (hV.2.1 a n h.2), fun a h ↦ ?_⟩
    obtain ⟨m, hm⟩ := hU.2.2 a h.1
    obtain ⟨n, hn⟩ := hV.2.2 a h.2
    exact ⟨max m n, subset_inter ((ray_anti (le_max_left _ _)).trans hm)
      ((ray_anti (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun p ⟨U, hU, h⟩ ↦ ((hS U hU).1 p h).trans (subset_sUnion_of_mem hU),
      fun a n ⟨U, hU, h⟩ ↦ ((hS U hU).2.1 a n h).trans (subset_sUnion_of_mem hU),
      fun a ⟨U, hU, h⟩ ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hS U hU).2.2 a h
    exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

/-- Openness is tested by the basic neighbourhoods. -/
theorem isOpen_iff {U : Set (Space R)} : IsOpen U ↔
    (∀ p, pt p ∈ U → above R p ⊆ U) ∧ (∀ a n, low a n ∈ U → ray R a n ⊆ U) ∧
      ∀ a, sup a ∈ U → ∃ n, ray R a n ⊆ U := Iff.rfl

theorem isOpen_above (p : P) : IsOpen (above R p) :=
  isOpen_iff.2 ⟨fun q h ↦ by
    rintro _ ⟨r, hr, rfl⟩
    exact pt_mem_above.2 ((pt_mem_above.1 h).trans hr), by simp, by simp⟩

theorem isOpen_ray (a : A) (n : ℤ) : IsOpen (ray R a n) := by
  refine isOpen_iff.2 ⟨fun p h ↦ ?_, fun b m h ↦ ?_, fun b h ↦ ?_⟩
  · rintro _ ⟨q, hq, rfl⟩
    exact (R a).upper hq (pt_mem_ray.1 h)
  · obtain ⟨rfl, h⟩ := h
    exact ray_anti h
  · obtain rfl : b = a := h
    exact ⟨n, Subset.rfl⟩

theorem isOpen_top (a : A) (n : ℤ) : IsOpen ({top a n} : Set (Space R)) :=
  isOpen_iff.2 (by simp)

theorem nhds_pt (p : P) : 𝓝 (pt p : Space R) = 𝓟 (above R p) :=
  le_antisymm (Filter.le_principal_iff.2 ((isOpen_above p).mem_nhds (pt_mem_above.2 le_rfl)))
    fun _ hU ↦ by
      obtain ⟨V, hVU, hV, h⟩ := mem_nhds_iff.1 hU
      exact ((isOpen_iff.1 hV).1 p h).trans hVU

theorem nhds_low (a : A) (n : ℤ) : 𝓝 (low a n : Space R) = 𝓟 (ray R a n) :=
  le_antisymm (Filter.le_principal_iff.2 ((isOpen_ray a n).mem_nhds (low_mem_ray.2 ⟨rfl, le_rfl⟩)))
    fun _ hU ↦ by
      obtain ⟨V, hVU, hV, h⟩ := mem_nhds_iff.1 hU
      exact ((isOpen_iff.1 hV).2.1 a n h).trans hVU

theorem nhds_top (a : A) (n : ℤ) : 𝓝 (top a n : Space R) = 𝓟 {top a n} := by
  rw [Filter.principal_singleton]
  exact (isOpen_singleton_iff_nhds_eq_pure _).1 (isOpen_top a n)

theorem hasBasis_sup (a : A) : (𝓝 (sup a : Space R)).HasBasis (fun _ : ℤ ↦ True) (ray R a) :=
  ⟨fun U ↦ ⟨fun hU ↦ by
      obtain ⟨V, hVU, hV, h⟩ := mem_nhds_iff.1 hU
      obtain ⟨n, hn⟩ := (isOpen_iff.1 hV).2.2 a h
      exact ⟨n, trivial, hn.trans hVU⟩,
    fun ⟨n, _, hn⟩ ↦ Filter.mem_of_superset ((isOpen_ray a n).mem_nhds rfl) hn⟩⟩

/-! ### Specialization -/

theorem specializes_pt {x : Space R} {p : P} : x ⤳ pt p ↔ x ∈ above R p := by
  rw [Specializes, nhds_pt, Filter.le_principal_iff]
  exact ⟨mem_of_mem_nhds, (isOpen_above p).mem_nhds⟩

theorem specializes_low {x : Space R} {a : A} {n : ℤ} : x ⤳ low a n ↔ x ∈ ray R a n := by
  rw [Specializes, nhds_low, Filter.le_principal_iff]
  exact ⟨mem_of_mem_nhds, (isOpen_ray a n).mem_nhds⟩

theorem specializes_top {x : Space R} {a : A} {n : ℤ} : x ⤳ top a n ↔ x = top a n := by
  rw [Specializes, nhds_top, Filter.le_principal_iff]
  exact ⟨mem_of_mem_nhds, fun h ↦ h ▸ (isOpen_top a n).mem_nhds rfl⟩

theorem specializes_sup {x : Space R} {a : A} : x ⤳ sup a ↔ ∀ n, x ∈ ray R a n := by
  rw [Specializes, (hasBasis_sup a).ge_iff]
  exact ⟨fun h n ↦ mem_of_mem_nhds (h n trivial), fun h n _ ↦ (isOpen_ray a n).mem_nhds (h n)⟩

theorem low_specializes_low {a : A} {m n : ℤ} (h : n ≤ m) : (low a m : Space R) ⤳ low a n :=
  specializes_low.2 (low_mem_ray.2 ⟨rfl, h⟩)

theorem sup_specializes_low (a : A) (n : ℤ) : (sup a : Space R) ⤳ low a n :=
  specializes_low.2 rfl

theorem top_specializes_low (a : A) (n : ℤ) : (top a n : Space R) ⤳ low a n :=
  specializes_low.2 (top_mem_ray.2 ⟨rfl, le_rfl⟩)

theorem pt_specializes_sup {a : A} {p : P} (h : p ∈ R a) : (pt p : Space R) ⤳ sup a :=
  specializes_sup.2 fun _ ↦ h

theorem pt_specializes_low {a : A} {p : P} (h : p ∈ R a) (n : ℤ) : (pt p : Space R) ⤳ low a n :=
  specializes_low.2 h

theorem pt_specializes_pt {p q : P} : (pt q : Space R) ⤳ pt p ↔ p ≤ q :=
  specializes_pt.trans pt_mem_above

/-- The space is T₀. -/
instance t0Space : T0Space (Space R) := by
  refine ⟨fun x y h ↦ ?_⟩
  have h1 := h.specializes
  have h2 := h.specializes'
  rcases x with p | ⟨a, m⟩ | a | ⟨a, m⟩ <;> rcases y with q | ⟨b, n⟩ | b | ⟨b, n⟩ <;>
    simp only [specializes_pt, specializes_low, specializes_top, specializes_sup, pt_mem_above,
      low_mem_ray, sup_mem_ray, top_mem_ray, low_notMem_above, sup_notMem_above,
      top_notMem_above, reduceCtorEq, pt_mem_ray] at h1 h2
  · exact congrArg pt (le_antisymm h2 h1)
  · obtain ⟨rfl, h1⟩ := h1
    exact congrArg _ (le_antisymm h2.2 h1)
  · exact absurd (h1 (m + 1)).2 (by omega)
  · exact absurd (h2 (n + 1)).2 (by omega)
  · rw [h1 0]
  · exact h1

/-! ### Continuous maps -/

/-- Continuity is tested along the order and at the limits of the lines. -/
theorem continuous_of {Y : Type*} [TopologicalSpace Y] {f : Space R → Y}
    (hp : ∀ p q, p ≤ q → f (pt q) ⤳ f (pt p))
    (hl : ∀ a n, ∀ x ∈ ray R a n, f x ⤳ f (low a n))
    (hsup : ∀ a, ∀ U : Set Y, IsOpen U → f (sup a) ∈ U → ∃ n, f (low a n) ∈ U) :
    Continuous f := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff.2 ⟨?_, fun a n h x hx ↦ ?_, fun a h ↦ ?_⟩
  · rintro p h _ ⟨q, hq, rfl⟩
    exact (hp p q hq).mem_open hU h
  · exact (hl a n x hx).mem_open hU h
  · obtain ⟨n, hn⟩ := hsup a U hU h
    exact ⟨n, fun x hx ↦ (hl a n x hx).mem_open hU hn⟩

/-- Least neighbourhoods are compact. -/
theorem isCompact_above (p : P) : IsCompact (above R p) := by
  refine isCompact_of_finite_subcover fun U hU hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hc (pt_mem_above.2 le_rfl))
  exact ⟨{i}, by simpa using (isOpen_iff.1 (hU i)).1 p hi⟩

/-- Least neighbourhoods are compact. -/
theorem isCompact_ray (a : A) (n : ℤ) : IsCompact (ray R a n) := by
  refine isCompact_of_finite_subcover fun U hU hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hc (low_mem_ray.2 ⟨rfl, le_rfl⟩))
  exact ⟨{i}, by simpa using (isOpen_iff.1 (hU i)).2.1 a n hi⟩

end TopologyByExample.LinedPoset
