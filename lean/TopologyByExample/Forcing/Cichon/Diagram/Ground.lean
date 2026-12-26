/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Null
public import TopologyByExample.Forcing.Cichon.Diagram.NullIdeal
public import TopologyByExample.Forcing.Cichon.Category.Ground

/-!
# The two-element algebra and the null ideal

With truth values in the two-element algebra, an extensional predicate
on Cantor names is small exactly if the corresponding subset of Cantor
space has outer measure zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

open BooleanRelation BooleanCategory Point Preparation.Random
open Filter hiding map_top

private theorem fixed_read (x : ℕ → ℕ) :
    ∀ᶠ w in evaluations Prop, real w (fixedReal x) = x := by
  filter_upwards [eventually_countable_forall.mpr (fun n =>
    eventually_read (fixedReal x n))] with w hw
  exact funext fun n => (hw n _).mp (by
    change w (if x n = x n then ⊤ else ⊥)
    rw [ite_eq_left rfl, map_top]
    trivial)

private theorem constant {a p : Prop} (h : ∀ᶠ w in evaluations Prop, w a ↔ p) : a ↔ p := by
  by_cases hp : p
  · have ht : (⊤ : Prop) ≤ a := by
      apply le_of_eventually
      filter_upwards [h] with _ hw using fun _ => hw.mpr hp
    exact iff_of_true (ht trivial) hp
  · have hb : a ≤ (⊥ : Prop) := by
      apply le_of_eventually
      filter_upwards [h] with _ hw using fun ha => (hp (hw.mp ha)).elim
    exact iff_of_false (fun ha => hb ha) hp

theorem fixed_bitsEq (x y : ℕ → ℕ) :
    bitsEq (fixedReal x) (fixedReal y) ↔ bits x = bits y := by
  apply constant
  filter_upwards [eventually_bitsEq (fixedReal x) (fixedReal y), fixed_read x, fixed_read y]
    with _ h hx hy
  rwa [hx, hy] at h

theorem fixed_nullSet (x y : ℕ → ℕ) :
    nullSet (fixedReal x) (fixedReal y) ↔ bits y ∈ nullRegion x := by
  apply constant
  filter_upwards [eventually_visits (fixedReal x) (fixedReal y), fixed_read x, fixed_read y]
    with _ h hx hy
  rw [hx, hy] at h
  exact h.trans mem_nullRegion.symm

/-- Read a Cantor point as a name over the trivial forcing. -/
def fixedBits (y : Bits) : RealName Prop := fixedReal fun n => (y n).toNat

private theorem bits_fixed (y : Bits) : bits (fun n => (y n).toNat) = y := by
  funext n
  cases h : y n <;> simp [bits, h]

/-- The smallness predicate for any extensional set of names reduces to
the ordinary null ideal on Cantor space. -/
theorem nullValue_prop (M : RealName Prop → Prop) (h : Extensional bitsEq M) :
    bounded (dual (rel 1)) M = ⊤ ↔ μ {y | M (fixedBits y)} = 0 := by
  rw [nullBasis.mix.bounded_eq_top_iff, measure_zero_iff_nullRegion]
  constructor
  · rintro ⟨c, hc⟩
    obtain ⟨x, rfl⟩ := fixed_surjective c
    refine ⟨x, fun y hy => ?_⟩
    simpa only [bits_fixed] using (fixed_nullSet x (fun n => (y n).toNat)).mp
      (hc (fixedBits y) hy)
  · rintro ⟨x, hx⟩
    refine ⟨fixedReal x, fun w => ?_⟩
    obtain ⟨y, rfl⟩ := fixed_surjective w
    have he : bitsEq (fixedReal y) (fixedBits (bits y)) :=
      (fixed_bitsEq _ _).mpr (bits_fixed _).symm
    exact fun hw => (fixed_nullSet x y).mpr (hx (h _ _ ⟨he, hw⟩))

end Cichon

end TopologyByExample.Forcing
