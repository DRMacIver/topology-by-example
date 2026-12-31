/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Tree
import Mathlib.Tactic.Linarith

/-!
# Points outside the closed gaps

A surviving point cannot stay in successive intervals touching
the same endpoint forever. Hence the corresponding endpoint
wave has large amplitude there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

namespace Gaps

variable {E : Set ℝ} (h : Throughout E)

/-- Positions inside a span that never fall in a closed gap. -/
noncomputable def rest (s : Span E) := Ioo s.l s.r \ holes h s

theorem divide (s : Span E) : rest h s ⊆ rest h (left h s) ∪ rest h (right h s) := by
  rintro x ⟨hx, hn⟩
  by_cases hc : x < (cutAt h s).c
  · refine .inl ⟨⟨hx.1, hc⟩, fun hh ↦ ?_⟩
    obtain ⟨w, hw⟩ := mem_iUnion.mp hh
    exact hn (mem_iUnion.mpr ⟨false :: w, hw⟩)
  have hd : (cutAt h s).d < x :=
    lt_of_not_ge fun hd ↦ hn (mem_iUnion.mpr ⟨[], le_of_not_gt hc, hd⟩)
  refine .inr ⟨⟨hd, hx.2⟩, fun hh ↦ ?_⟩
  obtain ⟨w, hw⟩ := mem_iUnion.mp hh
  exact hn (mem_iUnion.mpr ⟨true :: w, hw⟩)

private theorem bounds (n : ℕ) (s : Span E) (x : ℝ) (hx : x ∈ rest h s) :
    (¬High s.l x → n * (x - s.l) ≤ s.r - s.l) ∧
    (¬High s.r x → n * (s.r - x) ≤ s.r - s.l) := by
  induction n generalizing s with
  | zero =>
    have hh := sub_nonneg.mpr s.lt.le
    simp [hh]
  | succ n ih =>
    rw [Nat.cast_succ]
    rcases divide h s hx with hl | hr
    · have hw := (cutAt h s).widthL
      have hc : x < (cutAt h s).c := hl.1.2
      refine ⟨fun hn ↦ ?_, fun hn ↦ (hn ((cutAt h s).largeR x ⟨hx.1.1.le, hc.le⟩)).elim⟩
      have ht : n * (x - s.l) ≤ (cutAt h s).c - s.l := (ih (left h s) hl).1 hn
      linarith
    have hw := (cutAt h s).widthR
    have hd : (cutAt h s).d < x := hr.1.1
    refine ⟨fun hn ↦ (hn ((cutAt h s).largeL x ⟨hd.le, hx.1.2.le⟩)).elim, fun hn ↦ ?_⟩
    have ht : n * (s.r - x) ≤ s.r - (cutAt h s).d := (ih (right h s) hr).2 hn
    linarith

theorem away (s : Span E) {x : ℝ} (hx : x ∈ rest h s) :
    High s.l x ∧ High s.r x := by
  constructor
  · by_contra hn
    obtain ⟨n, he⟩ := exists_nat_gt ((s.r - s.l) / (x - s.l))
    exact ((div_lt_iff₀ (sub_pos.mpr hx.1.1)).mp he).not_ge ((bounds h n s x hx).1 hn)
  by_contra hn
  obtain ⟨n, he⟩ := exists_nat_gt ((s.r - s.l) / (s.r - x))
  exact ((div_lt_iff₀ (sub_pos.mpr hx.1.2)).mp he).not_ge ((bounds h n s x hx).2 hn)

/-- Positions left over after removing all gaps, now on the axis. -/
noncomputable def residue (s : Span E) := (pos (E := E)) ⁻¹' rest h s

/-- An endpoint stays out of the closure on the axis, since its
coordinate is zero there and large throughout the surviving set. -/
private theorem excluded (s : Span E) (a : E) (ha : ∀ x ∈ rest h s, High a x)
    (p : Points E) (hp : p ∈ closure (residue h s)) : pos p ≠ a := by
  let K := {q : Points E | 1 / 2 ≤ |z a q.val|}
  have hc : IsClosed K := isClosed_le continuous_const
    ((continuous_z a).comp continuous_subtypeVal).abs
  have hs : residue h s ⊆ K := by
    intro q hq
    have he : z a q.val = wave a (pos q) := by
      have hu : q = atPos E (pos q) (abs_t q.val) := injective_pos _ rfl
      exact (congrArg (fun t : Points E ↦ z a t.val) hu).trans
        (wave_on a (pos q) (abs_t q.val))
    change 1 / 2 ≤ |z a q.val|
    rw [he]
    exact le_of_lt (ha _ hq)
  have hn : 1 / 2 ≤ |z a p.val| := closure_minimal hs hc hp
  intro he
  rw [p.property.1 a ⟨he, level p.property⟩, abs_zero] at hn
  norm_num at hn

theorem strict (s : Span E) (p : Points E) (hp : p ∈ closure (residue h s)) :
    pos p ∈ Ioo s.l s.r := by
  have he : pos p ∈ Icc s.l s.r := closure_minimal
    (show residue h s ⊆ pos ⁻¹' Icc s.l s.r from fun _ hx ↦ Ioo_subset_Icc_self hx.1)
    (isClosed_Icc.preimage (continuous_pos _)) hp
  exact ⟨lt_of_le_of_ne he.1 (Ne.symm
      (excluded h s ⟨_, s.left⟩ (fun _ hx ↦ (away h s hx).1) p hp)),
    lt_of_le_of_ne he.2 (excluded h s ⟨_, s.right⟩ (fun _ hx ↦ (away h s hx).2) p hp)⟩

end Gaps

end Axis

end TopologyByExample.LuzinResolution
