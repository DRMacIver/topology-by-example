/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Trace
import Mathlib.Tactic.Linarith

/-!
# Starting points of escaping traces at vanishing scales

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

open Relation

variable {K : Set ℂ} {f : ℂ → ℂ} {a r R t : ℝ} {x : ℂ} {n : ℕ}

/-- One step with growth factor two. The chain scale can be chosen
anew, so that deleting the first step is always allowed. -/
def Step (K : Set ℂ) (f : ℂ → ℂ) (a : ℝ) (u v : ℂ × ℝ) : Prop :=
  ∃ y ∈ K, dist u.1 y < 2 * u.2 ∧ (∃ r > 0, Blocked K a r (f u.1) (f y)) ∧
    (v.1 = f u.1 ∨ v.1 = f y) ∧ v.2 = dist (f u.1) (f y)

/-- The centre and initial radius of some finite succession of steps
whose final radius exceeds `R`. -/
def starts (K : Set ℂ) (f : ℂ → ℂ) (a R : ℝ) : Set (ℂ × ℝ) :=
  {u | u.1 ∈ K ∧ ∃ v, ReflTransGen (Step K f a) u v ∧ R < v.2}

/-- Centres at which an escape can begin arbitrarily nearby and at
arbitrarily small initial scales. -/
def limits (K : Set ℂ) (f : ℂ → ℂ) (a R : ℝ) : Set ℂ :=
  {x | x ∈ K ∧ (x, (0 : ℝ)) ∈ closure (starts K f a R)}

theorem Trace.steps (h : Trace K f a r 2 R n x t) (hr : 0 < r) :
    ∃ p ∈ K, ReflTransGen (Step K f a) (p, r) (x, t) := by
  induction h with
  | start hx => exact ⟨_, hx, .refl⟩
  | next _ _ hy hd hb hz hu _ ih =>
    obtain ⟨p, hp, hs⟩ := ih
    exact ⟨p, hp, hs.tail ⟨_, hy, hd, ⟨r, hr, hb⟩, hz, by dsimp only; linarith⟩⟩

theorem compact_limits (hk : IsCompact K) : IsCompact (limits K f a R) :=
  hk.inter_right (isClosed_closure.preimage (continuous_id.prodMk continuous_const))

/-- Compactness lets us pass from escaping traces at every positive
scale to some limiting starting point. -/
theorem limits_nonempty (hk : IsCompact K)
    (h : ∀ r > 0, ∃ n x t, Trace K f a r 2 R n x t ∧ R < t) :
    (limits K f a R).Nonempty := by
  let S := (K ×ˢ Icc (0 : ℝ) 1) ∩ closure (starts K f a R)
  have hc : IsCompact S := (hk.prod isCompact_Icc).inter_right isClosed_closure
  have hz : 0 ∈ Prod.snd '' S := by
    rw [← (hc.image continuous_snd).isClosed.closure_eq]
    refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
    let r := min (ε / 2) 1
    have hr : 0 < r := lt_min (by linarith) zero_lt_one
    obtain ⟨n, x, t, ht, ht'⟩ := h _ hr
    obtain ⟨p, hp, hs⟩ := ht.steps hr
    have hm : (p, r) ∈ S :=
      ⟨⟨hp, hr.le, min_le_right _ _⟩, subset_closure ⟨hp, (x, t), hs, ht'⟩⟩
    refine ⟨r, ⟨(p, r), hm, rfl⟩, ?_⟩
    rw [dist_zero_left, Real.norm_of_nonneg hr.le]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith)
  obtain ⟨⟨p, t⟩, hpt, he⟩ := hz
  change t = 0 at he
  subst t
  exact ⟨p, hpt.1.1, hpt.2⟩

/-- Removing the first step at a limiting starting point yields both a
blocked pair near its image and a new escaping trace starting there. -/
theorem step_near_limit (hf : ContinuousOn f K) (hm : MapsTo f K K) (hr : 0 < R)
    (hx : x ∈ limits K f a R) {ε : ℝ} (he : 0 < ε) :
    ∃ p ∈ K, ∃ q ∈ K, dist p (f x) < ε ∧ dist q (f x) < ε ∧
      (∃ s > 0, Blocked K a s p q) ∧
      ∃ v ∈ starts K f a R, dist (f x, (0 : ℝ)) v < ε := by
  obtain ⟨δ, hδ, hc⟩ := Metric.continuousWithinAt_iff.mp (hf x hx.1) (ε / 2) (by linarith)
  obtain ⟨u, ⟨hu, v, hs, hv⟩, hd⟩ := Metric.mem_closure_iff.mp hx.2
    (min R (δ / 4)) (lt_min hr (by linarith))
  rw [Prod.dist_eq, dist_comm x, Real.dist_eq, zero_sub, abs_neg, max_lt_iff] at hd
  have hd₁ := (lt_min_iff.mp hd.1).2
  have hd₂ := lt_min_iff.mp hd.2
  have hu' : u.2 < R := lt_of_le_of_lt (le_abs_self _) hd₂.1
  rcases hs.cases_head with rfl | ⟨w, ⟨y, hy, hy', hb, hw, hw'⟩, ht⟩
  · exact (hu'.not_ge hv.le).elim
  have h₁ := hc hu (by linarith)
  have h₂ := hc hy (by linarith [le_abs_self u.2, dist_triangle_left y x u.1])
  have hwk : w.1 ∈ K := hw.elim (fun h ↦ h.symm ▸ hm hu) (fun h ↦ h.symm ▸ hm hy)
  refine ⟨_, hm hu, _, hm hy, by linarith, by linarith, hb,
    w, ⟨hwk, v, ht, hv⟩, ?_⟩
  rw [Prod.dist_eq, max_lt_iff, dist_comm (f x), dist_zero_left, hw',
    Real.norm_of_nonneg dist_nonneg]
  refine ⟨?_, by linarith [dist_triangle_right (f u.1) (f y) (f x)]⟩
  rcases hw with h | h <;> rw [h] <;> linarith

end TopologyByExample.PlanarLipschitz
