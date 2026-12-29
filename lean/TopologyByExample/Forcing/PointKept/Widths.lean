/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Narrow

/-!
# Narrow bounds for lists of strings and fixed points

The tree forcing needs the bounds before any trees or cuts are defined. The counting
arguments in `Lists` and `Cuts` show which sets they bound.

This file was written by Claude (Anthropic's AI model) and reorganised by Codex (OpenAI's
AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PointKept

open MeasuredQSet CreatureQSet Filter

variable {e m : ℕ}

/-- The largest width which is narrow at `m` with the exponent `e`. -/
def maxWidth (e m : ℕ) : ℕ := 2 ^ Nat.findGreatest (fun L ↦ L ^ (e + 1) ≤ Num.k m ^ e) (Num.k m)

/-- The largest width is an upper bound. -/
theorem le_maxWidth {w : ℕ} (h : NarrowAt e m w) : w ≤ maxWidth e m := by
  obtain ⟨L, h1, h2⟩ := h
  refine h1.trans (Nat.pow_le_pow_right two_pos (Nat.le_findGreatest ?_ h2))
  by_contra hc
  have h3 : Num.k m ^ (e + 1) < L ^ (e + 1) := Nat.pow_lt_pow_left (not_le.mp hc) (by omega)
  have h4 : Num.k m ^ e ≤ Num.k m ^ (e + 1) := Nat.pow_le_pow_right (Num.k_pos m) (Nat.le_succ e)
  omega

/-- The largest widths are narrow. -/
theorem narrow_maxWidth (e : ℕ) : Narrow (maxWidth e) := by
  refine ⟨e, .of_forall fun m ↦ ⟨_, le_rfl, ?_⟩⟩
  exact Nat.findGreatest_spec (P := fun L ↦ L ^ (e + 1) ≤ Num.k m ^ e) (Nat.zero_le _) (by simp)

/-- The largest of the first values of a function. -/
def upTo (w : ℕ → ℕ) (i : ℕ) : ℕ := (Finset.range (i + 1)).sup w

/-- The first values are at most the largest one. -/
theorem le_upTo {w : ℕ → ℕ} {i j : ℕ} (h : j ≤ i) : w j ≤ upTo w i :=
  Finset.le_sup (f := w) (Finset.mem_range.mpr (by omega))

/-- **The largest of the first values of a narrow width is narrow.** -/
theorem narrow_upTo {w : ℕ → ℕ} (h : Narrow w) : Narrow (upTo w) := by
  obtain ⟨e, he⟩ := h
  obtain ⟨m, hm⟩ := eventually_atTop.mp he
  have h1 : Narrow fun i ↦ maxWidth e i + upTo w m := by
    refine (narrow_maxWidth e).add ((narrow_two_pow 1).mono ?_)
    filter_upwards [eventually_ge_atTop (upTo w m)] with i hi
    exact hi.trans ((by rw [pow_one]; omega : i ≤ (i + 2) ^ 1).trans Nat.lt_two_pow_self.le)
  refine h1.mono (.of_forall fun i ↦ Finset.sup_le fun j hj ↦ ?_)
  have hj := Finset.mem_range.mp hj
  rcases le_total j m with hjm | hjm
  · exact (le_upTo hjm).trans (Nat.le_add_left _ _)
  · refine le_trans (le_maxWidth ?_) (Nat.le_add_right _ _)
    obtain ⟨L, h1, h2⟩ := hm j hjm
    refine ⟨L, h1, h2.trans (Nat.pow_le_pow_left ?_ e)⟩
    have := Num.P_mono (show j ≤ i by omega)
    exact (Nat.pow_le_pow_iff_right one_lt_two).mp this

variable {w : ℕ → ℕ}

/-- A bound for the number of heavy strings. -/
def heavyWidth (w : ℕ → ℕ) (i : ℕ) : ℕ := (i + 2) * nodes i * upTo w i * 2 ^ (Num.k i).sqrt

/-- The bound is narrow. -/
theorem narrow_heavyWidth (h : Narrow w) : Narrow (heavyWidth w) := (narrow_upTo h).large_measure

/-- A bound for the number of fixed points. -/
def fixedWidth (w fx : ℕ → ℕ) (i : ℕ) : ℕ :=
  (i + 1) * (nodes i * ((heavyWidth w i + 1) ^ (i + 1) * fx i))

/-- The bound is narrow. -/
theorem narrow_fixedWidth {fx : ℕ → ℕ} (hw : Narrow w) (hf : Narrow fx) :
    Narrow (fixedWidth w fx) := by
  have h2 : Narrow fun i ↦ heavyWidth w i + 1 := ((narrow_heavyWidth hw).add
    (narrow_two_pow 0)).mono (.of_forall fun i ↦ Nat.add_le_add_left (Nat.one_le_two_pow) _)
  refine narrow_succ.mul (narrow_nodes.mul (((h2.pow 1).mono (.of_forall fun i ↦ ?_)).mul hf))
  exact Nat.pow_le_pow_right (Nat.succ_pos _) (by rw [pow_one]; omega)

end TopologyByExample.Forcing.PointKept
