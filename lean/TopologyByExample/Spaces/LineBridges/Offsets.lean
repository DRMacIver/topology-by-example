/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Pattern
public import TopologyByExample.Spaces.LineBridges.Enumeration
public import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic.Linarith

/-!
# Disjoint rational translates with large downward jumps

The marks within each row run through an entire rational coset.
Any family of distinct rational multiples of the square root of
two supplies a valid choice of offsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

variable {I : Type}

/-- Offsets representing distinct cosets of the rational subgroup. -/
def Distinct (u : I → ℝ) := ∀ i j (r : ℚ), u i - u j = r → i = j

/-- Translate the chosen rational sequence by all offsets. -/
def rational {u : I → ℝ} (hu : Distinct u) : Pattern I where
  offset := u
  seq n := Jumps.q n
  dense := Jumps.dense
  inj := by
    rintro ⟨i, n⟩ ⟨j, m⟩ h
    change u i + (Jumps.q n : ℝ) = u j + (Jumps.q m : ℝ) at h
    have he : i = j := by
      apply hu i j (Jumps.q m - Jumps.q n)
      rw [Rat.cast_sub]
      linarith
    subst j
    exact Prod.ext rfl (Jumps.one_one (Rat.cast_injective (add_left_cancel h)))

/-- A bridge pointing down across any two specified coordinates. -/
def JumpsAcross (P : Pattern I) : Prop :=
  ∀ x y : ℝ, ∃ b, x < P.rows.mark b ∧ P.rows.mark (step b) < y

theorem jumps [Nonempty I] {u : I → ℝ} (hu : Distinct u) :
    (rational hu).JumpsAcross := by
  intro x y
  let i := Classical.arbitrary I
  obtain ⟨n, hn, hm⟩ := Jumps.jump (x - u i) (y - u i)
  refine ⟨(i, n), ?_⟩
  rw [Pattern.mark, Pattern.mark]
  change x < u i + (Jumps.q n : ℝ) ∧ u i + (Jumps.q (n + 1) : ℝ) < y
  constructor <;> linarith

theorem irrational_offsets {f : I → ℚ} (hf : Injective f) :
    Distinct (fun i ↦ √2 * (f i : ℝ)) := by
  intro i j r he
  by_contra hn
  apply (irrational_sqrt_two.mul_ratCast (sub_ne_zero.mpr (hf.ne hn))).ne_rat r
  rw [Rat.cast_sub, mul_sub]
  exact he

/-- Square-root-of-two multiples of distinct rational offsets. -/
def scaled {f : I → ℚ} (hf : Injective f) := rational (irrational_offsets hf)

theorem scaled_offset {f : I → ℚ} (hf : Injective f) (i : I) :
    (scaled hf).offset i = √2 * (f i : ℝ) := rfl

end Pattern

end TopologyByExample.LineBridges
