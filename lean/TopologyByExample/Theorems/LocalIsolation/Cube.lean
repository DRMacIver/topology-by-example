/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Cylinder
public import TopologyByExample.Theorems.LocalIsolation.South
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Isolating fixed points in a single cube

A small postcomposition can be cut off outside the inner cube. At any
resulting fixed point the intermediate value lies in the region where
the cut-off is invisible. A lower bound for displacement in the shell
excludes extra fixed points there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

variable {m : ℕ} {H : E m ≃ₜ E m} {R : ℝ}

private theorem shell_gap (hR : 1 < R) (hF : ∀ x, ‖x‖ ≤ R → H x = x → ‖x‖ < 1) :
    ∃ d > 0, ∀ x, ‖x‖ ≤ R → 1 ≤ ‖x‖ → d ≤ dist x (H x) := by
  let S := closedBall (0 : E m) R ∩ {x | 1 ≤ ‖x‖}
  have hc : IsCompact S := (isCompact_closedBall _ _).inter_right
    (isClosed_le continuous_const continuous_norm)
  let z : E m := (0, 1)
  have hz : ‖z‖ = 1 := by rw [Prod.norm_def, norm_zero, norm_one, max_eq_right zero_le_one]
  have h : S.Nonempty := ⟨z, mem_closedBall_zero_iff.mpr (hz.trans_le hR.le), hz.ge⟩
  obtain ⟨x, hx, hmin⟩ := hc.exists_isMinOn h (continuous_id.dist H.continuous).continuousOn
  have hn : x ≠ H x := fun he ↦ (hF x (mem_closedBall_zero_iff.mp hx.1) he.symm).not_ge hx.2
  exact ⟨_, dist_pos.mpr hn, fun y hy hy' ↦ hmin ⟨mem_closedBall_zero_iff.mpr hy, hy'⟩⟩

private theorem cutoff {P Q : E m ≃ₜ E m} {ε d : ℝ}
    (hd : ∀ x, ‖x‖ ≤ R → 1 ≤ ‖x‖ → d ≤ dist x (H x)) (hε : 2 * ε < d)
    (hs : 1 + 3 * ε < R) (hp : ∀ x, 1 < ‖x‖ → P x = x)
    (hq : ∀ x, dist (Q x) x < ε) :
    ∃ G : E m ≃ₜ E m, Inside G (ball 0 R) ∧ ∀ x, ‖x‖ ≤ R →
      ((P.trans H).trans G) x = x →
      ‖x‖ ≤ 1 ∧ ((P.trans H).trans G : E m → E m) =ᶠ[𝓝 x] ((P.trans H).trans Q) := by
  have hpos := (dist_nonneg.trans_lt (hq 0))
  obtain ⟨s, h₁, h₂⟩ := exists_between hs
  obtain ⟨G, hG, he, -, hm⟩ := TorusTrick.compactify_controlled
    (by linarith : 0 < 1 + 3 * ε) h₁ Q (fun x ↦ (hq x).le)
  refine ⟨G, supported h₂ hG, fun x hx hf ↦ ?_⟩
  let y := H (P x)
  have hf' : G y = x := hf
  have h₃ := hm y
  rw [hf'] at h₃
  have h₄ : ‖x‖ ≤ 1 := by
    by_contra! hn
    have hh := hd x hx hn.le
    exact hε.not_ge (hh.trans (by simpa only [y, hp x hn] using h₃))
  have h₅ : ‖y‖ ≤ 2 * ε + 1 := by
    rw [← dist_zero_right]
    exact (dist_triangle _ x _).trans (add_le_add (by rwa [dist_comm])
      (by rwa [dist_zero_right]))
  have h₆ : ‖Q y‖ < ε + (2 * ε + 1) := by
    rw [← dist_zero_right]
    exact (dist_triangle _ y _).trans_lt (add_lt_add_of_lt_of_le (hq y)
      (by rwa [dist_zero_right]))
  have hy : ‖H (P x)‖ < 1 + 3 * ε := h₅.trans_lt (by linarith)
  have hz : ‖Q (H (P x))‖ < 1 + 3 * ε := h₆.trans_eq (by linarith)
  refine ⟨h₄, ?_⟩
  filter_upwards [(isOpen_lt (H.continuous.comp P.continuous).norm continuous_const).mem_nhds hy,
    (isOpen_lt (Q.continuous.comp (H.continuous.comp P.continuous)).norm
      continuous_const).mem_nhds hz] with z h h'
  exact he _ (le_of_lt h) (le_of_lt h')

/-- Under the cylinder comparison hypothesis, isolate the fixed points in
the larger cube, using only changes compactly supported in its interior.
All new fixed points have affine germs in the original coordinates. -/
theorem isolate [NeZero m] (hw : Available m) (hR : 1 < R) (hH : Inside H univ)
    (hF : ∀ x, ‖x‖ ≤ R → H x = x → ‖x‖ < 1 ∧ x.1 = 0) :
    ∃ P Q : E m ≃ₜ E m, Inside P (ball 0 R) ∧ Inside Q (ball 0 R) ∧
      {x | ‖x‖ ≤ R ∧ ((P.trans H).trans Q) x = x}.Finite ∧
      ∀ x, ‖x‖ ≤ R → ((P.trans H).trans Q) x = x → AffineAt ((P.trans H).trans Q) x := by
  obtain ⟨W, hw', hf, hs⟩ := south hR H hF
  let J := change W H
  obtain ⟨d, hd, hg⟩ := shell_gap hR hf
  obtain ⟨ε, hε, hε'⟩ := exists_between
    (lt_min (half_pos hd) (by linarith : 0 < (R - 1) / 3))
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hε'
  obtain ⟨P, Q, hp, hq, hfin, ha⟩ := compare hw (compact_change W hH)
    (fun x hx ↦ hf x (hx.trans hR.le)) hs hε
  obtain ⟨G, hG, he⟩ := cutoff hg (by linarith : 2 * ε < d) (by linarith) hp hq
  have hi : Inside P (ball 0 R) :=
    ⟨closedBall 0 1, closedBall_subset_ball hR, isCompact_closedBall _ _,
      fun x hx ↦ hp x (lt_of_not_ge (mt mem_closedBall_zero_iff.mpr hx))⟩
  let L := (P.trans J).trans G
  have hfix (x) (hx : ‖x‖ ≤ R) (hx' : L x = x) :
      ‖x‖ ≤ 1 ∧ ((P.trans J).trans Q) x = x :=
    ⟨(he x hx hx').1, (he x hx hx').2.eq_of_nhds.symm.trans hx'⟩
  refine ⟨P.trans W.symm, W.trans G, hi.trans hw'.symm, hw'.trans hG,
    hfin.subset fun x h ↦ hfix x h.1 h.2, fun x hx hx' ↦ ?_⟩
  obtain ⟨hn, ho⟩ := hfix x hx hx'
  obtain ⟨A, b, hb⟩ := ha x hn ho
  refine ⟨A, b, ?_⟩
  filter_upwards [(he x hx hx').2, hb] with z hz hz'
  exact hz.trans hz'

assert_standard_axioms isolate

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
