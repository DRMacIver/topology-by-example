/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteIncompatibility
public import TopologyByExample.Cardinals.MetricDensity
public import Mathlib.Data.Set.Pairwise.Lattice

/-!
# Metric density from pairwise disjoint open balls

Separated sets give disjoint balls, while countably many maximal
separated sets suffice for density. This computes the cellularity of
every pseudometric space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals

universe u v

/-- The index set of a disjoint family of nonempty open sets. -/
theorem mk_le_cellularity_indexed {I X : Type u} [TopologicalSpace X] (U : I → Set X)
    (ho : ∀ i, IsOpen (U i)) (hn : ∀ i, (U i).Nonempty)
    (hd : ∀ i j, i ≠ j → Disjoint (U i) (U j)) : #I ≤ cellularity X := by
  have hi : Function.Injective U := by
    intro i j h
    by_contra he
    obtain ⟨x, hx⟩ := hn i
    exact disjoint_left.mp (hd i j he) hx (h ▸ hx)
  rw [← mk_range_eq _ hi]
  apply mk_le_cellularity
  · rintro _ ⟨i, rfl⟩
    exact ⟨ho i, hn i⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
  exact hd i j (fun e ↦ h (congrArg U e))

variable {X : Type u} [PseudoMetricSpace X]

/-- A family with prescribed minimum separation is bounded by cellularity. -/
theorem mk_le_cellularity_of_separated {I : Type u} (x : I → X) {r : ℝ} (hr : 0 < r)
    (hs : ∀ i j, i ≠ j → r ≤ dist (x i) (x j)) : #I ≤ cellularity X := by
  refine mk_le_cellularity_indexed (fun i ↦ Metric.ball (x i) (r / 2))
    (fun _ ↦ Metric.isOpen_ball) (fun _ ↦ ⟨_, Metric.mem_ball_self (half_pos hr)⟩) ?_
  intro i j h
  refine disjoint_left.mpr fun y hi hj ↦ ?_
  rw [Metric.mem_ball] at hi hj
  exact (hs i j h).not_gt ((dist_triangle_left _ _ y).trans_lt
    ((add_lt_add hi hj).trans_eq (add_halves r)))

/-- Existence of a separated net of prescribed mesh. -/
theorem exists_separated_net (X : Type u) [PseudoMetricSpace X] {r : ℝ} (hr : 0 < r) :
    ∃ s : Set X, s.Pairwise (fun x y ↦ r ≤ dist x y) ∧ ∀ x, ∃ y ∈ s, dist x y < r := by
  let P : Set (Set X) := {s | s.Pairwise (fun x y ↦ r ≤ dist x y)}
  obtain ⟨s, hs, hm⟩ := zorn_subset P (fun c hc h ↦
    ⟨⋃₀ c, (pairwise_sUnion h.directedOn).mpr fun _ h' ↦ hc h', fun _ ↦ subset_sUnion_of_mem⟩)
  refine ⟨s, hs, fun x ↦ ?_⟩
  by_contra! hn
  have hi : insert x s ∈ P := by
    apply Set.Pairwise.insert hs
    intro y hy _
    exact ⟨hn y hy, (dist_comm x y) ▸ hn y hy⟩
  have hx : x ∈ s := hm hi (subset_insert _ _) (mem_insert _ _)
  exact hr.not_ge (by simpa using hn x hx)

/-- In every pseudometric space cellularity equals density. -/
theorem cellularity_eq_density (X : Type u) [PseudoMetricSpace X] :
    cellularity X = density X := by
  let r (n : ℕ) := 1 / (n + 1 : ℝ)
  have hp (n) : 0 < r n := by unfold r; positivity
  choose s hs hnet using fun n ↦ exists_separated_net X (hp n)
  have hd : Dense (⋃ n, s n) := by
    refine Metric.dense_iff.mpr fun x ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨y, hy, he⟩ := hnet n x
    exact ⟨y, Metric.mem_ball.mpr ((dist_comm _ _).trans_lt (he.trans hn)),
      mem_iUnion.mpr ⟨n, hy⟩⟩
  refine le_antisymm (cellularity_le_density X)
    ((density_le_of_dense hd).trans (max_le (aleph0_le_cellularity _)
      (mk_countable_union_le (aleph0_le_cellularity _) s fun n ↦ ?_)))
  exact mk_le_cellularity_of_separated (fun x : s n ↦ x.val) (hp n)
    fun x y h ↦ hs n x.property y.property (fun e ↦ h (Subtype.ext e))

end TopologyByExample.Cardinals
