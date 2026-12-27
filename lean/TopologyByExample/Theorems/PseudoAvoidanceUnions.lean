/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoAvoidance
public import TopologyByExample.Theorems.InfiniteCompositionTails
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Simultaneous pseudo-deformations off countably many closed sets

Assign each closed set to infinitely many indices. At each stage
choose a small perturbation missing the assigned set and reserve
enough room for all subsequent perturbations. Each infinite tail
composition then misses every set. Consecutive tail compositions can
be joined by connected families of maps with the same avoidance.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology Metric

namespace TopologyByExample.UnstablePoint

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private theorem choose_avoiding (S : ℕ → Set X) (hs : ∀ i, IsClosed (S i))
    (ha : ∀ i, SmallPseudoAvoidance (S i)) :
    ∃ (r : ℕ → ℝ) (K : ℕ → Set C(X, X)) (f : ℕ → C(X, X)),
      (∀ n, 0 < r n) ∧ Tendsto r atTop (𝓝 0) ∧
      ∀ n, IsCompact (K n) ∧ IsConnected (K n) ∧ ContinuousMap.id X ∈ K n ∧
        f n ∈ K n ∧ K n ⊆ ball (ContinuousMap.id X) (r n - r (n + 1)) ∧
        ∀ g ∈ closedBall (f n) (r (n + 1)), range g ⊆ (S n)ᶜ := by
  let R := {t : ℝ // 0 < t}
  let q (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hq (n) : 0 < q n := by unfold q; positivity
  have step (n : ℕ) (r : R) : ∃ (K : Set C(X, X)) (f : C(X, X)) (s : R),
      s.val ≤ q (n + 1) ∧ IsCompact K ∧ IsConnected K ∧ ContinuousMap.id X ∈ K ∧
      f ∈ K ∧ K ⊆ ball (ContinuousMap.id X) (r.val - s.val) ∧
      ∀ g ∈ closedBall f s.val, range g ⊆ (S n)ᶜ := by
    obtain ⟨K, hk, hc, hd, he, f, hf, hm⟩ := ha n _ (half_pos r.property)
    have ho : IsOpen {g : C(X, X) | range g ⊆ (S n)ᶜ} :=
      ContinuousMap.isOpen_setOfPred_range_subset (hs n).isOpen_compl
    obtain ⟨δ, hd', hδ⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (ho.mem_nhds hm)
    let s := min (q (n + 1)) (min (r.val / 2) δ)
    have hb : s ≤ r.val / 2 := (min_le_right _ _).trans (min_le_left _ _)
    exact ⟨K, f, ⟨s, lt_min (hq _) (lt_min (half_pos r.property) hd')⟩, min_le_left _ _,
      hc, hd, he, hf, hk.trans (ball_subset_ball (show r.val / 2 ≤ r.val - s by linarith)),
      fun _ hg ↦ hδ (closedBall_subset_closedBall
        ((min_le_right _ _).trans (min_le_right _ _)) hg)⟩
  choose K f s h using step
  let r : ℕ → R := Nat.rec ⟨q 0, hq 0⟩ s
  refine ⟨fun n ↦ (r n).val, fun n ↦ K n (r n), fun n ↦ f n (r n),
    fun n ↦ (r n).property, ?_, fun n ↦ (h n (r n)).2⟩
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (show Tendsto q atTop (𝓝 0) from tendsto_one_div_add_atTop_nhds_zero_nat)
    (fun n ↦ (r n).property.le) ?_
  rintro (_ | n)
  · exact le_rfl
  exact (h n (r n)).1

/-- A single connected family of maps can omit a countable union of
closed sets, provided each closed set can be avoided by arbitrarily
small connected perturbations. -/
theorem SmallPseudoAvoidance.connected_family_iUnion {S : ℕ → Set X}
    (ha : ∀ i, SmallPseudoAvoidance (S i)) (hs : ∀ i, IsClosed (S i)) :
    ∃ P : Set C(X, X), (∀ f ∈ P, range f ⊆ (⋃ i, S i)ᶜ) ∧ IsConnected P ∧
      ContinuousMap.id X ∈ closure P ∧ IsCompact (insert (ContinuousMap.id X) P) := by
  obtain ⟨r, K, f, hr, ht, h⟩ := choose_avoiding (fun n ↦ S n.unpair.2)
    (fun _ ↦ hs _) (fun _ ↦ ha _)
  obtain ⟨g, hg, he, hf⟩ := exists_composition_tails f r (fun n ↦ (hr n).le) ht
    (fun n ↦ (mem_ball.mp ((h n).2.2.2.2.1 (h n).2.2.2.1)).le)
  have hmono : Monotone (fun n ↦ range (g n)) := by
    refine monotone_nat_of_le_succ fun n ↦ ?_
    rintro _ ⟨x, rfl⟩
    exact ⟨f n x, congrArg (fun t : C(X, X) ↦ t x) (hg n).symm⟩
  have hmiss (n : ℕ) : range (g n) ⊆ (⋃ i, S i)ᶜ := by
    intro y hy hys
    obtain ⟨i, hi⟩ := mem_iUnion.mp hys
    exact (h (Nat.pair n i)).2.2.2.2.2 _ (mem_closedBall.mpr (hf _))
      (hmono (Nat.left_le_pair n i) hy) (by simpa only [Nat.unpair_pair] using hi)
  let B (n : ℕ) := (g (n + 1)).comp '' K n
  refine ⟨⋃ n, B n, ?_, connected_shrinking_chain (ContinuousMap.id X) B ?_ ?_ ?_ ?_⟩
  · intro u hu
    obtain ⟨n, t, -, rfl⟩ := mem_iUnion.mp hu
    rintro _ ⟨x, rfl⟩
    exact hmiss (n + 1) (mem_range_self (t x))
  · exact fun n ↦ (h n).1.image (ContinuousMap.continuous_postcomp _)
  · exact fun n ↦ (h n).2.1.image _ (ContinuousMap.continuous_postcomp _).continuousOn
  · exact fun n ↦ ⟨g (n + 1), ⟨ContinuousMap.id X, (h n).2.2.1, rfl⟩,
      ⟨f (n + 1), (h _).2.2.2.1, (hg _).symm⟩⟩
  · intro V hv
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hv
    filter_upwards [ht.eventually (gt_mem_nhds hε)] with n hn
    rintro _ ⟨u, hu, rfl⟩
    apply hsub
    have hu' := mem_ball.mp ((h n).2.2.2.2.1 hu)
    have hg' := (dist_postcomp (g (n + 1)) u).trans (he _)
    exact mem_ball.mpr ((dist_triangle _ u _).trans_lt (show
      dist ((g (n + 1)).comp u) u + dist u (ContinuousMap.id X) < ε by linarith))

/-- Countably many individually avoidable closed sets can be avoided at
once, even when their union is not closed. -/
theorem pseudoAvoids_iUnion {S : ℕ → Set X} (hs : ∀ i, IsClosed (S i))
    (ha : ∀ i, PseudoAvoids (S i)) (hn : (⋃ i, S i).Nonempty) :
    PseudoAvoids (⋃ i, S i) := by
  obtain ⟨_, hp, hc, he, hk⟩ :=
    SmallPseudoAvoidance.connected_family_iUnion (fun i ↦ (ha i).small) hs
  exact PseudoAvoids.of_connected_family hn hp hc he hk

/-- A countable nonempty set of pseudo-unstable points is avoidable by
one pseudo-deformation. -/
theorem pseudoAvoids_countable {S : Set X} (hs : S.Countable) (hn : S.Nonempty)
    (ha : ∀ x ∈ S, PseudoAvoids {x}) : PseudoAvoids S := by
  obtain ⟨x, hx⟩ := hs.exists_eq_range hn
  have he : S = ⋃ n, {x n} := hx.trans (range_eq_iUnion _)
  rw [he]
  exact pseudoAvoids_iUnion (fun _ ↦ isClosed_singleton)
    (fun n ↦ ha (x n) (hx.symm ▸ mem_range_self n)) (he ▸ hn)

end TopologyByExample.UnstablePoint
