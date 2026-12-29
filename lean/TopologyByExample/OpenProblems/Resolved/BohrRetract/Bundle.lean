/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Dual

/-!
# Common kernels of finite tuples

The index of a common kernel and the size of its annihilator are bounded
uniformly in the tuple length when the group has exponent four.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

variable {D : Type} [AddCommGroup D] {n : ℕ}

/-- A tuple tests finitely many characters at once. -/
def bundle (y : Fin n → Dual D) : D →+ (Fin n → UnitAddCircle) where
  toFun x i := y i x
  map_zero' := funext fun _ ↦ map_zero _
  map_add' _ _ := funext fun _ ↦ map_add _ _ _

/-- The common kernel of the tuple. -/
abbrev K (y : Fin n → Dual D) := (bundle y).ker

theorem mem_K {x : D} {y : Fin n → Dual D} : x ∈ K y ↔ ∀ i, y i x = 0 :=
  funext_iff

theorem index_bound (h : ∀ x : D, 4 • x = 0) (y : Fin n → Dual D) :
    (K y).FiniteIndex ∧ (K y).index ≤ Nat.card (Fin n → Fourth) := by
  let f (v : (bundle y).range) (i : Fin n) : Fourth :=
    ⟨v.val i, by
      obtain ⟨x, hx⟩ := v.property
      rw [← hx]
      change 4 • y i x = 0
      rw [← map_nsmul, h, map_zero]⟩
  have hi : Injective f := fun _ _ he ↦ Subtype.ext
    (funext fun i ↦ congrArg Subtype.val (congrFun he i))
  have := Finite.of_injective f hi
  rw [AddSubgroup.finiteIndex_iff, AddSubgroup.index_ker]
  exact ⟨Nat.card_pos.ne', Nat.card_le_card_of_injective f hi⟩

/-- All codes for a character factoring through the tuple. -/
abbrev Code (n : ℕ) := (Fin n → Fourth) → Fourth

theorem annihilator (h : ∀ x : D, 4 • x = 0) (y : Fin n → Dual D) :
    ∃ a : Code n → Dual D, ∀ w : Dual D, K y ≤ w.ker → ∃ i, a i = w := by
  classical
  let f (x : D) (i : Fin n) : Fourth := ⟨y i x, by rw [← map_nsmul, h, map_zero]⟩
  let c (w : Dual D) (t : Fin n → Fourth) : Fourth :=
    ⟨w (invFun f t), by rw [← map_nsmul, h, map_zero]⟩
  let W := {w : Dual D | K y ≤ w.ker}
  have he (w : W) (x : D) : (c w.val (f x)).val = w.val x := by
    have hK : invFun f (f x) - x ∈ K y := by
      refine mem_K.mpr fun i ↦ ?_
      rw [map_sub]
      have he : f (invFun f (f x)) = f x := invFun_eq ⟨x, rfl⟩
      exact sub_eq_zero.mpr (congrArg (fun z : Fourth ↦ z.val) (congrFun he i))
    have hw : w.val (invFun f (f x) - x) = 0 := w.property hK
    rw [map_sub] at hw
    exact sub_eq_zero.mp hw
  have hi : Injective (fun w : W ↦ c w.val) := by
    intro w v hw
    apply Subtype.ext
    ext x
    rw [← he, ← he, show c w.val = c v.val from hw]
  exact ⟨Function.extend (fun w : W ↦ c w.val) Subtype.val (fun _ ↦ 0),
    fun w hw ↦ ⟨c w, hi.extend_apply _ _ ⟨w, hw⟩⟩⟩

end TopologyByExample.OpenProblems.Resolved.BohrRetract
