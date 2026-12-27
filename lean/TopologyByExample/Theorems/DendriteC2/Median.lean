/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Arcs
public import Mathlib.Tactic.FinCases

/-!
# Medians and branching of arcs

The first-point gate from one vertex of a triple to its opposite arc
is the common point of all three arcs. In a connected set avoiding
branch points, one of every three points lies between the other two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] [Tree X] {a b c p q x y z : X}

/-- On an arc, the part after an interior point does not revisit the start. -/
theorem forward (h : x ∈ arcHull p y) (hne : x ≠ p) : y ∈ side p x :=
  side_iff.mpr fun e ↦ hne (first_last h (left_mem_arcHull _ _) e).symm

/-- Passing within one direction does not affect separation from another direction. -/
theorem separates (h : p ∈ arcHull x y) (hz : z ∈ side p y) : p ∈ arcHull x z := by
  exact (arc_via x z y h).resolve_right (side_iff.mp (side_swap hz))

/-- If x lies on the initial side of v on [p,e], then x lies between p and v. -/
theorem before {v e : X} (hx : x ∈ arcHull p e) (hv : v ∈ arcHull p e)
    (hs : x ∈ side v p) : x ∈ arcHull p v := by
  apply (arc_via p v e hx).resolve_right
  intro h
  exact disjoint_left.mp (side_disjoint hv) hs (side_swap (forward h (side_ne hs)))

omit [Tree X] in
/-- An interior point separates two nontrivial directions. -/
theorem nonleaf (h : p ∈ arcHull x y) (hx : p ≠ x) (hy : p ≠ y) : ¬ Leaf p :=
  fun he ↦ (he x y h).elim hx hy

omit [Tree X] in
/-- Every branch point is a nonleaf. -/
theorem branch_nonleaf (h : p ∈ branches X) : ¬ Leaf p := by
  obtain ⟨s, hs, hp⟩ := h
  exact nonleaf (hp (show (0 : Fin 3) ≠ 1 by decide)) (hs 0).symm (hs 1).symm

/-- Of three different directions, at least two avoid the direction of q. -/
theorem two_away (h : p ∈ branches X) (q : X) :
    ∃ a b, a ≠ p ∧ b ≠ p ∧ p ∈ arcHull a b ∧ p ∈ arcHull q a ∧ p ∈ arcHull q b := by
  obtain ⟨s, hs, hd⟩ := h
  have h₀₁ := hd (show (0 : Fin 3) ≠ 1 by decide)
  have h₀₂ := hd (show (0 : Fin 3) ≠ 2 by decide)
  have h₁₂ := hd (show (1 : Fin 3) ≠ 2 by decide)
  by_cases h₀ : p ∈ arcHull q (s 0)
  · by_cases h₁ : p ∈ arcHull q (s 1)
    · exact ⟨_, _, hs 0, hs 1, h₀₁, h₀, h₁⟩
    · exact ⟨_, _, hs 0, hs 2, h₀₂, h₀, (arc_via _ q _ h₁₂).resolve_left
        (by rwa [arcHull_comm])⟩
  · have hm : p ∉ arcHull (s 0) q := by rwa [arcHull_comm]
    exact ⟨_, _, hs 1, hs 2, h₁₂, (arc_via _ q _ h₀₁).resolve_left hm,
      (arc_via _ q _ h₀₂).resolve_left hm⟩

omit [Tree X] in
/-- Three arcs separating all pairs give a branch point. -/
theorem branch_of_three (ha : a ≠ p) (hb : b ≠ p) (hc : c ≠ p)
    (hab : p ∈ arcHull a b) (hac : p ∈ arcHull a c) (hbc : p ∈ arcHull b c) :
    p ∈ branches X := by
  refine ⟨![a, b, c], ?_, ?_⟩
  · intro i
    fin_cases i <;> first | exact ha | exact hb | exact hc
  · intro i j hij
    have hba : p ∈ arcHull b a := by rwa [arcHull_comm]
    have hca : p ∈ arcHull c a := by rwa [arcHull_comm]
    have hcb : p ∈ arcHull c b := by rwa [arcHull_comm]
    fin_cases i <;> fin_cases j <;>
      first | exact (hij rfl).elim | exact hab | exact hac | exact hbc
            | exact hba | exact hca | exact hcb

/-- The common point of the three pairwise arcs. -/
def median (a b c : X) : X :=
  gateMap (arcHull b c) (arc_compact b c).isClosed (arc_connected b c).nonempty a

/-- The median lies on all three arcs. -/
theorem median_mem (a b c : X) :
    median a b c ∈ arcHull a b ∧ median a b c ∈ arcHull a c ∧
      median a b c ∈ arcHull b c := by
  have hc := (arc_compact b c).isClosed
  have hn := (arc_connected b c).nonempty
  have hp := (arc_connected b c).isPreconnected
  exact ⟨gateMap_mem_arcHull Tree.noCircle hc hn hp a (left_mem_arcHull b c),
    gateMap_mem_arcHull Tree.noCircle hc hn hp a (right_mem_arcHull b c),
    (gateMap_isGate hc hn a).1⟩

/-- No second point lies in all three pairwise arcs. -/
theorem eq_median (hab : p ∈ arcHull a b) (hac : p ∈ arcHull a c)
    (hbc : p ∈ arcHull b c) : p = median a b c := by
  obtain ⟨h₁, h₂, h₃⟩ := median_mem a b c
  rcases arc_via a (median a b c) b hab with h | h
  · rcases arc_via b (median a b c) c hbc with h' | h'
    · rw [arcHull_comm] at h'
      exact first_last h₁ h h'
    · exact first_last h₂ h h'
  · rcases arc_via a (median a b c) c hac with h' | h'
    · exact first_last h₁ h' h
    · rw [arcHull_comm] at h
      exact first_last h₃ h h'

/-- In a connected set without branching, every triple is collinear. -/
theorem between_three {S : Set X} (hs : IsPreconnected S)
    (hn : ∀ x ∈ S, x ∉ branches X) (ha : a ∈ S) (hb : b ∈ S) (c : X) :
    a ∈ arcHull b c ∨ b ∈ arcHull a c ∨ c ∈ arcHull a b := by
  by_contra! he
  obtain ⟨h₁, h₂, h₃⟩ := median_mem a b c
  exact hn _ (arcHull_subset hs ha hb h₁)
    (branch_of_three (a := a) (b := b) (c := c) (fun e ↦ he.1 (e.symm ▸ h₃))
      (fun e ↦ he.2.1 (e.symm ▸ h₂))
      (fun e ↦ he.2.2 (e.symm ▸ h₁)) h₁ h₂ h₃)

end TopologyByExample.DendriteC2
