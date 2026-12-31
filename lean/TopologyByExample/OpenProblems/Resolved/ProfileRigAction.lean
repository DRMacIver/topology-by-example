/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigComplete
import Mathlib.Tactic

/-!
# Conjugation from a single column

An auxiliary topology can be strictly coarser on an individual acting
group, while its conjugation action on the affine extension stays jointly
continuous. Only a single row contributes to each such action.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


namespace Family
namespace J

variable {F : Family}


private theorem commute_place {g : F.J} {i : ℕ} {d : F.H i}
    (hv : move d (g.v.val i) = g.v.val i) (hd : Commute (g.d.val i) d) :
    Commute g (place F i d) := by
  have he : actRow (axis (F := F) i d) g.v = g.v := by
    apply Subtype.ext
    funext j
    rw [actRow_val]
    by_cases h : j = i
    · subst j
      rwa [axis_eq]
    simp [axis_ne h]
  apply J.ext
  · simp [mul_c]
  · simp [mul_v, he]
  rw [mul_d, mul_d, place_d]
  apply Subtype.ext
  funext j
  simp only [Subgroup.coe_mul, Pi.mul_apply]
  by_cases h : j = i
  · subst j
    rw [axis_eq]
    exact hd
  simp [axis_ne h]

variable [t : TopologicalSpace F.P]

theorem fixed_place (h : F.Compatible t) (i : ℕ) (x : Places F) :
    ∀ᶠ a in 𝓝 (1 : F.P), place F i (a i) • x = x := by
  obtain ⟨j, v⟩ := x
  by_cases he : j = i
  · subst j
    filter_upwards [move_eventually (h := fun a : F.P ↦ a i) (h.fixed i) v] with a ha
    apply congrArg (Sigma.mk i)
    simp [applyRow, ha]
  filter_upwards with a
  apply congrArg (Sigma.mk j)
  simp [applyRow, axis_ne he]

theorem conjugation (h : F.Compatible t) (i : ℕ) :
    Continuous fun p : F.P × F.J ↦ place F i (p.1 i) * p.2 * (place F i (p.1 i))⁻¹ := by
  have := h.group
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  have ha : Tendsto (fun q : F.P × F.J ↦ p.1⁻¹ * q.1) (𝓝 p) (𝓝 1) := by
    simpa using! (continuous_const.mul continuous_fst :
      Continuous fun q : F.P × F.J ↦ p.1⁻¹ * q.1).tendsto p
  have hb : Tendsto (fun q : F.P × F.J ↦ p.2⁻¹ * q.2) (𝓝 p) (𝓝 1) := by
    simpa using! (continuous_const.mul continuous_snd :
      Continuous fun q : F.P × F.J ↦ p.2⁻¹ * q.2).tendsto p
  have hg : ∀ᶠ a in 𝓝 (1 : F.P), Commute p.2 (place F i (a i)) := by
    filter_upwards [move_eventually (h := fun a : F.P ↦ a i) (h.fixed i) (p.2.v.val i),
      h.commutes i (p.2.d.val i)] with a hv hd
    exact commute_place hv hd
  refine ((continuous_const.mul continuous_snd).mul continuous_const :
    Continuous fun q : F.P × F.J ↦ place F i (p.1 i) * q.2 * (place F i (p.1 i))⁻¹
    ).continuousAt.congr ?_
  filter_upwards [ha.eventually hg, hb (basic_mem (i + 1))] with q hq hw
  let d := (p.1⁻¹ * q.1) i
  obtain ⟨hv, hd⟩ := hw.2.2.2 i (Nat.lt_succ_self _)
  have hc : Commute (p.2⁻¹ * q.2) (place F i d) :=
    commute_place (by rw [hv, move_zero]) (by rw [hd]; exact Commute.one_left _)
  have he := hq.mul_left hc
  rw [mul_inv_cancel_left] at he
  change Commute q.2 (place F i d) at he
  have hq' : place F i (q.1 i) = place F i (p.1 i) * place F i d := by
    rw [← map_mul]
    simp [d]
  change place F i (p.1 i) * q.2 * (place F i (p.1 i))⁻¹ =
    place F i (q.1 i) * q.2 * (place F i (q.1 i))⁻¹
  rw [hq', mul_assoc (place F i (p.1 i)) (place F i d) q.2, ← he.eq]
  group

end J

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
