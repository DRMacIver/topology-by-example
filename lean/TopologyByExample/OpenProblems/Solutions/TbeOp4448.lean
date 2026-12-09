/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-!
# Two minimal relating retracts in a six-element poset

The poset has greatest element `t` and four maximal chains, namely `c < y < t`,
`d < y < t`, `c < b < t` and `d < e < t`. Both the singleton `{t}` and the three-point
set `{c, d, y}` are inclusion-minimal among images of relating retractions of the whole
poset. They have different cardinalities.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4448

private inductive Point where
  | c | d | y | b | e | t
  deriving DecidableEq, Fintype

open Point

private def below : Point → Point → Bool
  | _, .t | .c, .y | .d, .y | .c, .b | .d, .e => true
  | x, z => x == z

private instance : PartialOrder Point where
  le x z := below x z = true
  le_refl := by decide
  le_trans := by decide
  le_antisymm := by decide

private instance : DecidableRel (α := Point) (· ≤ ·) := fun x z =>
  inferInstanceAs (Decidable (below x z = true))

private def RelRetr (Y : Set Point) : Prop :=
  ∃ r : Point → Point, Monotone r ∧ (∀ z ∈ Y, r z = z) ∧ (∀ x, r x ∈ Y) ∧
    ∀ x, x ∉ Y → x ≤ r x ∨ r x ≤ x

private def Minimal (Y : Set Point) : Prop :=
  RelRetr Y ∧ ∀ Z ⊆ Y, RelRetr Z → Z = Y

private def fork : Set Point := {x | x = c ∨ x = d ∨ x = y}

private def retractFork : Point → Point
  | .c | .b => .c
  | .d | .e => .d
  | .y | .t => .y

private theorem minimalTop : Minimal {t} := by
  constructor
  · exact ⟨fun _ => t, monotone_const, fun _ hx => hx.symm, fun _ => rfl,
      fun x _ => Or.inl ((by decide : ∀ a : Point, a ≤ t) x)⟩
  · rintro Z hZ ⟨r, _, _, hr, _⟩
    have hrt : r t = t := hZ (hr t)
    exact Set.Subset.antisymm hZ (Set.singleton_subset_iff.mpr (hrt ▸ hr t))

private theorem minimalFork : Minimal fork := by
  constructor
  · refine ⟨retractFork, ?_, ?_, ?_, ?_⟩
    · exact (by decide : ∀ u v : Point, u ≤ v → retractFork u ≤ retractFork v)
    · intro x hx
      rcases hx with rfl | rfl | rfl <;> rfl
    · intro x
      cases x <;> simp [retractFork, fork]
    · intro x _
      exact (by decide : ∀ a : Point, a ≤ retractFork a ∨ retractFork a ≤ a) x
  · rintro Z hZ ⟨r, hmono, hfix, hr, hrel⟩
    have hc : c ∈ Z := by
      have h := hrel b (fun hz => (by decide : ¬ (b = c ∨ b = d ∨ b = y)) (hZ hz))
      have : r b = c := by
        exact (by decide : ∀ z : Point, (z = c ∨ z = d ∨ z = y) →
          (b ≤ z ∨ z ≤ b) → z = c) _ (hZ (hr b)) h
      exact this ▸ hr b
    have hd : d ∈ Z := by
      have h := hrel e (fun hz => (by decide : ¬ (e = c ∨ e = d ∨ e = y)) (hZ hz))
      have : r e = d := by
        exact (by decide : ∀ z : Point, (z = c ∨ z = d ∨ z = y) →
          (e ≤ z ∨ z ≤ e) → z = d) _ (hZ (hr e)) h
      exact this ▸ hr e
    have hct : c ≤ r t := hfix c hc ▸ hmono (show c ≤ t by decide)
    have hdt : d ≤ r t := hfix d hd ▸ hmono (show d ≤ t by decide)
    have hyt : r t = y := by
      exact (by decide : ∀ z : Point, (z = c ∨ z = d ∨ z = y) →
        c ≤ z → d ≤ z → z = y) _ (hZ (hr t)) hct hdt
    apply Set.Subset.antisymm hZ
    rintro x (rfl | rfl | rfl)
    · exact hc
    · exact hd
    · exact hyt ▸ hr t

/-- The six-point poset has nonisomorphic minimal relating retracts of sizes one and three. -/
theorem disproved : ¬ HoustonAndNadlerContinua.WardFinitePosetUniqueMinimalRelatingRetract := by
  intro h
  obtain ⟨f⟩ := h Point inferInstance ⟨t⟩ {t} fork minimalTop minimalFork
  let a : fork := ⟨c, Or.inl rfl⟩
  let b' : fork := ⟨d, Or.inr (Or.inl rfl)⟩
  have hab := f.symm.injective (Subsingleton.elim (f.symm a) (f.symm b'))
  exact (by decide : c ≠ d) (congrArg Subtype.val hab)

end TopologyByExample.OpenProblems.Solutions.TbeOp4448
