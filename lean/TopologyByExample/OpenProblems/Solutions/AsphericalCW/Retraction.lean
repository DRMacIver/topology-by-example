/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Homotopy extension on a cell

Projection from the point above the center retracts the cylinder onto its bottom and sides.
Pasting the initial map to the given boundary homotopy there yields a homotopy on the disk.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

local notation "Disk[" n "]" => {x // x ∈ closedBall (0 : Fin n → ℝ) 1}
local notation "Boundary[" n "]" => {x // x ∈ sphere (0 : Fin n → ℝ) 1}

/-- A homotopy on the boundary of a closed cell extends over any given initial map on the cell. -/
public theorem extend_cell {Y : Type*} [TopologicalSpace Y] {n : ℕ}
    (f : C(↥(closedBall (0 : Fin n → ℝ) 1), Y))
    (H : C(↥(sphere (0 : Fin n → ℝ) 1), C(I, Y)))
    (h : ∀ x, H x 0 = f ⟨x.val, sphere_subset_closedBall x.property⟩) :
    ∃ G : C(↥(closedBall (0 : Fin n → ℝ) 1), C(I, Y)),
      (∀ x, G x 0 = f x) ∧
      ∀ x : ↥(sphere (0 : Fin n → ℝ) 1),
        G ⟨x.val, sphere_subset_closedBall x.property⟩ = H x := by
  classical
  obtain ⟨r, hr, hr_bottom, hr_side⟩ := CWComplexes.closedBallHepRetraction n
  let A : Set (Disk[n] × I) := {p | (r p).2 = 0}
  let B : Set (Disk[n] × I) := {p | (r p).1.val ∈ sphere (0 : Fin n → ℝ) 1}
  have hA : IsClosed A := isClosed_eq r.continuous.snd continuous_const
  have hB : IsClosed B := isClosed_sphere.preimage
    (continuous_subtypeVal.comp r.continuous.fst)
  have hcover : A ∪ B = univ := eq_univ_of_forall hr
  let g (p : Disk[n] × I) : Y :=
    if hp : p ∈ A then f (r p).1 else H ⟨(r p).1.val, (hr p).resolve_left hp⟩ (r p).2
  have hg_bottom (p : Disk[n] × I) (hp : p ∈ A) : g p = f (r p).1 := dite_eq_left hp
  have hg_side (p : Disk[n] × I) (hp : p ∈ B) : g p = H ⟨(r p).1.val, hp⟩ (r p).2 := by
    by_cases hzero : p ∈ A
    · simpa only [show (r p).2 = 0 from hzero] using
        (hg_bottom p hzero).trans (h ⟨(r p).1.val, hp⟩).symm
    · exact dite_eq_right hzero
  have hg : Continuous g := by
    rw [← continuousOn_univ, ← hcover, continuousOn_union_iff_of_isClosed hA hB]
    refine ⟨(f.continuous.comp r.continuous.fst).continuousOn.congr hg_bottom,
      continuousOn_iff_continuous_domRestrict.mpr ?_⟩
    let b (p : B) : Boundary[n] := ⟨(r p.val).1.val, p.property⟩
    have hb : Continuous b :=
      ((continuous_subtypeVal.comp r.continuous.fst).comp continuous_subtypeVal).subtype_mk _
    have hbt : Continuous (fun p : B ↦ (r p.val).2) := r.continuous.snd.comp continuous_subtypeVal
    exact (H.uncurry.continuous.comp (hb.prodMk hbt)).congr fun p ↦ (hg_side p.val p.property).symm
  refine ⟨(⟨g, hg⟩ : C(Disk[n] × I, Y)).curry, ?_, ?_⟩
  · intro x
    have hx : (x, (0 : I)) ∈ A := congrArg Prod.snd (hr_bottom x)
    change g (x, 0) = f x
    rw [hg_bottom _ hx, hr_bottom]
  · intro x
    apply ContinuousMap.ext
    intro t
    let z : Disk[n] × I := (⟨x.val, sphere_subset_closedBall x.property⟩, t)
    have hrx : r z = z := hr_side z.1 t x.property
    have hx : z ∈ B := by
      change (r z).1.val ∈ sphere (0 : Fin n → ℝ) 1
      rw [hrx]
      exact x.property
    have hx' : (⟨(r z).1.val, hx⟩ : Boundary[n]) = x :=
      Subtype.ext (congrArg (fun p : Disk[n] × I ↦ p.1.val) hrx)
    change g z = H x t
    rw [hg_side z hx, hx']
    exact congrArg (H x) (congrArg Prod.snd hrx)

end TopologyByExample.AsphericalCW
