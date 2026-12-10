/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-!
# Hereditarily closure-preserving ball families force separability

Let `X` be a connected metric space with at least two points, and suppose that for every
`ε > 0` the unindexed family of open `ε`-balls of `X` is hereditarily closure-preserving. We prove
that `X` is separable. The argument has four steps.

* Point-finiteness: every point lies in only finitely many distinct `ε`-balls. Otherwise choose
  infinitely many distinct `ε`-balls containing `x` and, in the `k`-th of them, a point `x_k ≠ x`
  with `dist x x_k < 1 / (k + 1)`; the singletons `{x_k}` then violate closure-preservation.
* Star-finiteness: every `ε`-ball meets only finitely many `ε`-balls, by the symmetry of the
  metric and point-finiteness (a variant of Lemma 1.1 of Z. Balogh and G. Gruenhage, Topology
  Appl. 124 (2002), 445–450).
* Countability: by connectedness every `ε`-ball is reached from a fixed one by a finite chain of
  meeting `ε`-balls, so there are only countably many `ε`-balls.
* Separability: the centres of the `1 / (k + 1)`-balls, over all `k`, are dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3454

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

variable {X : Type*} [MetricSpace X]

/-- The unindexed family of open `ε`-balls of a metric space, as a type of sets. -/
abbrev Balls (X : Type*) [MetricSpace X] (ε : ℝ) : Type _ :=
  {U : Set X | ∃ x : X, U = ball x ε}

/-- A chosen centre of a member of `Balls X ε`. -/
noncomputable def Balls.centre {ε : ℝ} (U : Balls X ε) : X :=
  U.property.choose

/-- A member of `Balls X ε` is the `ε`-ball about its chosen centre. -/
theorem Balls.eq_ball {ε : ℝ} (U : Balls X ε) : U.val = ball U.centre ε :=
  U.property.choose_spec

/-- The ball `ball x ε` as a member of `Balls X ε`. -/
def Balls.mk (x : X) (ε : ℝ) : Balls X ε :=
  ⟨ball x ε, x, rfl⟩

/-- In a connected metric space with two points, every point is a limit of other points. -/
theorem exists_ne_dist_lt [ConnectedSpace X] [Nontrivial X] (x : X) {r : ℝ} (hr : 0 < r) :
    ∃ y, y ≠ x ∧ dist x y < r := by
  by_contra! h
  have hopen : IsOpen ({x} : Set X) :=
    isOpen_singleton_iff.2 ⟨r, hr, fun y hy => by_contra fun hne => (h y hne).not_gt
      (by rwa [dist_comm])⟩
  rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h' | h'
  · exact (singleton_nonempty x).ne_empty h'
  · obtain ⟨y, hy⟩ := exists_ne x
    exact hy (by rw [← mem_singleton_iff, h']; exact mem_univ y)

variable [ConnectedSpace X] [Nontrivial X] {ε : ℝ}

/-- Point-finiteness of a hereditarily closure-preserving family of `ε`-balls. -/
theorem finite_setOf_mem
    (h : IsHereditarilyClosurePreserving (fun U : Balls X ε => U.val)) (x : X) :
    {U : Balls X ε | x ∈ U.val}.Finite := by
  by_contra hinf
  let e := (Set.Infinite.natEmbedding _ hinf)
  let B : ℕ → Balls X ε := fun k => (e k).val
  have hBinj : Function.Injective B := fun a b hab =>
    e.injective (Subtype.ext hab)
  have hxB : ∀ k, x ∈ (B k).val := fun k => (e k).property
  have hpt : ∀ k, ∃ y, y ≠ x ∧ y ∈ (B k).val ∧ dist x y < 1 / (k + 1) := by
    intro k
    have hxk := hxB k
    rw [Balls.eq_ball] at hxk ⊢
    have hδ : 0 < min (ε - dist x (B k).centre) (1 / (k + 1)) :=
      lt_min (sub_pos.2 hxk) (by positivity)
    obtain ⟨y, hyx, hy⟩ := exists_ne_dist_lt x hδ
    refine ⟨y, hyx, ?_, hy.trans_le (min_le_right _ _)⟩
    rw [mem_ball]
    calc dist y (B k).centre ≤ dist y x + dist x (B k).centre := dist_triangle _ _ _
      _ < ε := by
        rw [dist_comm]
        linarith [hy.trans_le (min_le_left _ _)]
  choose y hyx hyB hyd using hpt
  let L : Balls X ε → Set X := fun U => {z | ∃ k, B k = U ∧ z = y k}
  have hL : ∀ U, L U ⊆ U.val := by
    rintro U z ⟨k, rfl, rfl⟩
    exact hyB k
  have hcp := h L hL univ
  have hx : x ∈ closure (⋃ U ∈ (univ : Set (Balls X ε)), L U) := by
    rw [Metric.mem_closure_iff]
    intro r hr
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
    exact ⟨y k, mem_biUnion (mem_univ (B k)) ⟨k, rfl, rfl⟩, (hyd k).trans hk⟩
  rw [hcp] at hx
  obtain ⟨U, -, hU⟩ := mem_iUnion₂.1 hx
  have hsub : (L U).Subsingleton := by
    rintro _ ⟨k, hk, rfl⟩ _ ⟨l, hl, rfl⟩
    rw [hBinj (hk.trans hl.symm)]
  rw [hsub.finite.isClosed.closure_eq] at hU
  obtain ⟨k, -, hk⟩ := hU
  exact hyx k hk.symm

/-- Star-finiteness: an `ε`-ball meets only finitely many `ε`-balls. -/
theorem finite_setOf_meets
    (h : IsHereditarilyClosurePreserving (fun U : Balls X ε => U.val)) (U : Balls X ε) :
    {V : Balls X ε | (U.val ∩ V.val).Nonempty}.Finite := by
  refine ((finite_setOf_mem h U.centre).biUnion fun D _ => finite_setOf_mem h D.centre).subset ?_
  rintro V ⟨w, hwU, hwV⟩
  rw [Balls.eq_ball] at hwU hwV
  let D : Balls X ε := Balls.mk w ε
  have hD : ∀ z, z ∈ D.val ↔ dist z D.centre < ε := fun z => by rw [Balls.eq_ball, mem_ball]
  have hcU : U.centre ∈ ball w ε := by
    rw [mem_ball, dist_comm]
    exact hwU
  have hcV : V.centre ∈ ball w ε := by
    rw [mem_ball, dist_comm]
    exact hwV
  refine mem_iUnion₂.2 ⟨D, hcU, ?_⟩
  change D.centre ∈ V.val
  rw [Balls.eq_ball, mem_ball, dist_comm]
  exact (hD _).1 hcV

/-- Countability: a connected metric space has only countably many `ε`-balls when they form a
hereditarily closure-preserving family. -/
theorem countable_balls (hε : 0 < ε)
    (h : IsHereditarilyClosurePreserving (fun U : Balls X ε => U.val)) :
    Countable (Balls X ε) := by
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  have hmem : ∀ V : Balls X ε, V.centre ∈ V.val := fun V => by
    rw [Balls.eq_ball]; exact mem_ball_self hε
  let R : ℕ → Set (Balls X ε) := fun n =>
    Nat.rec {Balls.mk x₀ ε} (fun _ S => ⋃ U ∈ S, {V | (U.val ∩ V.val).Nonempty}) n
  have hR : ∀ n, (R n).Finite := by
    intro n
    induction n with
    | zero => exact finite_singleton _
    | succ n ih => exact ih.biUnion fun U _ => finite_setOf_meets h U
  let Reach : Set (Balls X ε) := ⋃ n, R n
  have key : ∀ U ∈ Reach, ∀ V : Balls X ε, (U.val ∩ V.val).Nonempty → V ∈ Reach := by
    intro U hU V hUV
    obtain ⟨n, hn⟩ := mem_iUnion.1 hU
    exact mem_iUnion.2 ⟨n + 1, mem_iUnion₂.2 ⟨U, hn, hUV⟩⟩
  let W : Set X := ⋃ U ∈ Reach, U.val
  have hWo : IsOpen W := isOpen_biUnion fun U _ => by rw [Balls.eq_ball]; exact isOpen_ball
  have hWc : IsClosed W := by
    rw [← isOpen_compl_iff, Metric.isOpen_iff]
    intro x hx
    refine ⟨ε, hε, fun z hz hzW => hx ?_⟩
    obtain ⟨U, hU, hzU⟩ := mem_iUnion₂.1 hzW
    exact mem_iUnion₂.2 ⟨Balls.mk x ε, key U hU _ ⟨z, hzU, hz⟩, mem_ball_self hε⟩
  have hWne : W.Nonempty :=
    ⟨x₀, mem_iUnion₂.2 ⟨Balls.mk x₀ ε, mem_iUnion.2 ⟨0, rfl⟩, mem_ball_self hε⟩⟩
  have hW : W = univ := IsClopen.eq_univ ⟨hWc, hWo⟩ hWne
  have hall : ∀ V : Balls X ε, V ∈ Reach := by
    intro V
    have hc : V.centre ∈ W := hW ▸ mem_univ _
    obtain ⟨U, hU, hcU⟩ := mem_iUnion₂.1 hc
    exact key U hU V ⟨_, hcU, hmem V⟩
  rw [← Set.countable_univ_iff]
  exact (countable_iUnion fun n => (hR n).countable).mono fun V _ => hall V

/-- A connected metric space with at least two points is separable if, for every `ε > 0`, its
unindexed family of open `ε`-balls is hereditarily closure-preserving. -/
theorem separableSpace_of_isHereditarilyClosurePreserving
    (h : ∀ ε : ℝ, 0 < ε → IsHereditarilyClosurePreserving (fun U : Balls X ε => U.val)) :
    SeparableSpace X := by
  have hc : ∀ k : ℕ, Countable (Balls X (1 / (k + 1))) := fun k =>
    countable_balls (by positivity) (h _ (by positivity))
  refine ⟨⟨⋃ k : ℕ, range (fun U : Balls X (1 / (k + 1)) => U.centre),
    countable_iUnion fun k => countable_range _, ?_⟩⟩
  rw [Metric.dense_iff]
  intro x r hr
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
  let U : Balls X (1 / (k + 1)) := Balls.mk x _
  have hx : x ∈ U.val := mem_ball_self (by positivity)
  rw [Balls.eq_ball, mem_ball, dist_comm] at hx
  exact ⟨U.centre, mem_ball.2 (hx.trans hk), mem_iUnion.2 ⟨k, mem_range_self U⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3454
