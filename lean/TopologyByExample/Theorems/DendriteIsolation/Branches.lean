/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneDendrites.Monotone

/-!
# Branch points and monotone surjections

The arc definition of a ramification point agrees with the existence of
three distinct directions. Lifting three directions and taking the median
finds a branch point in a fibre over every branch point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteIsolation

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [DendriteC2.Tree X] [DendriteC2.Tree Y] {p x y z : X} {f : X → Y}

/-- The definition of ramification by three embedded arcs. -/
theorem branch_iff_arms (p : X) : p ∈ branches X ↔
    ∃ e : Fin 3 → unitInterval → X,
      (∀ i, IsEmbedding (e i) ∧ e i 0 = p) ∧
      ∀ i j, i ≠ j → range (e i) ∩ range (e j) = {p} := by
  constructor
  · rintro ⟨u, hu, hd⟩
    choose e he hs ht hr using fun i ↦ parametrize (hu i).symm
    refine ⟨e, fun i ↦ ⟨he i, hs i⟩, fun i j hij ↦ ?_⟩
    rw [hr, hr]
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨left_mem_arcHull _ _,
      left_mem_arcHull _ _⟩)
    rintro q ⟨h, h'⟩
    rw [arcHull_comm] at h
    exact first_last (hd hij) h h'
  · rintro ⟨e, he, hd⟩
    let u (i) := e i 1
    have hr (i) : range (e i) = arcHull p (u i) := by
      let g : Path p (u i) := ⟨⟨e i, (he i).1.continuous⟩, (he i).2, rfl⟩
      exact range_eq_arcHull DendriteC2.Tree.noCircle g (he i).1.injective
    refine ⟨u, fun i h ↦ one_ne_zero
      ((he i).1.injective (h.trans (he i).2.symm)), fun i j hij ↦ ?_⟩
    obtain ⟨hi, hj, hm⟩ := median_mem p (u i) (u j)
    have hh := hd _ _ hij
    rw [hr, hr] at hh
    have he' : median p (u i) (u j) = p := hh.subset ⟨hi, hj⟩
    exact he' ▸ hm

/-- Each branch of the target has a branch in its fibre. -/
theorem branch_surj (h : MonotoneOnto f) : SurjOn f (branches X) (branches Y) := by
  rintro q ⟨u, hu, hd⟩
  choose v hv using fun i ↦ h.surjective (u i)
  let p := median (v 0) (v 1) (v 2)
  have he : f p = q := by
    unfold p
    rw [h.map_median, hv, hv, hv]
    exact (eq_median (hd (by decide)) (hd (by decide)) (hd (by decide))).symm
  have hn (i) : v i ≠ p := fun h ↦ hu i ((hv i).symm.trans ((congrArg f h).trans he))
  obtain ⟨h₀, h₁, h₂⟩ := median_mem (v 0) (v 1) (v 2)
  exact ⟨p, branch_of_three (hn _) (hn _) (hn _) h₀ h₁ h₂, he⟩

/-- A unique branch in a given fibre lifts strict betweenness of its image.
Indeed, the median with the original two points is in that fibre and is
either the given branch or another branch. -/
theorem lift_between (h : MonotoneOnto f) (hi : InjOn f (branches X))
    (hp : p ∈ branches X) (ha : f p ≠ f x) (hb : f p ≠ f y)
    (he : f p ∈ arcHull (f x) (f y)) : p ∈ arcHull x y := by
  let q := median p x y
  obtain ⟨hx, hy, hxy⟩ := median_mem p x y
  have hf : f q = f p := by
    unfold q
    rw [h.map_median]
    exact (eq_median (left_mem_arcHull _ _) (left_mem_arcHull _ _) he).symm
  by_cases hn : p = q
  · exact hn.symm ▸ hxy
  have hq : q ∈ branches X :=
    branch_of_three hn (fun e ↦ ha (hf.symm.trans (congrArg f e.symm)))
      (fun e ↦ hb (hf.symm.trans (congrArg f e.symm))) hx hy hxy
  exact (hn (hi hp hq hf.symm)).elim

/-- A homeomorphism preserves ramification. -/
theorem branch_homeomorph (e : X ≃ₜ Y) (x : X) : e x ∈ branches Y ↔ x ∈ branches X := by
  constructor
  · intro h
    obtain ⟨z, hz, he⟩ := branch_surj (.of_homeomorph e) h
    exact e.injective he ▸ hz
  · intro h
    obtain ⟨z, hz, he⟩ := branch_surj (.of_homeomorph e.symm) h
    exact (e.symm_apply_eq.mp he) ▸ hz

end TopologyByExample.DendriteIsolation
