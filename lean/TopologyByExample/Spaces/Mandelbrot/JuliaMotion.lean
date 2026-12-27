/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaProduct
public import TopologyByExample.Theorems.PlaneTopology.PlaneMotions
import TopologyByExample.Theorems.ComplexDynamics.JuliaFiniteOrbits
import TopologyByExample.Theorems.ComplexDynamics.HolomorphicSemiconjugacy

/-!
# A local holomorphic motion of each stable Julia set

A parameter-preserving product structure gives a continuous
family of conjugacies. The finite orbits are dense, so the
variation of each point in the parameter is holomorphic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Metric Set Topology

namespace TopologyByExample

variable {c : ℂ}

/-- The Julia sets near an expanding parameter move holomorphically,
with conjugate dynamics. The motion can be chosen uniformly small
on a sufficiently small disc. -/
theorem exists_holomorphicMotion_juliaSet (hc : c ∉ frontier mandelbrotSet)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ r > 0, ball c r ⊆ (frontier mandelbrotSet)ᶜ ∧
      ∃ m, IsHolomorphicMotion (juliaSet c) (ball c r) c m ∧
        ∀ b ∈ ball c r, range (m b) = juliaSet b ∧ Semiconj (m b) (juliaMap c) (quadraticMap b) ∧
          ∀ x, dist x.val (m b x) < ε := by
  classical
  obtain ⟨r, hr, hs, e, he⟩ := exists_homeomorph_juliaGraphOver hc hε
  let D := closedBall c r
  have hsub : ball c r ⊆ (frontier mandelbrotSet)ᶜ := ball_subset_closedBall.trans hs
  let m (b : ℂ) (x : juliaSet c) :=
    if hb : b ∈ D then (e (⟨b, hb⟩, x)).val.2 else x.val
  have hm (b : D) (x : juliaSet c) : m b.val x = (e (b, x)).val.2 := by
    simp [m, b.property]
  have hval (b : D) (x : juliaSet c) : (e (b, x)).val = (b.val, m b.val x) :=
    Prod.ext (he b x).1 (hm b x).symm
  have hj (b) (hb : b ∈ ball c r) (x : juliaSet c) : m b x ∈ juliaSet b := by
    let d : D := ⟨b, ball_subset_closedBall hb⟩
    have ht := (e (d, x)).property
    rw [hval d x] at ht
    exact ht.2
  have hi (b) (hb : b ∈ ball c r) : Injective (m b) := by
    let d : D := ⟨b, ball_subset_closedBall hb⟩
    intro x y h
    have heq : e (d, x) = e (d, y) := by
      apply Subtype.ext
      rw [hval, hval]
      exact Prod.ext rfl h
    exact congrArg Prod.snd (e.injective heq)
  have hsemi (b) (hb : b ∈ ball c r) : Semiconj (m b) (juliaMap c) (quadraticMap b) := by
    let d : D := ⟨b, ball_subset_closedBall hb⟩
    intro x
    exact (hm d _).trans ((he d x).2.2.1.trans (congrArg (quadraticMap b) (hm d x).symm))
  have hcont : ContinuousOn (uncurry m) (D ×ˢ univ) := by
    rw [continuousOn_iff_continuous_domRestrict]
    let T := D ×ˢ (univ : Set (juliaSet c))
    let i (p : T) : D × juliaSet c := (⟨p.val.1, p.property.1⟩, p.val.2)
    have hi' : Continuous i :=
      (continuous_subtypeVal.fst.subtype_mk _).prodMk continuous_subtypeVal.snd
    exact ((continuous_subtypeVal.comp (e.continuous.comp hi')).snd).congr
      fun p ↦ (hm (i p).1 (i p).2).symm
  have hh (b) (hb : b ∈ ball c r) (x : juliaSet c) : ContinuousAt (uncurry m) (b, x) :=
    hcont.continuousAt (prod_mem_nhds (closedBall_mem_nhds_of_mem hb) univ_mem)
  have hb0 : c ∈ ball c r := mem_ball_self hr
  refine ⟨r, hr, hsub, m, ⟨hb0, ?_, hi,
    differentiableOn_of_semiconj_dense_finite_orbits (dense_finite_orbit_juliaMap c) isOpen_ball
      (fun _ h ↦ isExpandingQuadratic_iff_notMem_frontier.mpr (hsub h)) hsemi hh hj⟩, ?_⟩
  · intro x
    let d : D := ⟨c, ball_subset_closedBall hb0⟩
    exact (hm d x).trans ((he d x).2.1 rfl)
  · intro b hb
    let d : D := ⟨b, ball_subset_closedBall hb⟩
    refine ⟨?_, hsemi b hb, fun x ↦ ?_⟩
    · refine Subset.antisymm (range_subset_iff.mpr (hj b hb)) ?_
      intro z hz
      obtain ⟨⟨a, x⟩, hax⟩ := e.surjective ⟨(b, z), d.property, hz⟩
      have heq : (a.val, m a.val x) = (b, z) := (hval a x).symm.trans (congrArg Subtype.val hax)
      exact ⟨x, (congrArg (fun t ↦ m t x) (congrArg Prod.fst heq)).symm.trans
        (congrArg Prod.snd heq)⟩
    · change dist x.val (m d.val x) < ε
      rw [hm]
      exact (he d x).2.2.2

end TopologyByExample
