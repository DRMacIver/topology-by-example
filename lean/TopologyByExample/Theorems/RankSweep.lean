/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RankStep
import all TopologyByExample.Theorems.LabelCover

/-!
# Sweeping a level of bounded rank labellings

Switch the positions at distinct times tending to zero. At the precise
switching time retain a label if it agrees with the target. This preserves
the tests defining the chart and keeps the preimage of every test open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.RankLabels

open LabelCover (cut cut_pos cut_lt_one eventually_cut_lt)

variable {G : Type} {S : Set (Total G)}

private theorem cut_anti : StrictAnti cut :=
  fun _ _ h ↦ one_div_lt_one_div_of_lt (by positivity) (add_lt_add_left (Nat.cast_lt.mpr h) _)

open Classical in
private def switch (b x : Word G) (t : ℝ) : Word G := fun i ↦
  if t < cut i then b i else if cut i < t then x i else if x i = b i then b i else none

open Classical in
private theorem switch_valid {b x : Word G} {m : ℕ}
    (hv : Valid b m ∧ ∀ k : ℕ,
      Valid (fun i ↦ if i < k then b i else x i) m ∧
      Valid (fun i ↦ if i < k then b i else if i = k then
        (if x i = b i then b i else none) else x i) m)
    (t : I) : Valid (switch b x t.val) m := by
  rcases t.property.1.eq_or_lt with ht | ht
  · convert hv.1 using 1
    funext i
    simp [switch, ← ht, cut_pos]
  have he : ∃ i, cut i ≤ t.val := (eventually_cut_lt ht).exists.imp fun _ h ↦ h.le
  let k := Nat.find he
  have hk : cut k ≤ t.val := Nat.find_spec he
  have above (i : ℕ) (hi : i < k) : t.val < cut i := lt_of_not_ge (Nat.find_min he hi)
  rcases hk.eq_or_lt with h | h
  · convert (hv.2 k).2 using 1
    funext i
    rcases lt_trichotomy i k with hi | hi | hi
    · simp [switch, hi, above i hi]
    · simp [switch, hi, h]
    · have h' := (cut_anti hi).trans_le hk
      simp [switch, h', not_lt.mpr h'.le, not_lt.mpr hi.le, ne_of_gt hi]
  · convert (hv.2 k).1 using 1
    funext i
    rcases lt_or_ge i k with hi | hi
    · simp [switch, hi, above i hi]
    · have h' := (cut_anti.antitone hi).trans_lt h
      simp [switch, h', not_lt.mpr h'.le, not_lt.mpr hi]

private theorem switch_test (b x : Word G) (t : ℝ) (i : ℕ) (g : G) :
    switch b x t i = some g ↔
      (t < cut i ∧ b i = some g) ∨ (cut i < t ∧ x i = some g) ∨
        (b i = some g ∧ x i = some g) := by
  rcases lt_trichotomy t (cut i) with ht | ht | ht
  · simpa [switch, ht, not_lt.mpr ht.le] using
      (show b i = some g → x i = some g → b i = some g from fun hb _ ↦ hb)
  · by_cases h : x i = b i
    · simp [switch, ht, h]
    · simpa [switch, ht, h] using
        (show b i = some g → x i ≠ some g from fun hb hx ↦ h (hx.trans hb.symm))
  · simp [switch, ht, not_lt.mpr ht.le]

private theorem continuous_switch (b : Word G)
    (hv : ∀ p : I × S, switch b p.2.val.val p.1.val ∈ E G) :
    Continuous (fun p : I × S ↦ (⟨switch b p.2.val.val p.1.val, hv p⟩ : Total G)) := by
  apply (continuous_generateFrom_iff (b := {U | ∃ n a, U = slice n a})).mpr
  rintro _ ⟨i, g, rfl⟩
  change IsOpen {p : I × S | switch b p.2.val.val p.1.val i = some g}
  have ht : Continuous (fun p : I × S ↦ p.1.val) := continuous_subtypeVal.comp continuous_fst
  have hb : IsOpen {_p : I × S | b i = some g} := by
    by_cases h : b i = some g <;> simp [h]
  have hx := (open_slice i g).preimage (continuous_subtypeVal.comp
    (continuous_snd : Continuous (Prod.snd : I × S → S)))
  have h₁ := isOpen_lt ht (continuous_const (y := cut i))
  have h₂ := isOpen_lt (continuous_const (y := cut i)) ht
  convert (h₁.inter hb).union ((h₂.inter hx).union (hb.inter hx)) using 1
  ext p
  exact switch_test _ _ _ _ _

private theorem sweep_from {T : Finset ℕ} {a : ℕ → G} (h : S ⊆ chart T a)
    (b : Word G) (hb : ∀ i ∈ T, b i = some (a i)) (he : b ∈ E G)
    (hv : ∀ p : I × S, switch b p.2.val.val p.1.val ∈ E G) :
    (ContinuousMap.inclusion h).Nullhomotopic := by
  let f : I × S → Total G := fun p ↦ ⟨switch b p.2.val.val p.1.val, hv p⟩
  have hfix (p : I × S) : f p ∈ chart T a := by
    intro i hi
    exact (switch_test _ _ _ _ _).mpr (Or.inr (Or.inr ⟨hb i hi, h p.2.property i hi⟩))
  refine ⟨⟨⟨b, he⟩, hb⟩, ContinuousMap.Homotopic.symm ⟨{
    toFun := fun p ↦ ⟨f p, hfix p⟩
    continuous_toFun := (continuous_switch b hv).subtype_mk hfix
    map_zero_left := ?_
    map_one_left := ?_
  }⟩⟩
  · intro x
    refine Subtype.ext (Subtype.ext (funext fun i ↦ ?_))
    change switch b x.val.val 0 i = b i
    simp [switch, cut_pos]
  · intro x
    refine Subtype.ext (Subtype.ext (funext fun i ↦ ?_))
    change switch b x.val.val 1 i = x.val.val i
    simp [switch, cut_lt_one, not_lt.mpr (cut_lt_one i).le]

/-- Within the level of the first prescribed position, sweep each word to the common
target while preserving every prescribed label. -/
theorem sweep (T : Finset ℕ) (a : ℕ → G) (m : ℕ) (hm : m ∈ T)
    (hmin : ∀ i ∈ T, m ≤ i)
    (h : ∀ x ∈ S, x ∈ chart T a ∧ Valid x.val m) (hne : S.Nonempty) :
    (ContinuousMap.inclusion (show S ⊆ chart T a from fun x hx ↦ (h x hx).1)).Nullhomotopic := by
  obtain ⟨b, hb, hv⟩ := step T a m hm hmin
  obtain ⟨x, hx⟩ := hne
  refine sweep_from _ b hb ⟨m, (hv x (h x hx).1 (h x hx).2).1⟩ ?_
  rintro ⟨t, y⟩
  have hy := h _ y.property
  exact ⟨m, switch_valid (hv _ hy.1 hy.2) t⟩

end TopologyByExample.RankLabels
