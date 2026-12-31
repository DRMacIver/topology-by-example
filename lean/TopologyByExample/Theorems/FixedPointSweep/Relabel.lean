/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.ClockShift
import Mathlib.Tactic.Linarith

/-!
# Changing the time parameter in a sweep

The input and output use the same new label. A bounded correction
leaves constant collars at the ends. Since the angular variables
are untouched, all encounters are carried to their new labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}

theorem relabel_route {a : ℝ} (ha : 0 < a)
    (hl : ∀ x t, t ≤ a + a → (R.e (x, t)).1 = (R.e (x, 0)).1)
    (hr : ∀ x t, 1 - (a + a) ≤ t → (R.e (x, t)).1 = (R.e (x, 1)).1)
    {d : V m → ℝ} (hb : ∀ x, |d x| ≤ a) (hd : Continuous d) (hR : Rules univ d)
    {b : E m ≃ₜ E m} (he : ∀ z, b z = (z.1, z.2 + d (R.e z).1)) :
    ∃ S : Route m δ, ∀ w, (S.e.symm (relabel d w)).1 = (R.e.symm w).1 := by
  let c := timeShear hd
  let e := (b.symm.trans R.e).trans c
  have h₁ (z) : (e z).1 = (R.e (b.symm z)).1 := rfl
  have h₂ (z) : (e z).2 = z.2 := by
    change (R.e (b.symm z)).2 + d (R.e (b.symm z)).1 = _
    rw [R.level]
    exact (congrArg Prod.snd ((he (b.symm z)).symm.trans (b.apply_symm_apply z)))
  have h₃ (z) : (b.symm z).1 = z.1 :=
    by simpa only [he] using congrArg Prod.fst (b.apply_symm_apply z)
  have h₄ (z) : (b.symm z).2 + d (R.e (b.symm z)).1 = z.2 :=
    congrArg Prod.snd ((he (b.symm z)).symm.trans (b.apply_symm_apply z))
  have left (x t) (ht : t ≤ a) : (e (x, t)).1 = (R.e (x, 0)).1 := by
    have h : (b.symm (x, t)).2 ≤ a + a := by
      have h' := h₄ (x, t)
      change _ = t at h'
      linarith [(abs_le.mp (hb (R.e (b.symm (x, t))).1)).1]
    exact (hl (b.symm (x, t)).1 _ h).trans (by rw [h₃])
  have right (x t) (ht : 1 - a ≤ t) : (e (x, t)).1 = (R.e (x, 1)).1 := by
    have h : 1 - (a + a) ≤ (b.symm (x, t)).2 := by
      have h' := h₄ (x, t)
      change _ = t at h'
      linarith [(abs_le.mp (hb (R.e (b.symm (x, t))).1)).2]
    exact (hr (b.symm (x, t)).1 _ h).trans (by rw [h₃])
  have ht : 1 - a ≤ 1 := sub_le_self _ ha.le
  refine ⟨⟨e, h₂, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · have hid := Rules.identity (univ : Set (E m))
    have hbr : Rules univ b :=
      (hid.fst.pair (hid.snd.plus (hR.after R.rules.fst))).congr fun z _ ↦ he z
    exact (relabel_rules hR).after (R.rules.after hbr.symm)
  · intro z hz
    have h : 1 / 2 ≤ ‖(b.symm z).1‖ := by rwa [h₃]
    exact Prod.ext (by rw [h₁, R.outside _ h, h₃]) (h₂ z)
  · exact ⟨a, ha, fun x t h ↦ (left x t h).trans (left x 0 ha.le).symm,
      fun x t h ↦ (right x t h).trans (right x 1 ht).symm⟩
  · intro x
    rw [left _ _ ha.le]
    exact R.start x
  · intro x hx
    rw [right _ _ ht]
    exact R.finish x hx
  · intro w
    change (b (R.e.symm (c.symm (c w)))).1 = _
    rw [Homeomorph.symm_apply_apply, he]

end TopologyByExample.FixedPointIndex.Sweep
