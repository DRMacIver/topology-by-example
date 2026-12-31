/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.TranslationFibres

/-!
# General position by a small translation

Inside the target cube the cutoff is identically one. Hence every
encounter after translating gives a point in the corresponding
fibre of the displacement projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}

theorem shifted_event {k : ℕ} (hz : z ∈ events S P Q k)
    {v : V m} (hv : ‖v‖ ≤ 1 / 16) (he : ∀ p, (S.e p).1 = shift v (R.e p).1) :
    ∃ r ∈ pairs R P Q k, offset m r = v ∧ (r.2, r.1.2) = z := by
  obtain ⟨A, ha, B, hb, h, hx, hy⟩ := hz
  let a := S.e.symm z
  have hs : shift v (R.e a).1 = z.1 :=
    (he a).symm.trans (congrArg Prod.fst (S.e.apply_symm_apply z))
  have ht : ‖shift v (R.e a).1‖ ≤ 1 / 4 := by rw [hs]; exact hy.2
  have hf : (R.e a).1 + v = z.1 := (shift_cube hv ht).symm.trans hs
  refine ⟨(R.e a, z.1), ?_, ?_, Prod.ext rfl ((R.level a).trans (S.symm_level _))⟩
  · exact mem_iUnion₂.mpr ⟨A, ha, mem_iUnion₂.mpr ⟨B, ⟨hb, h⟩,
      ⟨a, ⟨hx, mem_univ _⟩, rfl⟩, hy⟩⟩
  · change z.1 - (R.e a).1 = v
    rw [← hf, add_sub_cancel_left]

theorem position_near (R : Route m δ) (P Q : Tiling m) (hm : 0 < m)
    {W : Set (V m)} (hw : W ∈ 𝓝 0) :
    ∃ S : Route m δ, Positioned S P Q ∧ ∃ v ∈ W,
      ∀ p, (S.e p).1 = shift v (R.e p).1 := by
  obtain ⟨U, hu, hh⟩ := translation_fibres R P Q hm
  have hs : ∀ᶠ v : V m in 𝓝 0, ‖v‖ ≤ 1 / 16 :=
    (continuousAt_id.norm.eventually (gt_mem_nhds (by simp : ‖(0 : V m)‖ < 1 / 16))).mono
      (fun _ h ↦ h.le)
  obtain ⟨v, hv, hw, hd, S, he⟩ :=
    hu.inter_nhds_nonempty (inter_mem hw (hs.and R.shift_route))
  obtain ⟨hf, hn⟩ := hh v hv
  refine ⟨S, ⟨?_, ?_⟩, v, hw, he⟩
  · apply (hf.image fun r ↦ (r.2, r.1.2)).subset
    intro z hz
    obtain ⟨r, hr, ho, e⟩ := shifted_event hz hd he
    exact ⟨r, ⟨hr, ho⟩, e⟩
  · intro z hz
    obtain ⟨r, hr, ho, _⟩ := shifted_event hz hd he
    exact hn ⟨r, hr, ho⟩

end TopologyByExample.FixedPointIndex.Sweep
