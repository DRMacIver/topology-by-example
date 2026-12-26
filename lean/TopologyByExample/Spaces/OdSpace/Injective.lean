/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OdSpace.Stretch

/-!
# Injectivity on connected sets without folds

Take a connected set in a single open leg, mapped into a single open leg. The two
visits to output leg zero are separated by a centre value. On any other output leg
the only possible turn is at a peak of radius at least one. Hence the bond is injective
if the image misses the outer marks, or if the domain itself meets an outer mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OdSpace

variable {n : ℕ} {i q : Fin (n + 1)} {s : ℝ} {T : Set ℝ}

theorem profile_ne_of_coord (h : coord q (trace i s) ≠ 0) : profile i s q ≠ 0 := by
  intro he
  exact h (by simp [coord, trace, he])

private theorem injOn_of_lt_ne {Y : Type*} {f : ℝ → Y}
    (h : ∀ a ∈ T, ∀ b ∈ T, a < b → f a ≠ f b) : InjOn f T := by
  intro a ha b hb he
  by_contra hn
  rcases lt_or_gt_of_ne hn with hl | hl
  · exact h a ha b hb hl he
  · exact h b hb a ha hl he.symm

/-- Two visits to leg zero are separated by a return to the origin. -/
theorem injOn_trace_zero (hc : IsPreconnected T)
    (hb : T ⊆ Icc 0 (2 * (n : ℝ) + 3))
    (h : ∀ s ∈ T, coord 0 (trace i s) ≠ 0) : InjOn (trace i) T := by
  have hn : 0 ≤ (n : ℝ) := by positivity
  have hd (s) (hs : s ∈ T) := profile_nonzero_zero (profile_ne_of_coord (h s hs))
  have ho : (1 : ℝ) ∉ T := by
    intro hm
    rcases hd _ hm with h' | h' <;> linarith
  apply injOn_of_lt_ne
  intro a ha b hb' hab he
  by_cases hs : 1 ≤ b
  · have ha' : 1 < a := lt_of_not_ge fun hv ↦ ho (hc.ordConnected.out ha hb' ⟨hv, hs⟩)
    have hv : 2 * (n : ℝ) + 1 ≤ a := by rcases hd _ ha with h' | h' <;> linarith
    rw [trace_last i hv, trace_last i (hv.trans hab.le)] at he
    have heq := injOn_leg 0 ⟨by linarith, by linarith [(hb ha).2]⟩
      ⟨by linarith, by linarith [(hb hb').2]⟩ he
    linarith
  · have hv := le_of_not_ge hs
    rw [trace_first i (hab.le.trans hv), trace_first i hv] at he
    have heq := injOn_leg 0 ⟨by linarith, by linarith [(hb ha).1]⟩
      ⟨by linarith, by linarith [(hb hb').1]⟩ he
    linarith

theorem middle_radius_mem (i : Fin (n + 1)) {a : ℝ} (h : |a| ≤ 1) :
    peak i * (1 - |a|) ∈ Icc 0 2 := by
  obtain ⟨hp, hu⟩ := peak_mem i
  have hp' : 0 ≤ peak i := zero_le_one.trans hp
  exact ⟨mul_nonneg hp' (sub_nonneg.mpr h),
    (mul_le_of_le_one_right hp' (sub_le_self _ (abs_nonneg _))).trans hu⟩

/-- A visit to a nonzero leg can turn only at an outer mark. -/
theorem injOn_trace_middle (hc : IsPreconnected T) (hq : q ≠ 0)
    (h : ∀ s ∈ T, coord q (trace i s) ≠ 0)
    (ht : ∀ s ∈ T, ¬ Tail (trace i s)) : InjOn (trace i) T := by
  have hd (s) (hs : s ∈ T) := profile_nonzero_ne hq (profile_ne_of_coord (h s hs))
  have ho : 2 * (q.val : ℝ) ∉ T := by
    intro hm
    apply ht _ hm
    refine ⟨q, peak i, peak_mem _, ?_⟩
    rw [trace_middle i hq (by linarith) (by linarith)]
    simp
  apply injOn_of_lt_ne
  intro a ha b hb hab he
  obtain ⟨ha₁, ha₂⟩ := hd _ ha
  obtain ⟨hb₁, hb₂⟩ := hd _ hb
  rw [trace_middle i hq ha₁.le ha₂.le, trace_middle i hq hb₁.le hb₂.le] at he
  have heq := injOn_leg q (middle_radius_mem i (abs_le.mpr ⟨by linarith, by linarith⟩))
    (middle_radius_mem i (abs_le.mpr ⟨by linarith, by linarith⟩)) he
  have hp : 0 < peak i := zero_lt_one.trans_le (peak_mem i).1
  have habs := mul_left_cancel₀ hp.ne' heq
  rcases le_total a (2 * (q.val : ℝ)) with hl | hl
  · have hu : b < 2 * (q.val : ℝ) := lt_of_not_ge fun h' ↦
      ho (hc.ordConnected.out ha hb ⟨hl, h'⟩)
    rw [abs_of_nonpos (sub_nonpos.mpr hl), abs_of_nonpos (sub_nonpos.mpr hu.le)] at habs
    linarith
  · rw [abs_of_nonneg (sub_nonneg.mpr hl), abs_of_nonneg (sub_nonneg.mpr (hl.trans hab.le))]
      at habs
    linarith

/-- For a connected set missing the centre in both source and image, injectivity follows
if the set meets a tail or the image misses all tails. -/
theorem injOn_bond {A : Set (Star (n + 1))} (hc : IsPreconnected A)
    (ha : origin (n + 1) ∉ A) (hb : origin (n + 1) ∉ bond '' A)
    (ht : (∃ x ∈ A, Tail x) ∨ (∀ x ∈ A, ¬ Tail (bond x))) : InjOn bond A := by
  obtain ⟨i, hi⟩ := single_direction hc ha
  obtain ⟨q, hq⟩ := single_direction (hc.image bond continuous_bond.continuousOn) hb
  let f (x : Star (n + 1)) := scale n (coord i x)
  have he (x) (hx : x ∈ A) : bond x = trace i (f x) :=
    (congrArg bond (eq_leg_of_ne (hi x hx))).trans (bond_leg i (coord_mem i x))
  have hf : InjOn f A := by
    intro x hx y hy hh
    have he' : coord i x = coord i y := (scale_strictMono n).injective hh
    exact (eq_leg_of_ne (hi x hx)).trans
      ((congrArg (leg i) he').trans (eq_leg_of_ne (hi y hy)).symm)
  have hT : IsPreconnected (f '' A) :=
    hc.image f ((continuous_scale n).comp (continuous_coord i)).continuousOn
  have hdir (s) (hs : s ∈ f '' A) : coord q (trace i s) ≠ 0 := by
    obtain ⟨x, hx, rfl⟩ := hs
    rw [← he _ hx]
    exact hq _ (mem_image_of_mem _ hx)
  have hinj : InjOn (trace i) (f '' A) := by
    by_cases h : q = 0
    · subst q
      refine injOn_trace_zero hT ?_ hdir
      rintro _ ⟨x, _, rfl⟩
      have hl := (scale_strictMono n).monotone (coord_mem i x).1
      have hu := (scale_strictMono n).monotone (coord_mem i x).2
      rw [scale_zero] at hl
      rw [scale_outer n (r := 2) (by norm_num)] at hu
      exact ⟨hl, hu.trans (by linarith)⟩
    · apply injOn_trace_middle hT h hdir
      rcases ht with ⟨x, hx, j, r, hr, rfl⟩ | ht'
      · have hne := hq _ (mem_image_of_mem bond hx)
        rw [bond_tail j hr, coord_leg_of_ne h] at hne
        exact (hne rfl).elim
      · rintro _ ⟨x, hx, rfl⟩
        rw [← he x hx]
        exact ht' _ hx
  intro x hx y hy hxy
  rw [he _ hx, he _ hy] at hxy
  exact hf hx hy (hinj (mem_image_of_mem _ hx) (mem_image_of_mem _ hy) hxy)

end TopologyByExample.OdSpace
