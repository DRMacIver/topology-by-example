/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Cells
public import TopologyByExample.Theorems.CWFixedPoints.Assembly.AddCell
public import TopologyByExample.Theorems.CWFixedPoints.Assembly.Line
public import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Characteristic maps of a classical CW complex

Extend the maps radially to Euclidean space. The image of each
boundary sphere lies in open cells of strictly lower dimension.
A change of coordinates makes each one-dimensional characteristic
map into an edge of the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ClassicalCells

open CWComplexes

variable {X : Type} [TopologicalSpace X] [W : CWComplex (univ : Set X)] {m n : ℕ}

/-- Characteristic map extended radially beyond the closed ball. -/
def disk (i : W.cell n) : C((Fin n → ℝ), X) :=
  ⟨_, (W.continuousOn n i).comp_continuous capBall.continuous capBall_mem⟩

theorem disk_apply (i : W.cell n) {x : Fin n → ℝ} (h : x ∈ closedBall 0 1) :
    disk i x = W.map n i x :=
  congrArg (W.map n i) (capBall_self h)

theorem disk_inj (i : W.cell n) : InjOn (disk i) (ball 0 1) := by
  intro x hx y hy h
  rw [disk_apply i (ball_subset_closedBall hx), disk_apply i (ball_subset_closedBall hy)] at h
  have hi := (W.map n i).injOn
  rw [W.source_eq] at hi
  exact hi hx hy h

theorem disk_image (i : W.cell n) : disk i '' ball 0 1 = cwOpenCell n i :=
  image_congr fun _ hx ↦ disk_apply i (ball_subset_closedBall hx)

theorem below (i : W.cell n) {x : X} (hx : x ∈ disk i '' sphere 0 1) :
    ∃ m < n, ∃ j : W.cell m, x ∈ cwOpenCell m j := by
  obtain ⟨s, hs, rfl⟩ := hx
  rw [disk_apply i (sphere_subset_closedBall hs)]
  obtain ⟨J, hJ⟩ := CWComplex.cellFrontier_subset_finite_openCell (C := (univ : Set X)) n i
  have h := hJ (mem_image_of_mem (W.map n i) hs)
  simp only [mem_iUnion, exists_prop] at h
  obtain ⟨m, hm, j, -, h⟩ := h
  exact ⟨m, hm, j, h⟩

theorem disjoint {i : W.cell n} {j : W.cell m} (h : n ≠ m) :
    Disjoint (cwOpenCell n i) (cwOpenCell m j) :=
  W.pairwiseDisjoint' (mem_univ (⟨n, i⟩ : Σ n, W.cell n)) (mem_univ (⟨m, j⟩ : Σ n, W.cell n))
    (fun he ↦ h (congrArg Sigma.fst he))

/-- The high cells, with their original dimensions. -/
abbrev High (X : Type) [TopologicalSpace X] [W : CWComplex (univ : Set X)] :=
  {i : Σ n, W.cell n // 2 ≤ i.fst}

/-- A high-dimensional characteristic map with its interior properties. -/
def high (i : High X) : HighCell X where
  dim := i.val.fst
  high := i.property
  disk := disk i.val.snd
  inj := disk_inj _
  off := by
    rw [disk_image]
    apply disjoint_left.mpr
    intro x hx hs
    obtain ⟨m, hm, j, hj⟩ := below _ hs
    exact disjoint_left.mp (disjoint hm.ne') hx hj

theorem high_cell (i : High X) : (high i).cell = cwOpenCell i.val.fst i.val.snd :=
  disk_image _

theorem high_separate : Pairwise fun i j : High X ↦ Disjoint (high i).cell (high j).cell := by
  intro i j hij
  rw [high_cell, high_cell]
  exact W.pairwiseDisjoint' (mem_univ i.val) (mem_univ j.val) (Subtype.val_injective.ne hij)

/-- The one-dimensional characteristic map, with parameters in the unit interval. -/
def edge (e : W.cell 1) : C(ℝ, X) :=
  ⟨fun t ↦ disk e (Line.coord.symm t), by fun_prop⟩

theorem edge_cell (e : W.cell 1) : edge e '' Ioo 0 1 = cwOpenCell 1 e := by
  rw [← disk_image, ← Line.image_ball, image_image]
  simp only [edge, ContinuousMap.coe_mk, Homeomorph.symm_apply_apply]

theorem edge_inj (e : W.cell 1) : InjOn (edge e) (Ioo 0 1) := by
  intro s hs t ht h
  exact Line.coord.symm.injective (disk_inj e
    ((Line.ball_iff _).mpr (by simpa using hs)) ((Line.ball_iff _).mpr (by simpa using ht)) h)

theorem edge_separate :
    Pairwise fun e f : W.cell 1 ↦ Disjoint (edge e '' Ioo 0 1) (edge f '' Ioo 0 1) := by
  intro e f h
  rw [edge_cell, edge_cell]
  exact W.pairwiseDisjoint' (mem_univ (⟨1, e⟩ : Σ n, W.cell n)) (mem_univ ⟨1, f⟩)
    (fun he ↦ h (eq_of_heq (Sigma.mk.inj he).2))

theorem endpoint (e : W.cell 1) {t : ℝ} (h : t = 0 ∨ t = 1) :
    edge e t ∈ ⋃ v : W.cell 0, cwOpenCell 0 v := by
  have hs : Line.coord.symm t ∈ sphere 0 1 := (Line.sphere_iff _).mpr (by simpa using h)
  obtain ⟨m, hm, v, hv⟩ := below e (mem_image_of_mem _ hs)
  have he : m = 0 := by omega
  subst m
  exact mem_iUnion.mpr ⟨v, hv⟩

variable [Finite (Σ n, W.cell n)]

theorem finite_cells (n : ℕ) : Finite (W.cell n) :=
  Finite.of_injective (fun i : W.cell n ↦ (⟨n, i⟩ : Σ n, W.cell n))
    (fun _ _ h ↦ eq_of_heq (Sigma.mk.inj h).2)

/-- The graph formed by the zero- and one-dimensional cells. -/
def skeleton (X : Type) [TopologicalSpace X] [W : CWComplex (univ : Set X)]
    [Finite (Σ n, W.cell n)] : Skeleton X where
  points := ⋃ v : W.cell 0, cwOpenCell 0 v
  finite := by
    have := finite_cells (X := X) 0
    refine finite_iUnion fun v ↦ ?_
    rw [cwOpenCell, RelCWComplex.openCell_zero_eq_singleton]
    exact finite_singleton _
  E := W.cell 1
  edges := @Fintype.ofFinite _ (finite_cells 1)
  edge := edge
  left e := endpoint e (Or.inl rfl)
  right e := endpoint e (Or.inr rfl)
  away := by
    intro e t ht h
    obtain ⟨v, hv⟩ := mem_iUnion.mp h
    have he := mem_image_of_mem (edge e) ht
    rw [edge_cell] at he
    exact disjoint_left.mp (disjoint one_ne_zero) he hv
  inj := edge_inj
  separate := edge_separate

theorem skeleton_cases {x : X} (hx : x ∈ (skeleton X).space) :
    (∃ v : W.cell 0, x ∈ cwOpenCell 0 v) ∨ ∃ e : W.cell 1, x ∈ cwOpenCell 1 e := by
  rcases (skeleton X).cases hx with h | ⟨e, he⟩
  · exact Or.inl (mem_iUnion.mp h)
  exact Or.inr ⟨e, (edge_cell e).le he⟩

theorem classify (i : W.cell n) {x : X} (hx : x ∈ cwOpenCell n i) :
    x ∈ (skeleton X).space ∨ ∃ j : High X, (high j).dim = n ∧ x ∈ (high j).cell := by
  match n with
  | 0 => exact Or.inl ((skeleton X).point (mem_iUnion.mpr ⟨i, hx⟩))
  | 1 =>
    obtain ⟨t, ht, rfl⟩ := (edge_cell i).ge hx
    exact Or.inl ((skeleton X).on_edge i (Ioo_subset_Icc_self ht))
  | n + 2 =>
    let j : High X := ⟨⟨n + 2, i⟩, Nat.le_add_left _ _⟩
    exact Or.inr ⟨j, rfl, (high_cell j).ge hx⟩

/-- The graph and all higher cells of a finite classical CW complex. -/
def cells (X : Type) [TopologicalSpace X] [W : CWComplex (univ : Set X)]
    [Finite (Σ n, W.cell n)] : Cells X where
  low := skeleton X
  H := High X
  finite := Fintype.ofFinite _
  disk := high
  away := by
    intro i
    rw [high_cell]
    apply disjoint_left.mpr
    intro x hx he
    rcases skeleton_cases he with ⟨v, hv⟩ | ⟨e, hv⟩
    · exact disjoint_left.mp (disjoint (show i.val.fst ≠ 0 by have := i.property; omega)) hx hv
    exact disjoint_left.mp (disjoint (show i.val.fst ≠ 1 by have := i.property; omega)) hx hv
  separate := high_separate
  lower := by
    intro i x hx
    rw [(high i).range_wall] at hx
    obtain ⟨m, hm, j, hj⟩ := below i.val.snd hx
    rcases classify j hj with h | ⟨k, he, hk⟩
    · exact Or.inl h
    exact Or.inr ⟨k, he.trans_lt hm, hk⟩
  cover := by
    intro x
    have h := (CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).ge (mem_univ x)
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp h
    rcases classify i hi with h | ⟨j, -, h⟩
    · exact Or.inl h
    exact Or.inr ⟨j, h⟩

end TopologyByExample.FixedPointIndex.ClassicalCells
