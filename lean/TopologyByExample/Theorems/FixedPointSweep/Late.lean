/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Motion
public import TopologyByExample.Theorems.FixedPointSweep.Narrow
import Mathlib.Tactic.Linarith

/-!
# No early or late coincidences

While the angular motion is small it stays away from comparisons
near the base. At the end of the sweep the displacement near the
centre is larger than the two compressed positions can allow.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}
variable {a : ℝ} {H : E m → E m} {t : Weight}

theorem extend_tiny (hd : 0 < δ) (hδ : δ < 1 / 1000) (hp : P.Fine δ)
    (t : Weight) (hx : ‖x‖ < 1 / 100) : ‖P.extend t x‖ < 1 / 80 := by
  have h := Tiling.extend_dist hd hp t x
  rw [dist_eq_norm] at h
  linarith [norm_sub_norm_le (P.extend t x) x]

theorem Route.final_dist (R : Route m δ) {s : ℝ} (hs : 1 ≤ s) (hx : ‖x‖ ≤ 1 / 50) :
    1 / 32 < dist (R.e (x, s)).1 x := by
  obtain ⟨a, ha, _, h⟩ := R.ends
  rw [h _ _ ((sub_le_self _ ha.le).trans hs)]
  exact R.finish _ hx

namespace Route.Launch

variable (J : R.Launch)

theorem match_eq (hs : 0 ≤ phase t z.2) (he : J.motion P Q t z = w) :
    R.e (P.extend t z.1, phase t z.2) = (Q.extend t w.1, phase t z.2) := by
  have h := congrArg Prod.fst he
  rw [motion_first, angular_follow _ _ _ _ hs] at h
  refine Prod.ext ?_ (R.level _)
  change _ = Q.extend _ _
  rw [← h]
  exact ((Q.extended t).apply_symm_apply _).symm

theorem match_late (hd : 0 < δ) (hδ : δ < 1 / 1000)
    (hp : P.Fine δ) (hq : Q.Fine δ) (hz : z ∈ tiny m) (hw : w ∈ tiny m)
    (he : J.motion P Q t z = w) : phase t z.2 < 1 := by
  by_contra! hs
  have hx := extend_tiny hd hδ hp t hz.1
  have hy := extend_tiny hd hδ hq t hw.1
  have h := R.final_dist hs (hx.le.trans (by norm_num))
  rw [J.match_eq (zero_le_one.trans hs) he] at h
  change 1 / 32 < dist (Q.extend t w.1) (P.extend t z.1) at h
  linarith [dist_le_norm_add_norm (Q.extend t w.1) (P.extend t z.1)]

theorem match_phase (hd : 0 < δ) (hδ : δ < 1 / 1000)
    (hp : P.Fine δ) (hq : Q.Fine δ) (hs : Narrow H δ a) (ht : t.val ≤ a)
    (hz : z ∈ cylinder m) (he : H z = J.motion P Q t z) :
    z ∈ tiny m ∧ J.motion P Q t z ∈ tiny m ∧ phase t z.2 ∈ Ioo (0 : ℝ) 1 := by
  obtain ⟨hx, hy, hg⟩ := hs z hz _ ((J.motion_mem P Q t z).mpr hz) he
  refine ⟨hx, hy, ?_, J.match_late hd hδ hp hq hx hy rfl⟩
  by_contra! h
  have h₁ := (phase_start t hx.2 h).trans ht
  have h₂ := hg h₁ h₁
  rw [dist_comm] at h₂
  exact (J.angular_small t hd hp hq h z.1).not_gt h₂

end Route.Launch

end TopologyByExample.FixedPointIndex.Sweep
