/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Accessible.Trace

/-!
# Compatibility of opposite departures

Two legs form a fork when each reaches a new label which has not
appeared on the other leg. If postcomposing with a walk does not
change the two traces, an oppositely oriented pair in the inner walk
cannot straddle a fork of the outer one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- The indicated left and right labels are reached first on their
own sides, and have not yet appeared on the other side. -/
structure Fork (u : ℤ → ℤ) (a b : ℕ) : Prop where
  /-- First left visit. -/
  fl : Fresh (left u) a
  /-- First right visit. -/
  fr : Fresh (right u) b
  /-- The right leg has not reached the indicated left label. -/
  awayL : left u a ∉ seen (right u) b
  /-- The left leg has not reached the indicated right label. -/
  awayR : right u b ∉ seen (left u) a

/-- The left leg visits `b` before `-a`, the right visits `-a` before `b`. -/
def Reverses (v : ℤ → ℤ) (a b : ℕ) : Prop :=
  (∃ i, (b : ℤ) ∈ seen (left v) i ∧ -(a : ℤ) ∉ seen (left v) i) ∧
    ∃ j, -(a : ℤ) ∈ seen (right v) j ∧ (b : ℤ) ∉ seen (right v) j

/-- No fork has endpoints straddling these two labels. -/
def Compatible (u : ℤ → ℤ) (a b : ℕ) : Prop :=
  ∀ c d, Fork u c d → c < a ∧ d < b ∨ a < c ∧ b < d

variable {u v : ℤ → ℤ} {a b c d : ℕ}

theorem Parallel.reverses (h : Parallel u v) (hr : Reverses u a b) : Reverses v a b := by
  obtain ⟨⟨i, hi, hi'⟩, j, hj, hj'⟩ := hr
  obtain ⟨i', he⟩ := trace_eq_iff.mp h.1 |>.1 i
  obtain ⟨j', he'⟩ := trace_eq_iff.mp h.2 |>.1 j
  exact ⟨⟨i', he.symm ▸ hi, he.symm ▸ hi'⟩, j', he'.symm ▸ hj, he'.symm ▸ hj'⟩

theorem Fork.flip (h : Fork u a b) : Fork (fun i ↦ u (-i)) b a := by
  have he : left (fun i ↦ u (-i)) = right u := funext fun i ↦ by simp [left, right]
  exact ⟨by rw [he]; exact h.fr, h.fl, by rw [he]; exact h.awayR, by rw [he]; exact h.awayL⟩

private theorem no_cross (hf : Fork u c d) {w : ℕ → ℤ} (hw : Leg w)
    (ht : trace (right u) = trace (u ∘ w)) (hi : ∃ i, -(a : ℤ) ∈ seen w i ∧ (b : ℤ) ∉ seen w i)
    (hca : c ≤ a) (hbd : b ≤ d) : False := by
  obtain ⟨i, hi, hn⟩ := hi
  obtain ⟨k, hk, he⟩ := seen_iff.mp hi
  have hc : -(c : ℤ) ∈ seen w k := hw.between (by omega) (by omega)
  obtain ⟨l, hl, hlc, hfl⟩ := first_visit hc
  have hd (j) (hj : j ≤ l) : -(c : ℤ) ≤ w j ∧ w j < d := by
    constructor
    · rcases hj.eq_or_lt with rfl | hj
      · exact hlc.ge
      by_contra! hlt
      exact hfl.not_seen hj (hw.between (by omega) (by omega))
    by_contra! hh
    exact hn (seen_mono w (hj.trans (hl.trans hk)) (hw.between (by omega) (by omega)))
  obtain ⟨r, hr⟩ := trace_eq_iff.mp ht |>.2 l
  have hleft : left u c ∈ seen (right u) r := by
    rw [hr]
    exact seen_iff.mpr ⟨l, le_rfl, congrArg u hlc⟩
  have hrd : d ≤ r := le_of_not_ge fun h ↦ hf.awayL (seen_mono _ h hleft)
  have hright : right u d ∈ seen (u ∘ w) l := hr ▸ mem_seen hrd
  obtain ⟨j, hj, heq⟩ := seen_iff.mp hright
  have hj' := hd j hj
  rcases le_or_gt (w j) 0 with h | h
  · exact hf.awayR (seen_iff.mpr ⟨(w j).natAbs, by omega, by
      unfold left; rw [show -((w j).natAbs : ℤ) = w j by omega]; exact heq⟩)
  exact hf.fr (w j).natAbs (by omega) (by
    change u ((w j).natAbs : ℤ) = _
    rw [show ((w j).natAbs : ℤ) = w j by omega]
    exact heq)

/-- A reversal in the inner walk cannot cross a fork of a walk with
unchanged traces after composition. -/
theorem compatible_of_parallel (hv : Walk v) (ht : Parallel u (u ∘ v)) (hr : Reverses v a b) :
    Compatible u a b := by
  intro c d hf
  have hn₁ := no_cross hf hv.right ht.2 hr.2
  have hw : Leg (fun i ↦ -left v i) := by
    refine ⟨by simp [hv.left.zero], fun i ↦ ?_⟩
    have := hv.left.step i
    omega
  have ht' : trace (right (fun i ↦ u (-i))) =
      trace ((fun i ↦ u (-i)) ∘ fun i ↦ -left v i) := by
    have he : ((fun i ↦ u (-i)) ∘ fun i ↦ -left v i) = left (u ∘ v) := by
      funext i
      simp [left]
    rw [he]
    exact ht.1
  have hr' : ∃ i, -(b : ℤ) ∈ seen (fun i ↦ -left v i) i ∧
      (a : ℤ) ∉ seen (fun i ↦ -left v i) i := by
    obtain ⟨i, hi, hn⟩ := hr.1
    obtain ⟨j, hj, he⟩ := seen_iff.mp hi
    refine ⟨i, seen_iff.mpr ⟨j, hj, congrArg Neg.neg he⟩, fun h ↦ ?_⟩
    obtain ⟨k, hk, hh⟩ := seen_iff.mp h
    exact hn (seen_iff.mpr ⟨k, hk, by omega⟩)
  have hn₂ := no_cross hf.flip hw ht' hr'
  have h₁ : ¬ (c ≤ a ∧ b ≤ d) := fun h ↦ hn₁ h.1 h.2
  have h₂ : ¬ (d ≤ b ∧ a ≤ c) := fun h ↦ hn₂ h.1 h.2
  omega

end TopologyByExample.Accessible
