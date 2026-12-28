/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Labels
public import TopologyByExample.Theorems.DendriteCombs.Layout
public import TopologyByExample.Theorems.DendriteArms.Place

/-!
# Opening up an interval around a single attachment site

Use a rationally ordered spine with an open gap in the placement
immediately after zero. A single side at zero can then be placed at
one or both ends of this gap.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]
  {r z p q a b x y : X}

private theorem opened (ha : Strict r a p) (hp : Under r p q) (hb : Strict r q b) :
    ∃ s : ℚ → X, (∀ i j, i < j → Strict r (s i) (s j)) ∧ s 0 = p ∧
      (∀ j, 0 < j → Strict r q (s j)) ∧ ∀ i, Strict r a (s i) ∧ Strict r (s i) b := by
  obtain ⟨f, hf, hf'⟩ := DendriteArms.place_interval ℚ ha
  obtain ⟨g, hg, hg'⟩ := DendriteArms.place_interval ℚ hb
  let s (i : ℚ) := if i < 0 then f i else if i = 0 then p else g i
  have h₀ : s 0 = p := by simp [s]
  have hl (i : ℚ) (hi : i < 0) : s i = f i := by simp [s, hi]
  have hu (i : ℚ) (hi : 0 < i) : s i = g i := by simp [s, hi.not_gt, hi.ne']
  refine ⟨s, ?_, h₀, fun j hj ↦ by rw [hu j hj]; exact (hg' _).1, ?_⟩
  · intro i j hij
    rcases lt_trichotomy i 0 with hi | rfl | hi
    · rw [hl i hi]
      rcases lt_trichotomy j 0 with hj | rfl | hj
      · rw [hl j hj]
        exact (hf.lt _ _).mp hij
      · rw [h₀]
        exact (hf' _).2
      rw [hu j hj]
      exact ((hf' _).2.trans_le hp).trans (hg' _).1
    · rw [h₀, hu j hij]
      exact hp.trans_lt (hg' _).1
    rw [hu i hi, hu j (hi.trans hij)]
    exact (hg.lt _ _).mp hij
  intro i
  rcases lt_trichotomy i 0 with hi | rfl | hi
  · rw [hl i hi]
    exact ⟨(hf' _).1, (hf' _).2.trans (hp.trans_lt hb)⟩
  · rw [h₀]
    exact ⟨ha, hp.trans_lt hb⟩
  rw [hu i hi]
  exact ⟨(ha.trans_le hp).trans (hg' _).1, (hg' _).2⟩

/-- A spine point strictly beyond an attachment cannot be an
ancestor of a position at that attachment. -/
theorem past (h : Wing r p z x) (hy : Strict r p y) (hz : Under r y z) :
    ¬ Under r y x := by
  intro he
  have hm := under_median.mpr ⟨hz, he⟩
  rw [h.median_eq (hy.le.trans hz)] at hm
  exact hy.not_ge hm

/-- If an order fits at p and q, it can be used as the single side
order at zero on a rational spine. -/
theorem center_layout {T : Tooth} (ha : Strict r a p) (hp : Under r p q)
    (hb : Strict r q b) (hz : Under r b z) {f : T → X} (hf : Placed r f)
    (hw : ∀ x, Wing r p z (f x) ∨ Wing r q z (f x)) :
    ∃ P : Layout r z (center T), P.Inside a b := by
  obtain ⟨s, hs, h₀, hu, hl⟩ := opened ha hp hb
  have hs' (i : ℚ) := (hl i).2.le.trans hz
  have hq := hb.le.trans hz
  have hn (y : X) (hy : Strict r q y) (hyz : Under r y z) (x : T) :
      ¬ Under r y (f x) :=
    (hw x).elim (fun h ↦ past h (hp.trans_lt hy) hyz) (fun h ↦ past h hy hyz)
  let g (i : ℚ) (x : center T i) := f (center.val x)
  have hg (i : ℚ) : Placed r (g i) := fun x y ↦ hf (center.val x) (center.val y)
  have ho (i : ℚ) (x : center T i) : ¬ Under r (g i x) z :=
    (hw (center.val x)).elim (fun h ↦ h.outside (hp.trans hq)) (fun h ↦ h.outside hq)
  have hlow (i : ℚ) (x : center T i) : Under r (s i) (g i x) := by
    obtain rfl := center.eq_zero x
    rw [h₀]
    exact (hw (center.val x)).elim (fun h ↦ h.left) (fun h ↦ hp.trans h.left)
  have hhigh (i j : ℚ) (h : i < j) (x : center T i) : ¬ Under r (s j) (g i x) :=
    hn _ (hu _ (by rwa [center.eq_zero x] at h)) (hs' j) (center.val x)
  exact ⟨⟨s, hs, hs', g, hg, ho, hlow, hhigh⟩,
    fun i ↦ ⟨(hl i).1, (hl i).2, fun x ↦ hn b hb hz (center.val x)⟩⟩

end TopologyByExample.DendriteRays
