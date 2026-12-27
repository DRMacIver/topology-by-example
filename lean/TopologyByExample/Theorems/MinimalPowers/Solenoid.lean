/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Separate

/-!
# The universal solenoid as the character group of the discrete rationals

We use the topology of pointwise convergence. Rational rescaling provides all the
coordinates of a closed copy of this group inside a countable product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

/-- The homomorphisms from the additive rationals to the circle. -/
def solenoid : Subgroup (ℚ → Circle) where
  carrier := {f | ∀ a b, f (a + b) = f a * f b}
  one_mem' := by intro a b; exact (one_mul _).symm
  mul_mem' := by
    intro f g hf hg a b
    simp only [mem_ofPred] at hf hg
    simp only [Pi.mul_apply, hf, hg]
    exact mul_mul_mul_comm _ _ _ _
  inv_mem' := by
    intro f hf a b
    simp only [mem_ofPred] at hf
    simp only [Pi.inv_apply, hf, mul_inv]

instance : CompactSpace solenoid := by
  refine isCompact_iff_compactSpace.mp (show IsCompact (solenoid : Set (ℚ → Circle)) from ?_)
  apply IsClosed.isCompact
  have he : (solenoid : Set (ℚ → Circle)) =
      ⋂ a : ℚ, ⋂ b : ℚ, {v | v (a + b) = v a * v b} := by
    ext f
    simp only [mem_iInter, mem_ofPred]
    rfl
  rw [he]
  exact isClosed_iInter fun a ↦ isClosed_iInter fun b ↦
    isClosed_eq (continuous_apply _) ((continuous_apply a).mul (continuous_apply b))

/-- Evaluation of a character at one rational. -/
def atRat (q : ℚ) : ContinuousMonoidHom solenoid Circle :=
  ⟨(Pi.evalMonoidHom _ q).comp solenoid.subtype, (continuous_apply q).comp continuous_subtypeVal⟩

theorem solenoid_ext {z w : solenoid} (h : ∀ q, atRat q z = atRat q w) : z = w :=
  Subtype.ext (funext h)

/-- A rational character in additive notation. -/
def asAngle (z : solenoid) : ℚ →+ Angles :=
  AddMonoidHom.mk' (fun q ↦ Additive.ofMul (z.val q)) (fun a b ↦
    congrArg Additive.ofMul (z.property a b))

theorem torsion_free {z : solenoid} {n : ℕ} (hn : n ≠ 0) (h : z ^ n = 1) : z = 1 := by
  apply solenoid_ext
  intro q
  let r := q / n
  have hr : n • r = q := by
    rw [nsmul_eq_mul]
    exact mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr hn)
  have he := congrArg (atRat r) h
  rw [map_pow, map_one] at he
  change asAngle z q = 0
  rw [← hr, map_nsmul]
  exact he

theorem solenoid_nontrivial : ∃ z : solenoid, atRat 1 z ≠ 1 := by
  obtain ⟨w, _, hw⟩ := nonzero_root Nat.prime_two
  obtain ⟨g, hg⟩ := rational_root Nat.prime_two (one_ne_zero : (1 : ℚ) ≠ 0) w
  let f := (roots 2).subtype.comp g
  let z : solenoid := ⟨fun q ↦ (f q).toMul, fun a b ↦ congrArg Additive.toMul (map_add f a b)⟩
  refine ⟨z, fun h ↦ hw (Subtype.ext ?_)⟩
  rw [← hg]
  exact h

end TopologyByExample.MinimalPowers
