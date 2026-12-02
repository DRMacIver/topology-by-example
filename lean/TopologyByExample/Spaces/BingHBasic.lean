/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingCylinders

/-!
# Bing's Example H

The carrier consists of all natural-valued functions on the power set of the
real line. At a membership-evaluation point, a basic neighbourhood contains
that point and functions uniformly above a positive integer whose parities
match on finitely many coordinates. All other points are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BingExampleH

/-- A coordinate is a subset of the real label set. -/
abbrev Coord := Set ℝ

/-- The natural-valued function carrier of Example H. -/
@[ext] structure Space where
  /-- The value at each subset of the label set. -/
  value : Coord → ℕ

/-- The distinguished membership evaluation at a real label. -/
def point (r : ℝ) : Space := by
  classical
  exact ⟨fun q ↦ if r ∈ q then 1 else 0⟩

/-- The value at the empty coordinate distinguishes principal points from high functions. -/
theorem point_empty (r : ℝ) : (point r).value ∅ = 0 := by simp [point]

/-- Distinct labels give distinct distinguished points. -/
theorem point_injective : Function.Injective point := by
  classical
  intro r s h
  have he := congrArg (fun x : Space ↦ x.value {r}) h
  by_contra hrs
  simp [point, Ne.symm hrs] at he

instance : Nonempty Space := ⟨point 0⟩
instance : Infinite Space := Infinite.of_injective point point_injective
instance : Nontrivial Space := inferInstance

/-- Uniformly high functions with a specified finite parity pattern. -/
def tail (x : Space) (r : Finset Coord) (n : ℕ) : Set Space :=
  {y | (∀ q, n + 1 < y.value q) ∧ ∀ q ∈ r, y.value q % 2 = x.value q % 2}

/-- The distinguished centre together with its high finite-parity tail. -/
def spike (x : Space) (r : Finset Coord) (n : ℕ) : Set Space := {x} ∪ tail x r n

/-- A tail contains no distinguished point. -/
theorem not_point_mem_tail (x : Space) (r : Finset Coord) (n : ℕ) (p : ℝ) :
    point p ∉ tail x r n := by
  intro h
  have := h.1 ∅
  rw [point_empty] at this
  omega

/-- Only the centre of a spike can be distinguished. -/
theorem point_mem_spike_iff (x : Space) (r : Finset Coord) (n : ℕ) (p : ℝ) :
    point p ∈ spike x r n ↔ point p = x := by
  simp only [spike, mem_union, mem_singleton_iff, not_point_mem_tail, or_false]

/-- Basic neighbourhoods retain the spikes only at distinguished points. -/
def basic (x : Space) (a : Finset Coord × ℕ) : Set Space := by
  classical
  exact if x ∈ range point then spike x a.1 a.2 else {x}

/-- A distinguished point has the prescribed spike neighbourhoods. -/
theorem basic_point (p : ℝ) (a : Finset Coord × ℕ) :
    basic (point p) a = spike (point p) a.1 a.2 := by simp [basic]

/-- An ordinary point has singleton basic neighbourhoods. -/
theorem basic_other {x : Space} (hx : x ∉ range point) (a : Finset Coord × ℕ) :
    basic x a = {x} := by simp [basic, hx]

/-- Each basic neighbourhood contains its centre. -/
theorem mem_basic_self (x : Space) (a : Finset Coord × ℕ) : x ∈ basic x a := by
  classical
  by_cases hx : x ∈ range point <;> simp [basic, hx, spike]

/-- Increasing the finite specification and the height shrinks a basic neighbourhood. -/
theorem basic_anti (x : Space) {a b : Finset Coord × ℕ}
    (hr : a.1 ⊆ b.1) (hn : a.2 ≤ b.2) : basic x b ⊆ basic x a := by
  classical
  by_cases hx : x ∈ range point
  · simp only [basic, hx, ↓reduceIte, spike]
    apply union_subset_union_right
    exact fun y hy ↦ ⟨fun q ↦ lt_of_le_of_lt (Nat.add_le_add_right hn 1) (hy.1 q),
      fun q hq ↦ hy.2 q (hr hq)⟩
  · simp only [basic, hx, ↓reduceIte, subset_refl]

/-- The same basic set can be centred at any of its points without leaving it. -/
theorem basic_trans {x y : Space} {a : Finset Coord × ℕ}
    (hy : y ∈ basic x a) : basic y a ⊆ basic x a := by
  classical
  by_cases hx : x ∈ range point
  · have hb : basic x a = spike x a.1 a.2 := by simp only [basic, ite_eq_left hx]
    rw [hb] at hy ⊢
    by_cases hyp : y ∈ range point
    · obtain ⟨p, rfl⟩ := hyp
      have he := (point_mem_spike_iff x a.1 a.2 p).1 hy
      rw [he, hb]
    · rw [basic_other hyp]
      exact singleton_subset_iff.2 hy
  · rw [basic_other hx] at hy ⊢
    obtain rfl : y = x := hy
    rw [basic_other hx]

/-- The specified neighbourhood filter. -/
def neighbourhoods (x : Space) : Filter Space :=
  ⨅ a : Finset Coord × ℕ, 𝓟 (basic x a)

/-- Finite coordinate unions and maximum heights make the basic family directed. -/
theorem basis_filter (x : Space) :
    (neighbourhoods x).HasBasis (fun _ ↦ True) (basic x) := by
  classical
  apply hasBasis_iInf_principal
  intro a b
  exact ⟨(a.1 ∪ b.1, max a.2 b.2),
    basic_anti x Finset.subset_union_left (le_max_left _ _),
    basic_anti x Finset.subset_union_right (le_max_right _ _)⟩

instance : TopologicalSpace Space := .mkOfNhds neighbourhoods

/-- The explicit neighbourhood basis at every point. -/
theorem nhds_basis (x : Space) : (𝓝 x).HasBasis (fun _ ↦ True) (basic x) := by
  have he : 𝓝 x = neighbourhoods x := nhds_mkOfNhds_of_hasBasis basis_filter
    (fun x a _ ↦ mem_basic_self x a) (fun x a _ ↦ (basis_filter x).eventually_iff.2
      ⟨a, trivial, fun y hy ↦ (basis_filter y).mem_iff.2 ⟨a, trivial, basic_trans hy⟩⟩) x
  exact he ▸ basis_filter x

/-- Distinguished points have the spike neighbourhood basis. -/
theorem nhds_point (p : ℝ) : (𝓝 (point p)).HasBasis (fun _ ↦ True)
    (fun a : Finset Coord × ℕ ↦ spike (point p) a.1 a.2) := by
  rw [← show basic (point p) = (fun a ↦ spike (point p) a.1 a.2) from funext (basic_point p)]
  exact nhds_basis (point p)

/-- All basic neighbourhoods are open. -/
theorem isOpen_basic (x : Space) (a : Finset Coord × ℕ) : IsOpen (basic x a) := by
  apply isOpen_iff_mem_nhds.2
  exact fun y hy ↦ (nhds_basis y).mem_iff.2 ⟨a, trivial, basic_trans hy⟩

/-- Every nondistinguished point is isolated. -/
theorem isOpen_singleton_of_not_principal {x : Space} (hx : x ∉ range point) :
    IsOpen ({x} : Set Space) :=
  basic_other hx (∅, 0) ▸ isOpen_basic x (∅, 0)

/-- Any set of nondistinguished points is open. -/
theorem isOpen_of_disjoint_principals {s : Set Space} (hs : Disjoint s (range point)) :
    IsOpen s := by
  apply isOpen_iff_forall_mem_open.2
  intro x hx
  exact ⟨{x}, singleton_subset_iff.2 hx,
    isOpen_singleton_of_not_principal (disjoint_left.1 hs hx), rfl⟩

/-- The distinguished point set is closed. -/
theorem isClosed_principals : IsClosed (range point) :=
  isOpen_compl_iff.1 (isOpen_of_disjoint_principals disjoint_compl_left)

/-- Every subset of the distinguished point set is closed. -/
theorem isClosed_point_image (s : Set ℝ) : IsClosed (point '' s) := by
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  by_cases hxp : x ∈ range point
  · obtain ⟨p, rfl⟩ := hxp
    refine (nhds_point p).mem_iff.2 ⟨(∅, 0), trivial, ?_⟩
    intro y hy hys
    obtain ⟨q, hq, rfl⟩ := hys
    exact hx ⟨q, hq, (point_mem_spike_iff _ _ _ _).1 hy⟩
  · refine (nhds_basis x).mem_iff.2 ⟨(∅, 0), trivial, ?_⟩
    rw [basic_other hxp]
    exact singleton_subset_iff.2 hx

end TopologyByExample.BingExampleH
