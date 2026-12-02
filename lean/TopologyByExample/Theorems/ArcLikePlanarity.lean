/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcLikePlaneStages

/-!
# Planar embeddings of arc-like compact metric spaces

The recursively chosen plane arcs converge uniformly. All earlier separation
radii were retained when choosing later perturbations, so the limiting map
is injective. Compactness makes it a closed topological embedding into the
plane. This constructs the embedding itself, rather than assuming planarity
of a supplied inverse-sequence model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter unitInterval

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Exact interval coordinates with shrinking fibers construct a closed embedding into the plane. -/
theorem exists_plane_embedding_of_exact_coordinates (f : ℕ → C(I, I)) (g : ℕ → C(X, I))
    (hg : ∀ n, HasSmallFibers (g n) (1 / ((n : ℝ) + 1)))
    (hbond : ∀ n x, f n (g (n + 1) x) = g n x) :
    ∃ e : C(X, ℝ × ℝ), IsClosedEmbedding e := by
  classical
  choose next hradius hstep using exists_next_planeStage g hg f hbond
  let P : (n : ℕ) → PlaneStage g n := Nat.rec (exists_initial_planeStage g hg).some next
  let r : ℕ → ℝ := fun i ↦ (P i).radius i
  let u : ℕ → C(X, ℝ × ℝ) := fun n ↦ planeMap (P n).chart (g n)
  have rpos (i : ℕ) : 0 < r i := (P i).radius_pos i
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have hbound (i n : ℕ) (hin : i ≤ n) : dist (u n) (u (n + 1)) ≤ r i / 2 / 2 ^ n := by
    have hr := rpos i
    apply (ContinuousMap.dist_le (by positivity)).mpr
    intro x
    have h := hstep n (P n) i hin x
    rw [radius_eq i n hin] at h
    exact h
  have hcauchy : CauchySeq u :=
    cauchySeq_of_le_geometric_two (C := r 0) (fun n ↦ hbound 0 n (Nat.zero_le n))
  obtain ⟨e, he⟩ := cauchySeq_tendsto_of_complete hcauchy
  have herror (i : ℕ) : dist (u i) e ≤ r i := by
    let v : ℕ → C(X, ℝ × ℝ) := fun n ↦ u (max i n)
    have hvs (n : ℕ) : dist (v n) (v (n + 1)) ≤ r i / 2 / 2 ^ n := by
      have hr := rpos i
      by_cases hin : i ≤ n
      · simpa only [v, max_eq_right hin, max_eq_right (show i ≤ n + 1 by omega)]
          using hbound i n hin
      · simp only [v, max_eq_left (show n ≤ i by omega),
          max_eq_left (show n + 1 ≤ i by omega), dist_self]
        positivity
    have heq : v =ᶠ[atTop] u := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact congrArg u (max_eq_right hn)
    have hv : Tendsto v atTop (𝓝 e) := he.congr' heq.symm
    have hb := dist_le_of_le_geometric_two_of_tendsto₀ (C := r i) hvs hv
    simpa only [v, max_eq_left (Nat.zero_le i)] using hb
  have hinj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨i, hi⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
    have hsep := (P i).separates x y hi.le
    have hx := (ContinuousMap.dist_apply_le_dist x).trans (herror i)
    have hy := (ContinuousMap.dist_apply_le_dist y).trans (herror i)
    have htri := dist_triangle (u i x) (e x) (u i y)
    rw [hxy] at htri hx
    rw [dist_comm (e y)] at htri
    change 2 * r i < dist (u i x) (u i y) at hsep
    linarith
  exact ⟨e, e.continuous.isClosedEmbedding hinj⟩

/-- Every arc-like compact metric space has an actual closed topological embedding in the plane. -/
theorem HasIntervalMaps.exists_plane_embedding (hX : HasIntervalMaps X) :
    ∃ e : C(X, ℝ × ℝ), IsClosedEmbedding e := by
  obtain ⟨f, g, hg, hbond⟩ := hX.exists_exact_coordinates
  exact exists_plane_embedding_of_exact_coordinates f g hg hbond

end TopologyByExample.ArcLike
