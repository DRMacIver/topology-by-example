/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctions
public import TopologyByExample.Theorems.ShrinkingComplement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Shrinking in the finite-range function space

A positive lower bound on nonzero errors at a fixed function lets us
shrink an arbitrary union of tubes by halving each radius. One additional
coordinate controls the trace on the closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A : Type*}

private theorem gap (x : Space A) :
    ∃ d > 0, ∀ (a : A) (s : Set A), coord x s ≠ coord (point a) s →
      d ≤ dist (coord x s) (coord (point a) s) := by
  classical
  let S := (dist · (0 : ℝ)) '' range (coord x) ∪ (dist · (1 : ℝ)) '' range (coord x)
  have hf : S.Finite := ((finite_coord x).image _).union ((finite_coord x).image _)
  have hf' : (insert 1 (S ∩ Ioi 0)).Finite := (hf.inter_of_left _).insert _
  obtain ⟨d, hd, hm⟩ := hf'.isCompact.exists_isLeast ⟨1, mem_insert _ _⟩
  have hp : 0 < d := by
    rcases hd with rfl | h
    · exact one_pos
    exact h.2
  refine ⟨d, hp, fun a s h ↦ hm (Or.inr ⟨?_, dist_pos.mpr h⟩)⟩
  rw [coord_point]
  split
  · exact Or.inr ⟨_, mem_range_self s, rfl⟩
  exact Or.inl ⟨_, mem_range_self s, rfl⟩

private theorem half_tube (x : Space A) :
    ∃ r > (0 : ℝ), ∀ y : Space A, dist y.val x.val < r →
      ∀ a F ε, 0 < ε → y ∈ tube (point a) F (ε / 2) → x ∈ tube (point a) F ε := by
  obtain ⟨d, hd, hm⟩ := gap x
  refine ⟨d / 2, half_pos hd, fun y hy a F e he ht s hs ↦ ?_⟩
  by_contra! h
  have h₁ : dist (coord x s) (coord y s) < d / 2 :=
    (BoundedContinuousFunction.dist_coe_le_dist
      (f := x.val) (g := y.val) ⟨s⟩).trans_lt ((dist_comm _ _).trans_lt hy)
  have h₂ := hm a s (dist_pos.mp (he.trans_le h))
  linarith [ht s hs, dist_triangle (coord x s) (coord y s) (coord (point a) s)]

private theorem shrink_points (U : Set (Space A)) (ho : IsOpen U) :
    ∃ V, IsOpen V ∧ range point ∩ U ⊆ V ∧ closure V ⊆ U := by
  classical
  let S := point ⁻¹' U
  choose F e he ht using fun a : S ↦ exists_tube (ho.mem_nhds a.property)
  let V := ⋃ a : S, tube (point a.val) (F a) (e a / 2)
  let p := fun x : Space A ↦ coord x S
  have hp : Continuous p := continuous_coord S
  refine ⟨V ∩ p ⁻¹' Ioi (1/2), (isOpen_iUnion fun _ ↦ isOpen_tube ..).inter
    (isOpen_Ioi.preimage hp), ?_, ?_⟩
  · rintro _ ⟨⟨a, rfl⟩, h⟩
    have ha : a ∈ S := h
    refine ⟨mem_iUnion.mpr ⟨⟨a, ha⟩, mem_tube _ _ (half_pos (he _))⟩, ?_⟩
    change (1/2 : ℝ) < coord (point a) S
    simpa [ha] using (show (1/2 : ℝ) < 1 by linarith)
  intro x hx
  by_cases h : x ∈ range point
  · obtain ⟨a, rfl⟩ := h
    have hx' : (1/2 : ℝ) ≤ coord (point a) S :=
      closure_minimal (s := V ∩ p ⁻¹' Ioi (1/2))
        (fun _ hy ↦ le_of_lt hy.2) (isClosed_Ici.preimage hp) hx
    by_contra hn
    have hna : a ∉ S := hn
    simp [hna] at hx'
    linarith
  obtain ⟨r, hr, hm⟩ := half_tube x
  have hd := (continuousAt_val h).preimage_mem_nhds (Metric.ball_mem_nhds _ hr)
  obtain ⟨y, hy, hyV⟩ := mem_closure_iff_nhds.mp hx _ hd
  obtain ⟨a, ha⟩ := mem_iUnion.mp hyV.1
  exact ht a (hm y hy a.val (F a) (e a) (he a) ha)

/-- Every such space is shrinking, with no restriction on the number of labels. -/
theorem shrinking : ShrinkingSpace (Space A) := by
  let _ := metrizableSpaceMetric (Exterior A)
  have : ShrinkingSpace (Exterior A) := shrinking_of_normal_paracompact
  exact shrinkingSpace_of_compl _ isClosed_points shrink_points

end TopologyByExample.BingFunctions
