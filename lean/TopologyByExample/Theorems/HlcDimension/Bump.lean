/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Interpolate
public import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Urysohn functions with controlled strict superlevels

Apply the dyadic Urysohn construction to pairs whose first set has
separated hull contained in the second. Every approximant vanishes on
the whole hull. A second induction supplies a separated set outside which
the limit has a prescribed lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B : Set X} {𝓑 : Set (Set X)}

/-- Each point of a strict superlevel set has a neighborhood therein
with countable frontier. -/
def Controlled (f : X → ℝ) : Prop :=
  ∀ (x : X) (r : ℝ), r < f x → ∃ U : Set X, OpenSide U ∧ x ∈ U ∧ ∀ y ∈ U, r < f y

open Urysohns

private abbrev Pair (X : Type*) [TopologicalSpace X] :=
  CU fun A B : Set X ↦ hull A ⊆ B

private theorem approx_hull (c : Pair X) (n : ℕ) {x : X} (hx : x ∈ hull c.C) :
    c.approx n x = 0 := by
  induction n generalizing c with
  | zero =>
    exact indicator_of_notMem (fun h : x ∈ c.Uᶜ ↦ h (c.P_C_U hx)) _
  | succ n ih =>
    have hu : x ∈ c.left.U := c.left.P_C_U hx
    rw [CU.approx, ih c.left hx, c.right.approx_of_mem_C _ (c.left_U_subset_right_C hu),
      midpoint_self]

private theorem lim_hull (c : Pair X) {x : X} (hx : x ∈ hull c.C) : c.lim x = 0 := by
  simp only [CU.lim, approx_hull c _ hx, ciSup_const]

private theorem lower_bound (c : Pair X) (x : X) (n : ℕ) :
    ∃ K : Set X, Separated K ∧ x ∉ K ∧
      ∀ y ∉ K, c.lim x - (1 / 2 : ℝ) ^ n ≤ c.lim y := by
  induction n generalizing c with
  | zero =>
    refine ⟨∅, Separated.empty, notMem_empty _, fun y _ ↦ ?_⟩
    rw [pow_zero]
    exact (sub_nonpos.mpr (c.lim_le_one x)).trans (c.lim_nonneg y)
  | succ n ih =>
    by_cases hx : x ∈ hull c.right.C
    · obtain ⟨K, hk, hnx, hl⟩ := ih c.left
      refine ⟨K, hk, hnx, fun y hy ↦ ?_⟩
      rw [pow_succ, c.lim_eq_midpoint x, c.lim_eq_midpoint y, lim_hull c.right hx]
      simp only [midpoint_eq_smul_add, invOf_eq_inv, smul_eq_mul]
      linarith only [hl y hy, c.right.lim_nonneg y]
    · obtain ⟨K, hk, hnx, hl⟩ := ih c.right
      refine ⟨K ∪ hull c.right.C, hk.union (hull_separated _), fun h ↦ h.elim hnx hx,
        fun y hy ↦ ?_⟩
      have he {z : X} (hz : z ∉ hull c.right.C) : c.left.lim z = 1 :=
        c.left.lim_of_notMem_U z fun hz' ↦ hz (subset_hull (c.left_U_subset_right_C hz'))
      rw [pow_succ, c.lim_eq_midpoint x, c.lim_eq_midpoint y, he hx,
        he (fun h ↦ hy (Or.inr h))]
      simp only [midpoint_eq_smul_add, invOf_eq_inv, smul_eq_mul]
      linarith only [hl y (fun h ↦ hy (Or.inl h))]

private theorem controlled_lim (c : Pair X) : Controlled c.lim := by
  intro x r hr
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (sub_pos.mpr hr)
    (one_half_lt_one : (1 / 2 : ℝ) < 1)
  obtain ⟨K, hk, hx, hl⟩ := lower_bound c x n
  obtain ⟨U, hu, hxu, he⟩ := hk.neighborhood hx
  exact ⟨U, hu, hxu, fun y hy ↦ (lt_sub_comm.mp hn).trans_le
    (hl y fun h ↦ disjoint_left.mp he hy h)⟩

/-- The controlled continuous functions used to distinguish points from
closed sets. -/
structure Bump (f : X → ℝ) : Prop where
  /-- A Urysohn function is continuous. -/
  continuous : Continuous f
  /-- Its values lie in the unit interval. -/
  bound : ∀ x, f x ∈ Icc 0 1
  /-- Its strict superlevels admit neighborhoods of countable frontier. -/
  controlled : Controlled f

/-- A separated closed set and the complement of any open neighborhood
admit a controlled Urysohn function. -/
theorem SeparatorBasis.bump [SecondCountableTopology X] (h : SeparatorBasis 𝓑)
    (ha : Separated A) (hb : IsOpen B) (hab : A ⊆ B) :
    ∃ f : X → ℝ, Bump f ∧ (∀ x ∈ A, f x = 0) ∧ ∀ x ∉ B, f x = 1 := by
  let c : Pair X := {
    C := A
    U := B
    P_C_U := (hull_minimal Subset.rfl ha).trans hab
    closed_C := ha.isClosed
    open_U := hb
    subset := hab
    hP := by
      intro C V _ hc hv _
      obtain ⟨E, he, hce, hev⟩ := h.interpolate (hull_separated C) hv hc
      have hs := closure_minimal interior_subset he.isClosed
      exact ⟨interior E, isOpen_interior, subset_hull.trans hce, hs.trans hev, hce,
        (hull_minimal hs he).trans hev⟩ }
  exact ⟨c.lim, ⟨c.continuous_lim, c.lim_mem_Icc, controlled_lim c⟩,
    c.lim_of_mem_C, c.lim_of_notMem_U⟩

end TopologyByExample.HlcDimension
