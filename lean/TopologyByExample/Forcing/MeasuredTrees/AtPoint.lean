/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.ServePoint
import Mathlib.Tactic.Linarith

/-!
# Section estimates through fusion

A new mass at a node of the front need only serve the point if the old good
mass in that cone was positive. Below the front the mass *outside* the closed
section increases by at most the allotted error. This comparison uses only
that the front covers the new support.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.MeasuredTrees

open Forcing.RandomGuess Forcing.PartitionTight

variable {W U : Str → Str → Prop} {p q : Str → ℝ} {y : ℕ → Bool} {ε δ : ℝ}

/-- The section of the closed relation at a point. -/
def slice (W : Str → Str → Prop) (y : ℕ → Bool) : Set Str := {s | W s (seg y s.length)}

theorem Closed₂.slice_closed (hw : Closed₂ W) (y : ℕ → Bool) : Closed (slice W y) :=
  fun _ ht _ hs ↦ hw _ _ ht _ _ hs (seg_prefix _ hs.length_le) (length_seg _ _).symm

theorem sumAt_slice (W : Str → Str → Prop) (p : Str → ℝ) (y : ℕ → Bool) (n : ℕ) :
    sumAt ((slice W y).indicator p) [] n = seen W p (seg y n) := by
  classical
  rw [seen, length_seg, sec]
  exact sumAt_congr fun t _ ht ↦ by simp [slice, Set.indicator_apply, ht]

/-- The part retained by a relation has at least the prescribed mass. -/
def Keeps (W : Str → Str → Prop) (y : ℕ → Bool) (p : Str → ℝ) (δ : ℝ) :=
  ∀ n, δ ≤ seen W p (seg y n)

theorem keeps_iff (hw : Closed₂ W) (hp : IsMass p) :
    Keeps W y p δ ↔ δ ≤ restrict p (slice W y) [] := by
  constructor
  · exact fun h ↦ le_restrict hp (hw.slice_closed y) 0 fun n _ ↦ by
      rw [sumAt_slice]; exact h n
  intro h n
  rw [← sumAt_slice]
  exact h.trans (ciInf_le ⟨0, Set.forall_mem_range.mpr fun j ↦ sumAt_nonneg fun s ↦
    Set.indicator_nonneg (fun t _ ↦ hp.nonneg t) _⟩ n)

theorem Keeps.and (h : Keeps W y p δ) (hp : IsMass p)
    (h' : ∀ n, p [] ≤ seen U p (seg y n) + ε) :
    Keeps (fun t v ↦ W t v ∧ U t v) y p (δ - ε) := by
  classical
  intro n
  have h1 : seen W p (seg y n) + seen U p (seg y n) ≤
      seen (fun t v ↦ W t v ∧ U t v) p (seg y n) + p [] := by
    simp only [← sumAt_slice]
    rw [← hp.sumAt_eq (s := []) (k := n), ← sumAt_add, ← sumAt_add]
    refine sumAt_le fun s _ _ ↦ ?_
    simp only [slice, Set.indicator_apply, Set.mem_ofPred_eq]
    have h0 := hp.nonneg s
    split_ifs <;> grind
  linarith [h n, h' n]

/-- If a cone contributes to the old section, almost all the new cone is retained. -/
def Serves (W : Str → Str → Prop) (y : ℕ → Bool) (ε : ℝ) (p q : Str → ℝ) :=
  PositiveAt W p y → Keeps W y q ((1 - ε) * q [])

/-- The loss in the step is at most the prescribed fraction of the original total. -/
theorem Keeps.step {𝒩 : Set (Set ℕ)} (h : Keeps W y p δ) (hw : Closed₂ W)
    (hp : IsMass p) (hq : IsMass q) (he : q [] = p []) (hε : 0 < ε)
    {Y : Set Str} (hf : ∀ w ∈ Y, Piece (masses 𝒩) (Serves W y ε) p q w)
    (hcov : ∃ L, ∀ t : Str, L ≤ t.length → 0 < q t → ∃ w ∈ Y, w <+: t) :
    Keeps W y q (δ - ε * p []) := by
  let C := slice W y
  let a := restrict p C
  let b := restrict q C
  have hc : Closed C := hw.slice_closed y
  have ha : IsMass a := isMass_restrict hp hc
  have hb : IsMass b := isMass_restrict hq hc
  have h1 (w) (hy : w ∈ Y) : a w + q w ≤ b w + ε * q w + p w := by
    obtain ⟨h0, r, hr, hgood, hs, hr0, he⟩ := hf _ hy
    have heq : q w = p w := (he w List.prefix_rfl).trans (div_mul_cancel₀ _ hr0.ne')
    rw [heq]
    have hap : a w ≤ p w := restrict_le hp
    rcases (ha.nonneg w).eq_or_lt with ha' | ha'
    · nlinarith [hb.nonneg w]
    have hpos : PositiveAt W (cone p w) y := by
      refine ⟨_, ha', (keeps_iff hw hp.cone).mpr ?_⟩
      rw [← cone_nil (m := a) (w := w)]
      refine ha.cone.le_restrict hp.cone hc (fun s ↦ ?_) (fun s hs ↦
        mem_of_restrict hp (lt_of_lt_of_le hs (cone_le ha))) []
      unfold cone
      split_ifs <;> first | exact restrict_le hp | exact le_rfl
    have hmr := hr.1.toIsMass
    have h2 := (keeps_iff hw hmr).mp (hgood hpos)
    have h3 := (isMass_restrict hmr hc).eq_of_supp (m := p) (u := w)
      fun s hu ↦ hs (lt_of_lt_of_le hu (restrict_le hmr))
    have h4 : p w / r w * restrict r C w ≤ b w := by
      refine le_restrict hq hc 0 fun n _ ↦ ?_
      have hr' := isMass_restrict hmr hc
      rw [← hr'.sumAt_eq (s := w) (k := n), ← sumAt_mul]
      refine sumAt_le fun t ht _ ↦ ?_
      by_cases h : t ∈ C
      · rw [Set.indicator_of_mem h, he t ht]
        exact mul_le_mul_of_nonneg_left (restrict_le hmr) (div_pos h0 hr0).le
      rw [Set.indicator_of_notMem h]
      have ht' : restrict r C t = 0 :=
        le_antisymm (not_lt.mp fun h' ↦ h (mem_of_restrict hmr h')) (hr'.nonneg _)
      rw [ht', mul_zero]
    have hrw := le_antisymm (hmr.anti (List.nil_prefix (l := w))) (hmr.eq_of_supp hs)
    have h5 := (mul_le_mul_of_nonneg_left (h2.trans h3) (div_pos h0 hr0).le).trans h4
    rw [← hrw, mul_left_comm, div_mul_cancel₀ _ hr0.ne'] at h5
    linarith
  obtain ⟨L, hl⟩ := hcov
  have h2 (n : ℕ) (t : Str) (hn : L ≤ t.length + n)
      (ht : ∀ w ∈ Y, w <+: t → w = t) : a t + q t ≤ b t + ε * q t + p t := by
    induction n generalizing t with
    | zero =>
      by_cases hz : 0 < q t
      · obtain ⟨w, hy, hw⟩ := hl _ hn hz
        exact ht w hy hw ▸ h1 w hy
      have he : q t = 0 := le_antisymm (not_lt.mp hz) (hq.nonneg _)
      have h3 : a t ≤ p t := restrict_le hp
      rw [he, mul_zero]
      linarith [hb.nonneg t]
    | succ n ih =>
      by_cases hy : t ∈ Y
      · exact h1 t hy
      have hi (u : Bool) := ih (t ++ [u]) (by simp; omega) (fun w hY hw ↦ by
        by_cases h : w.length ≤ t.length
        · exact (hy (ht w hY (List.prefix_of_prefix_length_le hw (List.prefix_append _ _) h) ▸
            hY)).elim
        exact hw.eq_of_length_le (by simp; omega))
      linarith [hi true, hi false, ha.add t, hb.add t, hq.add t, hp.add t,
        congrArg (ε * ·) (hq.add t)]
  have h3 := h2 L [] (by simp) fun _ _ ↦ List.prefix_nil.mp
  rw [he] at h3
  refine (keeps_iff hw hq).mpr ?_
  change _ ≤ b []
  have h4 : δ ≤ a [] := (keeps_iff hw hp).mp h
  linarith

end TopologyByExample.MeasuredTrees
