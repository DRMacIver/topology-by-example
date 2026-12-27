/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMotions.Patch
public import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Tactic.Linarith

/-!
# Perturbing requested displacements into the interior

There is an interval of possible transverse positions for every nonstationary request.
Shift both points to the right and raise the lower of them by the same amount. Their
vertical separation decreases faster than the displacement allowance can decrease.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMotions

open Metric CarpetPlane OpenApproximation

namespace Patch

variable {B : Set P} (C : Patch B) {x y : P} {U V : Set P}

/-- A point strictly inside the chart and its two bounds. -/
def strict (z : P) : Prop := z ∈ ball (0 : P) C.r ∧ C.a < z.1 ∧ C.b < z.2

/-- An active request can be met along this vertical line by a displacement in
the interior of the patch. -/
def good (U V : Set P) (u : ℝ) : Prop :=
  ∃ s t : ℝ, (u, s) ∈ U ∧ (u, t) ∈ V ∧ C.strict (u, s) ∧ C.strict (u, t) ∧
    |s - t| ≤ taper (0 : P) C.r (u, s)

private theorem gap {s t e : ℝ} (he : 0 < e) (h : e < |s - t|) :
    |min (s + e) (max s t) - min (t + e) (max s t)| = |s - t| - e := by
  rcases le_total s t with hst | hst
  · rw [abs_of_nonpos (sub_nonpos.mpr hst)] at h ⊢
    rw [max_eq_right hst, min_eq_left (by linarith : s + e ≤ t),
      min_eq_right (by linarith : t ≤ t + e), abs_of_nonpos (by linarith)]
    linarith
  · rw [abs_of_nonneg (sub_nonneg.mpr hst)] at h ⊢
    rw [max_eq_left hst, min_eq_right (by linarith : s ≤ s + e),
      min_eq_left (by linarith : t + e ≤ s), abs_of_nonneg (by linarith)]
    linarith

private theorem perturb_dist {e m : ℝ} (he : 0 < e) (hm : x.2 ≤ m) :
    dist x (x.1 + e, min (x.2 + e) m) ≤ e := by
  rw [dist_eq_max, max_le_iff]
  refine ⟨?_, ?_⟩
  · simp [abs_of_pos he]
  · change |x.2 - min (x.2 + e) m| ≤ e
    rw [abs_le]
    have hl := min_le_left (x.2 + e) m
    have hu : x.2 ≤ min (x.2 + e) m := le_min (by linarith) hm
    constructor <;> linarith

private theorem perturb {m : ℝ} (hu : IsOpen U) (hx : x ∈ U) (hb : x ∈ B)
    (h : x ∈ ball (0 : P) C.r) (hm : x.2 ≤ m) (hm' : C.b < m) :
    ∃ δ > 0, ∀ e, 0 < e → e < δ → (x.1 + e, min (x.2 + e) m) ∈ U ∧
      C.strict (x.1 + e, min (x.2 + e) m) := by
  obtain ⟨δ, hδ, hs⟩ := Metric.mem_nhds_iff.mp
    ((hu.inter isOpen_ball).mem_nhds (show x ∈ U ∩ ball (0 : P) C.r from ⟨hx, h⟩))
  refine ⟨δ, hδ, fun e he he' ↦ ?_⟩
  have hv := hs (mem_ball'.mpr ((perturb_dist he hm).trans_lt he'))
  obtain ⟨ha, hb'⟩ := (C.local_iff _ h).mp hb
  exact ⟨hv.1, hv.2, ha.trans_lt (lt_add_of_pos_right _ he),
    lt_min (hb'.trans_lt (lt_add_of_pos_right _ he)) hm'⟩

theorem good_infinite (hu : IsOpen U) (hv : IsOpen V)
    (hx : x ∈ U) (hy : y ∈ V) (hb : x ∈ B) (h : C.rel x y) (hne : x ≠ y) :
    {u | C.good U V u}.Infinite := by
  obtain ⟨hx', hy'⟩ := C.active h hne
  have hn : x.2 ≠ y.2 := fun he ↦ hne (Prod.ext h.2.1.symm he)
  have hpos := abs_pos.mpr (sub_ne_zero.mpr hn)
  have hm : C.b < max x.2 y.2 := by
    rcases hn.lt_or_gt with h' | h'
    · exact ((C.local_iff _ hx').mp hb).2.trans_lt (h'.trans_le (le_max_right _ _))
    · exact ((C.local_iff _ hy').mp h.1).2.trans_lt (h'.trans_le (le_max_left _ _))
  obtain ⟨a, ha, H⟩ := C.perturb hu hx hb hx' (le_max_left _ _) hm
  obtain ⟨b, hb', K⟩ := C.perturb hv hy h.1 hy' (le_max_right _ _) hm
  let δ := min a (min b |x.2 - y.2|)
  have hδ : 0 < δ := lt_min ha (lt_min hb' hpos)
  apply (Set.Ioo_infinite (lt_add_of_pos_right x.1 hδ)).mono
  rintro u ⟨hu, hu'⟩
  let e := u - x.1
  have he : 0 < e := sub_pos.mpr hu
  have he' : e < δ := by unfold e; linarith
  obtain ⟨h₁, h₂, h₃⟩ := (lt_min_iff.mp he').imp_right lt_min_iff.mp
  obtain ⟨hu₀, hs⟩ := H e he h₁
  obtain ⟨hv₀, ht⟩ := K e he h₂
  rw [h.2.1] at hv₀ ht
  rw [show u = x.1 + e from (add_sub_cancel _ _).symm]
  refine ⟨_, _, hu₀, hv₀, hs, ht, ?_⟩
  rw [gap he h₃]
  have hl := taper_lip (0 : P) C.r x (x.1 + e, min (x.2 + e) (max x.2 y.2))
  have hf := abs_le.mp hl
  have hd := perturb_dist (x := x) he (le_max_left x.2 y.2)
  linarith [(snd_bound x y).trans h.2.2]

end Patch

end TopologyByExample.CarpetMotions
