/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Edges.Edges
import Mathlib.Tactic.FinCases

/-!
# Binary characters of the coloured edges

The value on an edge depends only on its direction. Reversal gives one
period and the squares with edges already treated give three others.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- A period of a function on the corners. -/
def Period (f : Corner → F) (x : Corner) : Prop := ∀ z, f (z + x) = f z

theorem Period.add {f : Corner → F} {x y : Corner} (h : Period f x) (k : Period f y) :
    Period f (x + y) :=
  fun z ↦ by rw [← add_assoc, k, h]

theorem Period.smul {f : Corner → F} {x : Corner} (h : Period f x) (t : F) :
    Period f (t • x) := by
  rcases (show ∀ t : F, t = 0 ∨ t = 1 by decide) t with rfl | rfl
  · rw [show (0 : F) • x = 0 from funext fun _ ↦ zero_mul _]
    exact fun z ↦ congrArg f (add_zero z)
  rw [show (1 : F) • x = x from funext fun _ ↦ one_mul _]
  exact h

theorem basis_sum (x : Corner) : 0 + x 0 • a + x 1 • b + x 2 • c + x 3 • d = x := by
  ext i
  fin_cases i <;> simp [a, b, c, d]

theorem constant_of_periods {f : Corner → F} (ha : Period f a) (hb : Period f b)
    (hc : Period f c) (hd : Period f d) (x : Corner) : f x = f 0 := by
  conv_lhs => rw [← basis_sum x]
  rw [hd.smul, hc.smul, hb.smul, ha.smul]

namespace Edges

variable {H : Type*} [Group H] {s : H → F} (E : Edges H)

/-- Character values agree on every edge in this direction. -/
def Stable (s : H → F) (i : V) : Prop := ∀ x, s (E.step x i) = s (E.step 0 i)

theorem stable_frame {i : V} (hi : i ∈ pivots) : E.Stable s i :=
  fun x ↦ by rw [E.frame _ _ hi, E.frame _ _ hi]

variable (hs : Character s)
include hs

theorem period_self (i : V) : Period (fun x ↦ s (E.step x i)) (label i) := by
  intro x
  have he := hs (E.step x i) (E.step (x + label i) i)
  rw [E.reverse, hs.one] at he
  exact add_left_cancel (he.symm.trans (add_same _).symm)

theorem period_of {i j : V} (h : graph i j) (k : E.Stable s j) :
    Period (fun x ↦ s (E.step x i)) (label j) := by
  intro x
  have he := congrArg s (E.swap x i j h)
  rw [hs, hs, k, k x, add_comm] at he
  exact (add_left_cancel he).symm

theorem stable (i : V) : E.Stable s i := by
  have h₀ := E.stable_frame (s := s) (i := 0) (by decide)
  have h₁ := E.stable_frame (s := s) (i := 1) (by decide)
  have h₅ := E.stable_frame (s := s) (i := 5) (by decide)
  have h₆ := E.stable_frame (s := s) (i := 6) (by decide)
  have A (j : V) (hj : j < 5) :
      Period (fun x ↦ s (E.step x j)) c ∧ Period (fun x ↦ s (E.step x j)) d :=
    ⟨E.period_of hs ((show ∀ j : V, j < 5 → graph j 5 by decide) j hj) h₅,
     E.period_of hs ((show ∀ j : V, j < 5 → graph j 6 by decide) j hj) h₆⟩
  have B (j : V) (hj : 5 ≤ j) :
      Period (fun x ↦ s (E.step x j)) a ∧ Period (fun x ↦ s (E.step x j)) b :=
    ⟨E.period_of hs ((show ∀ j : V, 5 ≤ j → graph j 0 by decide) j hj) h₀,
     E.period_of hs ((show ∀ j : V, 5 ≤ j → graph j 1 by decide) j hj) h₁⟩
  have h₂ : E.Stable s 2 := by
    have h := E.period_of hs (i := 2) (by decide) h₁
    exact constant_of_periods (show Period _ a from
      (show label 2 + label 1 = a by decide) ▸ (E.period_self hs 2).add h)
      h (A _ (by decide)).1 (A _ (by decide)).2
  have h₃ : E.Stable s 3 := by
    obtain ⟨hc, hd⟩ := A 3 (by decide)
    have ha : Period (fun x ↦ s (E.step x 3)) a :=
      (show label 3 + c = a by decide) ▸ (E.period_self hs 3).add hc
    have hb : Period (fun x ↦ s (E.step x 3)) b :=
      (show label 2 + a = b by decide) ▸ (E.period_of hs (i := 3) (by decide) h₂).add ha
    exact constant_of_periods ha hb hc hd
  have h₄ : E.Stable s 4 := by
    obtain ⟨hc, hd⟩ := A 4 (by decide)
    have hb : Period (fun x ↦ s (E.step x 4)) b :=
      (show label 4 + d = b by decide) ▸ (E.period_self hs 4).add hd
    exact constant_of_periods (E.period_of hs (i := 4) (by decide) h₀) hb hc hd
  have h₇ : E.Stable s 7 := by
    obtain ⟨ha, hb⟩ := B 7 (by decide)
    exact constant_of_periods ha hb (E.period_self hs 7) (E.period_of hs (by decide) h₆)
  have h₈ : E.Stable s 8 := by
    obtain ⟨ha, hb⟩ := B 8 (by decide)
    have hd : Period (fun x ↦ s (E.step x 8)) d :=
      (show label 8 + a = d by decide) ▸ (E.period_self hs 8).add ha
    exact constant_of_periods ha hb (E.period_of hs (by decide) h₇) hd
  have h₉ : E.Stable s 9 := by
    obtain ⟨ha, hb⟩ := B 9 (by decide)
    have hc : Period (fun x ↦ s (E.step x 9)) c :=
      (show label 9 + (a + b) = c by decide) ▸ (E.period_self hs 9).add (ha.add hb)
    have hd : Period (fun x ↦ s (E.step x 9)) d :=
      (show label 8 + a = d by decide) ▸ (E.period_of hs (i := 9) (by decide) h₈).add ha
    exact constant_of_periods ha hb hc hd
  have h₁₀ : E.Stable s 10 := by
    obtain ⟨ha, hb⟩ := B 10 (by decide)
    have hc : Period (fun x ↦ s (E.step x 10)) c :=
      (show label 9 + (a + b) = c by decide) ▸
        (E.period_of hs (i := 10) (by decide) h₉).add (ha.add hb)
    have hd : Period (fun x ↦ s (E.step x 10)) d :=
      (show label 10 + a = d by decide) ▸ (E.period_self hs 10).add ha
    exact constant_of_periods ha hb hc hd
  have h₁₁ : E.Stable s 11 := by
    obtain ⟨ha, hb⟩ := B 11 (by decide)
    have hd : Period (fun x ↦ s (E.step x 11)) d :=
      (show label 10 + a = d by decide) ▸ (E.period_of hs (i := 11) (by decide) h₁₀).add ha
    exact constant_of_periods ha hb (E.period_of hs (by decide) h₅) hd
  fin_cases i
  · exact h₀
  · exact h₁
  · exact h₂
  · exact h₃
  · exact h₄
  · exact h₅
  · exact h₆
  · exact h₇
  · exact h₈
  · exact h₉
  · exact h₁₀
  · exact h₁₁

end Edges

end TopologyByExample.PolygonCover
