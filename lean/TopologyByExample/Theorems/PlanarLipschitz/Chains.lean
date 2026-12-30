/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Normed.Affine.AddTorsor
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Detours in the open thickening and failures of chain connectivity

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {K W S : Set ℂ} {a r t : ℝ} {p q x y : ℂ}

/-- The pair cannot be joined within either of the indicated balls, even
after thickening the continuum by half the chain scale. -/
def Blocked (K : Set ℂ) (a r : ℝ) (p q : ℂ) : Prop :=
  ¬JoinedIn (thickening (r / 2) K ∩ ball p a) p q ∧
  ¬JoinedIn (thickening (r / 2) K ∩ ball q a) p q

theorem Blocked.symm (h : Blocked K a r p q) : Blocked K a r q p :=
  ⟨fun hj ↦ h.2 hj.symm, fun hj ↦ h.1 hj.symm⟩

/-- A connected subset inside an open set of the plane can be joined up
by paths in that open set. -/
theorem joined_open (ho : IsOpen W) (hs : S ⊆ W) (hc : IsPreconnected S)
    (hp : p ∈ S) (hq : q ∈ S) : JoinedIn W p q := by
  have hsub := hc.subset_connectedComponentIn hp hs
  have h : IsPathConnected (connectedComponentIn W p) :=
    ho.connectedComponentIn.isConnected_iff_isPathConnected.mp
      ⟨⟨_, hsub hp⟩, isPreconnected_connectedComponentIn⟩
  exact (h.joinedIn _ (hsub hp) _ (hsub hq)).mono (connectedComponentIn_subset _ _)

/-- A connected subset of the original continuum suffices to rule out
a blocked pair. -/
theorem Blocked.no_connected (h : Blocked K a r p q) (hr : 0 < r)
    (hs : S ⊆ K ∩ ball p a) (hc : IsPreconnected S) (hp : p ∈ S) (hq : q ∈ S) : False := by
  have ht : K ⊆ thickening (r / 2) K := self_subset_thickening (by linarith) K
  exact h.1 (joined_open (isOpen_thickening.inter isOpen_ball)
    (S := S) (fun _ hx ↦ ⟨ht (hs hx).1, (hs hx).2⟩) hc hp hq)

/-- If the endpoint balls overlap at the midpoint, the two segments to
that midpoint remain in the ambient neighbourhood and in the test ball. -/
theorem join_balls (hx : x ∈ ball p a) (hy : y ∈ ball p a)
    (hs : ball x t ⊆ W) (hu : ball y t ⊆ W) (hd : dist x y < 2 * t) :
    JoinedIn (W ∩ ball p a) x y := by
  have ht : 0 < t := by linarith [dist_nonneg (x := x) (y := y)]
  let m := midpoint ℝ x y
  have hm : m ∈ ball p a := (convex_ball p a).midpoint_mem hx hy
  have hmx : m ∈ ball x t := by
    rw [mem_ball, show m = midpoint ℝ x y from rfl, dist_midpoint_left]
    norm_num
    linarith
  have hmy : m ∈ ball y t := by
    rw [mem_ball, show m = midpoint ℝ x y from rfl, dist_midpoint_right]
    norm_num
    linarith
  have hj (z : ℂ) (hz : z ∈ ball p a) (hmz : m ∈ ball z t) (hb : ball z t ⊆ W) :
      JoinedIn (W ∩ ball p a) z m := by
    have he : z ∈ ball z t ∩ ball p a := ⟨mem_ball_self ht, hz⟩
    have hc := ((convex_ball z t).inter (convex_ball p a)).isPathConnected ⟨z, he⟩
    exact (hc.joinedIn z he m ⟨hmz, hm⟩).mono fun _ h ↦ ⟨hb h.1, h.2⟩
  exact (hj x hx hmx hs).trans (hj y hy hmy hu).symm

/-- Linear interpolation turns any chain into a path in the open
half-scale thickening, preserving the ball constraint. -/
theorem join_chain (hr : 0 < r) {n : ℕ} {c : ℕ → ℂ}
    (hm : ∀ i ≤ n, c i ∈ K ∩ ball p a)
    (hd : ∀ i < n, dist (c i) (c (i + 1)) < r) :
    JoinedIn (thickening (r / 2) K ∩ ball p a) (c 0) (c n) := by
  have hs (x : ℂ) (hx : x ∈ K) : ball x (r / 2) ⊆ thickening (r / 2) K :=
    fun _ hz ↦ mem_thickening_iff.mpr ⟨_, hx, mem_ball.mp hz⟩
  induction n with
  | zero =>
    have h := hm 0 le_rfl
    exact JoinedIn.refl ⟨hs _ h.1 (mem_ball_self (by linarith)), h.2⟩
  | succ n ih =>
    have hx := hm n (Nat.le_succ n)
    have hy := hm _ le_rfl
    exact (ih (fun i hi ↦ hm i (Nat.le_succ_of_le hi))
      (fun i hi ↦ hd i (Nat.lt_succ_of_lt hi))).trans
      (join_balls hx.2 hy.2 (hs _ hx.1) (hs _ hy.1) (by linarith [hd n (Nat.lt_succ_self n)]))

/-- In particular the pair cannot be joined by any finite chain of
steps strictly shorter than the given scale inside either test ball. -/
theorem Blocked.no_chain (h : Blocked K a r p q) (hr : 0 < r) {n : ℕ} {c : ℕ → ℂ}
    (h₀ : c 0 = p) (hₙ : c n = q) (hd : ∀ i < n, dist (c i) (c (i + 1)) < r)
    (hm : (∀ i ≤ n, c i ∈ K ∩ ball p a) ∨ (∀ i ≤ n, c i ∈ K ∩ ball q a)) : False := by
  subst p q
  rcases hm with h' | h'
  · exact h.1 (join_chain hr h' hd)
  · exact h.2 (join_chain hr h' hd)

end TopologyByExample.PlanarLipschitz
