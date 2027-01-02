/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Cut
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# All joint profiles of finite powers, tree density and α₂

Within α₄ the successful finite powers form a nonempty initial segment.
If α₂ fails the tree condition may have either truth value, independently
of the segment, including the case of all finite powers. If α₂ holds all
the timing rules hold.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TallIdeal
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Timing

open Choice CardinalCharacteristics

variable (e : ℕ ≃ List ℕ)

/-- Even after requiring every finite power, the tree condition remains
independent inside the third gap. The witnesses fail the limit rule
when Q holds and pass it when Q fails. -/
theorem all_finite (h : pseudoIntersectionNumber = 𝔠) (Q : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y),
      Model y ∧ Selects .three y ∧ ¬ Selects .two y ∧
      (∀ n, Static y (· ∉ stage n)) ∧ (Static y (· ∉ nwd e) ↔ Q) ∧
      (Static y (· ∉ limit stage) ↔ ¬Q) := by
  obtain ⟨hl, hi, hs⟩ := limit_stage
  by_cases hq : Q
  · have ht : Tall (limit stage) :=
      (tall_iff hl).mpr fun he ↦ (stage_lt_limit 0).2 he
    obtain ⟨Y, t, y, hy, -, hm⟩ := leastHit h hl ht hs
    have hw (n) := (hm.static_iff hl (law_stage n)).mpr (stage_lt_limit n).2
    have hn := hm.joint.failure
    refine ⟨Y, t, y, hy, static_one.mp (hw 1), fun h₂ ↦ hn (static_of_two hl h₂),
      hw, iff_of_true ?_ hq, iff_of_false hn (not_not.mpr hq)⟩
    exact (hm.static_iff hl (law_nwd e)).mpr fun he ↦
      (nwd_incomparable e 0).2 ((stage_lt_limit 1).1.trans he)
  obtain ⟨Y, t, y, hy, -, hm⟩ :=
    leastHit h (law_nwd e) (tall_nwd e) (stable_nwd e)
  have hw (n) := (hm.static_iff (law_nwd e) (law_stage n)).mpr (nwd_not_below_stage e n)
  have hn := hm.joint.failure
  exact ⟨Y, t, y, hy, static_one.mp (hw 1), fun h₂ ↦ hn (static_of_two (law_nwd e) h₂),
    hw, iff_of_false hn hq,
    iff_of_true ((hm.static_iff (law_nwd e) hl).mpr (nwd_not_below e hl hi)) hq⟩

/-- Exact classification of the joint profiles below α₂ and at or
above α₄. Stage zero tests α₄, stage one tests α₃. -/
theorem profiles (h : pseudoIntersectionNumber = 𝔠) (S : Set ℕ) (Q : Prop) :
    (0 ∈ S ∧ IsLowerSet S) ↔
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Model y ∧ Selects .four y ∧
      ¬ Selects .two y ∧ (∀ n, Static y (· ∉ stage n) ↔ n ∈ S) ∧ (Static y (· ∉ nwd e) ↔ Q) := by
  constructor
  · rintro ⟨h₀, hs⟩
    by_cases he : S = univ
    · subst S
      obtain ⟨Y, t, y, hy, -, hn, ha, hq, -⟩ := all_finite e h Q
      exact ⟨Y, t, y, hy, static_zero.mp (ha 0), hn, fun n ↦ iff_of_true (ha n) (mem_univ _), hq⟩
    have hb : BddAbove S := by
      obtain ⟨n, hn⟩ := nonempty_compl.mpr he
      exact ⟨n, fun i hi ↦ le_of_not_gt fun h ↦ hn (hs h.le hi)⟩
    let n := sSup S
    have hn : n ∈ S := Nat.sSup_mem ⟨0, h₀⟩ hb
    obtain ⟨Y, t, y, hy, h₂, ha, hq⟩ := finite_cut e h n Q
    refine ⟨Y, t, y, hy, static_zero.mp ((ha 0).mpr (Nat.zero_le _)), h₂, fun i ↦ ?_, hq⟩
    rw [ha i]
    exact ⟨fun h ↦ hs h hn, fun h ↦ le_csSup hb h⟩
  rintro ⟨Y, t, y, -, hy, -, hi, -⟩
  exact ⟨(hi 0).mp (static_zero.mpr hy),
    fun _ _ hm hn ↦ (hi _).mp (static_stage_mono hm ((hi _).mpr hn))⟩

end TopologyByExample.Alpha.Timing
