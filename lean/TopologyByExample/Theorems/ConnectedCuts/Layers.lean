/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Basic.Countable.Basic

/-!
# Unbounded rectangles of a locally constant height

On two copies of Baire space, add the value of each sequence at the first
entry of the other. Every horizontal and vertical section is unbounded.
Restricting the left side to a cylinder still leaves unbounded sections
over every sufficiently high right layer.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Layers

/-- Baire space. -/
abbrev X := ℕ → ℕ

/-- The sum of two variable-coordinate evaluations. -/
def height (p : X × X) : ℕ := p.1 (p.2 0) + p.2 (p.1 0)

theorem continuous_height : Continuous height := by
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  have left (i : ℕ) : ∀ᶠ q in 𝓝 p, q.1 i = p.1 i :=
    ((continuous_apply i).comp continuous_fst).continuousAt.tendsto
      ((isOpen_discrete ({p.1 i} : Set ℕ)).mem_nhds rfl)
  have right (i : ℕ) : ∀ᶠ q in 𝓝 p, q.2 i = p.2 i :=
    ((continuous_apply i).comp continuous_snd).continuousAt.tendsto
      ((isOpen_discrete ({p.2 i} : Set ℕ)).mem_nhds rfl)
  apply tendsto_const_nhds.congr'
  filter_upwards [left 0, right 0, left (p.2 0), right (p.1 0)] with q h₁ h₂ h₃ h₄
  rw [height, height, h₁, h₂, h₃, h₄]

/-- A finite initial sequence. -/
abbrev Prefix := Σ k : ℕ, Fin k → ℕ

/-- The cylinder specified by this prefix. -/
def cyl (s : Prefix) : Set X := {x | ∀ i : Fin s.1, x i.val = s.2 i}

/-- Extend by a constant tail. -/
def prolong (s : Prefix) (m : ℕ) : X :=
  fun i ↦ if h : i < s.1 then s.2 ⟨i, h⟩ else m

theorem prolong_mem (s : Prefix) (m : ℕ) : prolong s m ∈ cyl s :=
  fun i ↦ by simp [prolong, i.isLt]

theorem cyl_open (s : Prefix) : IsOpen (cyl s) := by
  have h : cyl s = PiNat.cylinder (prolong s 0) s.1 := by
    ext x
    rw [PiNat.mem_cylinder_iff]
    exact ⟨fun hx i hi ↦ (hx ⟨i, hi⟩).trans (prolong_mem s 0 ⟨i, hi⟩).symm,
      fun hx i ↦ (hx _ i.isLt).trans (prolong_mem s 0 i)⟩
  rw [h]
  exact PiNat.isOpen_cylinder _ _ _

theorem exists_cyl {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ s, cyl s ⊆ U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨_, ⟨y, k, rfl⟩, _, h⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ ℕ)).exists_subset_of_mem_open hx ho
  exact ⟨⟨k, fun i ↦ y i.val⟩, fun _ hz ↦ h (PiNat.mem_cylinder_iff.mpr
    fun i hi ↦ hz ⟨i, hi⟩)⟩

theorem dense_erase {D A : Set X} (hd : Dense D) (ha : A.Finite) : Dense (D \ A) := by
  have : ∀ x : X, Filter.NeBot (𝓝[≠] x) := by
    intro x
    refine mem_closure_iff_nhdsWithin_neBot.mp (mem_closure_iff.mpr fun U ho hx ↦ ?_)
    obtain ⟨s, hs⟩ := exists_cyl ho ⟨x, hx⟩
    refine ⟨_, hs (prolong_mem s (x s.1 + 1)), ?_⟩
    intro h
    have he := congrFun (show prolong s (x s.1 + 1) = x from h) s.1
    simp [prolong] at he
  exact hd.sdiff_finite ha

/-- The height is unbounded on the rectangle. -/
def High (U V : Set X) : Prop :=
  ∀ n, ∃ p : X × X, p ∈ U ×ˢ V ∧ n ≤ height p

theorem high_of_free (s : Prefix) {V : Set X} {y : X}
    (hy : y ∈ V) (hk : s.1 ≤ y 0) : High (cyl s) V := by
  intro n
  refine ⟨(prolong s n, y), ⟨prolong_mem s n, hy⟩, ?_⟩
  exact le_trans (by simp [prolong, not_lt.mpr hk] : n ≤ prolong s n (y 0)) (Nat.le_add_right _ _)

theorem High.hit {D E U V : Set X} (h : High U V) (hd : Dense D) (he : Dense E)
    (hu : IsOpen U) (hv : IsOpen V) (n : ℕ) :
    ∃ p ∈ D ×ˢ E, p ∈ U ×ˢ V ∧ n ≤ height p := by
  obtain ⟨p, hp, hn⟩ := h n
  exact (hd.prod he).exists_mem_open
    ((hu.prod hv).inter ((isOpen_discrete (Ici n)).preimage continuous_height))
    ⟨p, hp, hn⟩

end Layers

end TopologyByExample.ConnectedCuts
