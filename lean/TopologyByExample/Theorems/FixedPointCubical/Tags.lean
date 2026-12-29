/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Atlas

/-!
# Tags distinguishing the local sheets

Record one distance-to-complement coordinate for each chart containing
the point on the same sheet. These tags distinguish the lifts without
distorting distances within a chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

/-- The gluings are transitive over every projected point. -/
structure Coherent (U : ι → Set Pt) (A : Nerve ι) : Prop where
  target (i : ι) : IsOpen (U i)
  glue ⦃a : Pt⦄ ⦃i j k : ι⦄ : a ∈ U i → a ∈ U j → a ∈ U k →
    A.edge i j → A.edge j k → A.edge i k

open Classical in
/-- A Lipschitz marker positive on an open chart. -/
def marker (L : Set Pt) (a : Pt) : ℝ :=
  if Lᶜ.Nonempty then infDist a Lᶜ else 1

theorem marker_pos {L : Set Pt} (h : IsOpen L) : 0 < marker L a ↔ a ∈ L := by
  unfold marker
  split
  · next hn =>
    rw [← h.isClosed_compl.notMem_iff_infDist_pos hn, notMem_compl_iff]
  next hn =>
    exact iff_of_true one_pos (by_contra fun ha ↦ hn ⟨_, ha⟩)

theorem marker_zero {L : Set Pt} (ha : a ∉ L) : marker L a = 0 := by
  simp only [marker, ite_eq_left (show Lᶜ.Nonempty from ⟨a, ha⟩), infDist_zero_of_mem
    (show a ∈ Lᶜ from ha)]

theorem marker_dist (L : Set Pt) (a b : Pt) : dist (marker L a) (marker L b) ≤ dist a b := by
  unfold marker
  split
  · simpa using (lipschitz_infDist_pt Lᶜ).dist_le_mul a b
  simp

open Classical in
/-- Distances to the boundary in all adjacent charts. -/
def tag (U : ι → Set Pt) (A : Nerve ι) (i : ι) (a : Pt) : ι → ℝ :=
  fun j ↦ if A.edge i j then marker (U j) a else 0

theorem Coherent.tag_pos (h : Coherent U A) :
    0 < tag U A i a j ↔ A.edge i j ∧ a ∈ U j := by
  classical
  by_cases he : A.edge i j <;> simp [tag, he, marker_pos (h.target j)]

theorem Coherent.tag_eq (h : Coherent U A) (ha : a ∈ U i) (hb : a ∈ U j)
    (he : A.edge i j) : tag U A i a = tag U A j a := by
  classical
  funext k
  by_cases hk : a ∈ U k
  · have hv : A.edge i k ↔ A.edge j k :=
      ⟨h.glue hb ha hk (A.symm he), h.glue ha hb hk he⟩
    simp only [tag, hv]
  simp [tag, marker_zero hk]

theorem tag_dist [Fintype ι] (U : ι → Set Pt) (A : Nerve ι) (i : ι) (a b : Pt) :
    dist (tag U A i a) (tag U A i b) ≤ dist a b := by
  classical
  rw [dist_pi_le_iff dist_nonneg]
  intro j
  by_cases he : A.edge i j
  · simpa [tag, he] using marker_dist (U j) a b
  simp [tag, he]

end TopologyByExample.FixedPointIndex.Cubical
