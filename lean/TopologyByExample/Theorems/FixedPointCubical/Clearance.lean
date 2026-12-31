/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Ruling
import Mathlib.Tactic.Linarith

/-!
# Mesh size and a connecting set

A compact path or continuum avoiding an obstruction induces equality
for every connectivity test on the edges missing that obstruction.
The same distance bound separates two obstructions on faces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

/-- A mesh fine enough to leave space between two sets. -/
def Clearance (h : ℝ) (B V : Set Pt) : Prop := ∀ x ∈ B, ∀ y ∈ V, 4 * h < dist x y

namespace Tiling

variable (A : Tiling S h) {p q : A.N} {e : A.E} {f : A.F}

/-- The edges missing one prescribed obstruction. -/
def missing (B : Set Pt) := {e : A.E | A.bar e ⊆ Bᶜ}

theorem through (hv : IsPreconnected V) (hs : V ⊆ S) (hp : A.pt p ∈ V) (hq : A.pt q ∈ V)
    (hd : Clearance h B V) : Agree (A.missing B) p.val q.val := by
  intro r hr
  refine A.carried.grid.round_constant hv (fun x hx ↦ A.carried.round (hs hx)) r ?_ hp hq
  intro x v w hx ha hb
  refine A.carried.grid.rounding (A.carried.pad_small (hs hx)) r ?_ ha hb
  intro i a b hu hu' he
  let d : A.E := ⟨(i, a), A.carried.link A.fits (hs hx) hu hu' he⟩
  have hh : d ∈ A.missing B := by
    intro z hz hz'
    have hw : dist a.val z ≤ h := A.bar_dist hz
    linarith [A.pos, hd _ hz' _ hx, dist_triangle z a.val x, dist_comm a.val z]
  have hi : r a = r (A.s i a) := hr _ hh
  rwa [A.fits he] at hi

theorem origin_dist (hi : A.s.onEdge e.val f.val) :
    dist (A.origin f) (A.pt (A.foot e)) ≤ h := by
  obtain ⟨j, -, he | he⟩ := A.ruling hi
  · have h' : A.pt (A.foot e) = A.origin f := congrArg Subtype.val he
    rw [h', dist_self]
    exact A.pos.le
  have h' : A.pt (A.foot e) = A.origin f + stride h j :=
    (congrArg Subtype.val he).trans (A.origin_step f j)
  rw [h', ← rail_one]
  exact rail_dist _ _ A.pos ⟨zero_le_one, le_rfl⟩

theorem face_dist (hi : A.s.onEdge e.val f.val) (hx : x ∈ A.bar e) :
    dist (A.origin f) x ≤ 2 * h := by
  linarith [dist_triangle (A.origin f) (A.pt (A.foot e)) x, A.origin_dist hi, A.bar_dist hx]

end Tiling

end TopologyByExample.FixedPointIndex.Cubical
