/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Fine
public import TopologyByExample.Theorems.FixedPointCubical.Count

/-!
# A finite lattice over compact parts of a sheet

The index set consists of the points of a compact neighbourhood
whose coordinates lie on the mesh. Points are adjacent within one
step in the sheet metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {h : ℝ}

/-- All three coordinates belong to the lattice. -/
def Lattice (h : ℝ) (a : Pt) : Prop := ∀ i, Line h (a i)

/-- Grid vertices in a prescribed region. -/
abbrev Vertices (π : X → Pt) (T : Set X) (h : ℝ) :=
  {x : X // x ∈ T ∧ Lattice h (π x)}

/-- The room in the sheets used to realise the mesh. -/
structure Grid (π : X → Pt) (T : Set X) (h : ℝ) : Prop where
  sheet : Sheet π
  compact : IsCompact T
  pos : 0 < h
  chart : ∀ ⦃x⦄, x ∈ T → ChartAt π x (4 * h)

theorem Sheet.fine (hp : Sheet π) (ht : IsCompact T) :
    ∀ᶠ h in Cubical.fine, Grid π T h := by
  obtain ⟨r, hr, hc⟩ := hp.uniform ht
  filter_upwards [eventually_small (show 0 < r / 4 by positivity)] with h hh
  exact ⟨hp, ht, hh.2.1, fun x hx ↦ (hc x hx).shrink (by linarith [hh.2.1])
    (by linarith [hh.2.2])⟩

theorem Lattice.equal (ha : Lattice h a) (hb : Lattice h b) (hp : 0 < h)
    (he : dist a b < h) : a = b :=
  funext fun i ↦ (ha i).equal (hb i) hp ((dist_pi_lt_iff hp).mp he i)

/-- Coordinate locations of vertices. -/
def indices (h : ℝ) (a : Pt) : Site := fun i ↦ index h (a i)

/-- Realisation of an integer triple. -/
def locate (h : ℝ) (u : Site) : Pt := fun i ↦ u i * h

theorem locate_mem (h : ℝ) (u : Site) : Lattice h (locate h u) := fun _ ↦ ⟨_, rfl⟩

theorem locate_indices (ha : Lattice h a) (hp : 0 < h) : locate h (indices h a) = a :=
  funext fun i ↦ ((ha i).coord hp).symm

theorem indices_locate (hp : 0 < h) (u : Site) : indices h (locate h u) = u :=
  funext fun _ ↦ Line.index_eq hp _

theorem Lattice.near (ha : Lattice h a) (hb : Lattice h b) (hp : 0 < h)
    (he : dist a b ≤ h) : Near (indices h a) (indices h b) := by
  intro i
  have hi := (dist_pi_le_iff hp.le).mp he i
  rw [Real.dist_eq, abs_le] at hi
  exact ⟨(ha i).index_le (hb i) hp (by linarith), (hb i).index_le (ha i) hp (by linarith)⟩

theorem Near.locate_dist {u v : Site} (hu : Near u v) (hp : 0 < h) :
    dist (locate h u) (locate h v) ≤ h := by
  rw [dist_pi_le_iff hp.le]
  intro i
  rw [Real.dist_eq, abs_le]
  have h₁ : (u i : ℝ) ≤ v i + 1 := by exact_mod_cast (hu i).1
  have h₂ : (v i : ℝ) ≤ u i + 1 := by exact_mod_cast (hu i).2
  unfold locate
  constructor <;> nlinarith

theorem Lattice.dist (ha : Lattice h a) (hb : Lattice h b) (hp : 0 < h)
    (he : Near (indices h a) (indices h b)) : dist a b ≤ h := by
  have ht := he.locate_dist hp
  rwa [locate_indices ha hp, locate_indices hb hp] at ht

end TopologyByExample.FixedPointIndex.Cubical
