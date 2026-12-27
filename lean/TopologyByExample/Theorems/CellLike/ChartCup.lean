/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Layer

/-!
# Cup products with the leading base cell

In the relative product with a p-simplex, a nonzero fundamental cochain
on the front of a simplex forces the back into the last vertex. The
reverse product sees the first vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Cell

variable {X : SSet.{0}} {p q n : ℕ}

theorem fund_eval {x : Simplex p _⦋p⦌} (h : fund p (.mk x) ≠ 0) :
    x = (Op.top p).simplex := eq_top x fun he ↦ h ((rel_fund p).eval _ he)

theorem slice_base (x : (Simplex p ⊗ X) _⦋n⦌) (s k : ℕ) (h : s + k ≤ n)
    (i : Fin (k + 1)) : (slice x s k h).1 i = x.1 ⟨s + i.val, by omega⟩ := rfl

theorem at_last (x : (Simplex p ⊗ X) _⦋n⦌) (h : p + q = n)
    (he : fund p (.mk (slice x 0 p (by omega)).1) ≠ 0) :
    slice x p q (by omega) =
      (along (Fin.last p) X).app _ (slice x p q (by omega)).2 := by
  refine Prod.ext ?_ rfl
  apply SSet.stdSimplex.ext
  intro i
  have ht := congrArg (fun z : Simplex p _⦋p⦌ ↦ z (Fin.last p)) (fund_eval he)
  change (slice x 0 p _).1 (Fin.last p) = Fin.last p at ht
  rw [slice_base] at ht
  change (slice x p q _).1 i = Fin.last p
  rw [slice_base]
  refine le_antisymm (Fin.le_last _) (ht.ge.trans ?_)
  apply SSet.stdSimplex.monotone_apply
  exact Fin.mk_le_mk.mpr (by rw [Fin.val_last]; omega)

theorem at_first (x : (Simplex p ⊗ X) _⦋n⦌) (h : q + p = n)
    (he : fund p (.mk (slice x q p (by omega)).1) ≠ 0) :
    slice x 0 q (by omega) =
      (along (0 : Fin (p + 1)) X).app _ (slice x 0 q (by omega)).2 := by
  refine Prod.ext ?_ rfl
  apply SSet.stdSimplex.ext
  intro i
  have ht := congrArg (fun z : Simplex p _⦋p⦌ ↦ z 0) (fund_eval he)
  change (slice x q p _).1 0 = 0 at ht
  rw [slice_base] at ht
  change (slice x 0 q _).1 i = 0
  rw [slice_base]
  refine le_antisymm (le_trans ?_ ht.le) (Fin.zero_le _)
  apply SSet.stdSimplex.monotone_apply
  change Fin (q + 1) at i
  exact Fin.mk_le_mk.mpr (by rw [Fin.val_zero]; omega)

variable {b : Co (Simplex p ⊗ X)} {c : Co X}

theorem cup_right (hb : Pure q b) (hc : Pure q c)
    (he : pull (along (Fin.last p) X) b = c) :
    cup (pull (fst _ _) (fund p)) b = cross (fund p) c := by
  rw [cross_eq]
  have hp := (pure_fund p).pull (fst _ X)
  funext t
  obtain ⟨m, x, rfl⟩ := t.mk_surjective
  by_cases hm : p + q = m
  · rw [hp.cup_mk hb _ hm, hp.cup_mk (hc.pull _) _ hm, ← he]
    by_cases h : fund p (.mk (slice x 0 p (by omega)).1) = 0
    · have hz : pull (fst _ X) (fund p) (.mk (slice x 0 p (by omega))) = 0 := h
      rw [hz, zero_mul, zero_mul]
    · exact congrArg (fun z ↦ _ * b (.mk z)) (at_last x hm h)
  · rw [hp.on_cup hb _ (Ne.symm hm), hp.on_cup (hc.pull _) _ (Ne.symm hm)]

theorem cup_left (hb : Pure q b) (hc : Pure q c)
    (he : pull (along (0 : Fin (p + 1)) X) b = c) :
    cup b (pull (fst _ _) (fund p)) = cup (pull (snd _ _) c) (pull (fst _ _) (fund p)) := by
  have hp := (pure_fund p).pull (fst _ X)
  funext t
  obtain ⟨m, x, rfl⟩ := t.mk_surjective
  by_cases hm : q + p = m
  · rw [hb.cup_mk hp _ hm, (hc.pull _).cup_mk hp _ hm, ← he]
    by_cases h : fund p (.mk (slice x q p (by omega)).1) = 0
    · have hz : pull (fst _ X) (fund p) (.mk (slice x q p (by omega))) = 0 := h
      rw [hz, mul_zero, mul_zero]
    · exact congrArg (fun z ↦ b (.mk z) * _) (at_first x hm h)
  · rw [hb.on_cup hp _ (Ne.symm hm), (hc.pull _).on_cup hp _ (Ne.symm hm)]

end Cell

end TopologyByExample.CellLike
