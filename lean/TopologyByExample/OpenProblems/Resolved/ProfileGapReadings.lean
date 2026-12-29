/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileGapJumps
import Mathlib.Tactic

/-!
# Coordinates for the marked jumps and isolated terms

Integer-valued tests on the generating space detect individual marked
jumps and isolated sequence terms. All the low terms at a fixed ordinal
can be detected simultaneously using a single discrete target.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FreeMoscow

@[expose] public noncomputable section


open scoped _root_.OnePoint

/-- An isolated term of one of the convergent sequences. -/
abbrev Term := Label × ℕ

/-- Integer coefficients, written multiplicatively. -/
abbrev Z := Multiplicative ℤ

/-- The coefficient for a single occurrence. -/
def unitZ : Z := .ofAdd 1

theorem unit_ne : unitZ ≠ 1 := by
  intro h
  exact one_ne_zero (congrArg Multiplicative.toAdd h : (1 : ℤ) = 0)

/-- The indicator of the lower side of a marked jump. -/
def cut (p : OmegaOne) (x : X) : Z := if x.1 < up p then unitZ else 1

theorem continuous_cut (p : OmegaOne) : Continuous (cut p) := by
  refine Continuous.if (fun x hx ↦ ?_) continuous_const continuous_const
  have h : IsClopen {x : X | x.1 < up p} := (clopen p).preimage continuous_fst
  rw [h.frontier_eq] at hx
  exact hx.elim

/-- Prescribe coefficients on the terms and use the identity on all limits. -/
def pulse {Y : Type} [One Y] (d : Term → Y) (x : X) : Y :=
  x.2.2.elim 1 fun n ↦ d (x.2.1, n)

theorem continuous_pulse {Y : Type} [One Y] [TopologicalSpace Y] (d : Term → Y)
    (h : ∀ l : Label, ∀ᶠ n in atTop, d (l, n) = 1) : Continuous (pulse d) := by
  have hc (l : Label) : Continuous fun t : OnePoint ℕ ↦ t.elim 1 (fun n ↦ d (l, n)) := by
    apply (OnePoint.continuous_iff_from_nat _).mpr
    exact tendsto_const_nhds.congr' ((h l).mono fun _ he ↦ he.symm)
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  have hl : ∀ᶠ y in 𝓝 x, y.2.1 = x.2.1 :=
    continuous_snd.fst.continuousAt (isOpen_discrete {x.2.1} |>.mem_nhds rfl)
  refine ((hc x.2.1).comp continuous_snd.snd).continuousAt.congr ?_
  filter_upwards [hl] with y hy
  simp only [pulse, comp_apply, hy]

open Classical in
/-- The indicator of a single term. -/
def mark (a : Term) := pulse (fun b ↦ if b = a then unitZ else 1)

theorem continuous_mark (a : Term) : Continuous (mark a) := by
  apply continuous_pulse
  intro l
  filter_upwards [eventually_gt_atTop a.2] with n hn
  exact ite_eq_right fun he ↦ hn.ne (congrArg Prod.snd he).symm

open Classical in
/-- All indicators of terms below the thresholds at one ordinal. -/
def lows (p : OmegaOne) (a : Term) : Term → Z :=
  fun b ↦ if a.2 < a.1.f p ∧ a = b then unitZ else 1

theorem continuous_lows (p : OmegaOne) (t : TopologicalSpace (Term → Z)) :
    Continuous[_, t] (pulse (lows p)) := by
  refine @continuous_pulse _ _ t _ ?_
  intro l
  filter_upwards [eventually_ge_atTop (l.f p)] with n hn
  funext b
  exact ite_eq_right (fun h ↦ hn.not_gt h.1)

theorem low_eval (p : OmegaOne) (a : Term) (ha : a.2 < a.1.f p) (x : X) :
    pulse (lows p) x a = mark a x := by
  classical
  obtain ⟨k, l, i⟩ := x
  induction i using OnePoint.rec with
  | infty => rfl
  | coe n =>
    change (if n < l.f p ∧ (l, n) = a then unitZ else 1) =
      if (l, n) = a then unitZ else 1
    by_cases he : (l, n) = a
    · subst a
      simp [show n < l.f p from ha]
    simp [he]

end

end TopologyByExample.OpenProblems.Resolved.FreeMoscow
