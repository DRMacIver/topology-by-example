/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Cross

/-!
# Evaluation and associativity of homogeneous cup products

For cochains of fixed degrees there is just one term. The right and left
associated triple products therefore agree on cochains themselves.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y : SSet.{0}} {p q r n m : ℕ} {a b c : Co X}

theorem slice_slice (x : X _⦋n⦌) (h : p + q ≤ n) (h' : r + m ≤ q) :
    slice (slice x p q h) r m h' = slice x (p + r) m (by omega) := by
  have he : block r m h' ≫ block p q h = block (p + r) m (by omega) := by
    ext i
    rw [comp_val, block_val, block_val, block_val, add_assoc]
  rw [slice, slice, map_twice, he]
  rfl

theorem Pure.cup_mk_left (ha : Pure p a) (b : Co X) (x : X _⦋n⦌) (e : p + q = n) :
    cup a b (.mk x) =
      a (.mk (slice x 0 p (by omega))) * b (.mk (slice x p q (by omega))) := by
  rw [CellLike.cup_mk, Finset.sum_eq_single ⟨p, by omega⟩]
  · exact seam_eq a b x _ rfl e
  · intro i _ h
    rw [seam, ha _ (show i.val ≠ p from fun hi ↦ h (Fin.ext hi)), zero_mul]
  · simp

theorem Pure.cup_mk_right (a : Co X) (hb : Pure q b) (x : X _⦋n⦌) (e : p + q = n) :
    cup a b (.mk x) =
      a (.mk (slice x 0 p (by omega))) * b (.mk (slice x p q (by omega))) := by
  rw [CellLike.cup_mk, Finset.sum_eq_single ⟨p, by omega⟩]
  · exact seam_eq a b x _ rfl e
  · intro i _ h
    have hi : i.val ≠ p := fun hi ↦ h (Fin.ext hi)
    rw [seam, hb _ (show n - i.val ≠ q by omega), mul_zero]
  · simp

theorem Pure.part_cup (ha : Pure p a) (b : Co X) (q : ℕ) :
    part (p + q) (cup a b) = cup a (part q b) := by
  funext z
  obtain ⟨n, x, rfl⟩ := z.mk_surjective
  by_cases h : n = p + q
  · subst n
    rw [part_mk, ha.cup_mk_left _ _ rfl, ha.cup_mk (pure_part _ _) _ rfl, part_mk]
  · exact (pure_part _ _ _ h).trans ((ha.on_cup (pure_part _ b)) _ h).symm

theorem Pure.part_cross (ha : Pure p a) (b : Co Y) (q : ℕ) :
    part (p + q) (cross a b) = cross a (part q b) :=
  (ha.pull (fst _ _)).part_cup _ _

theorem Pure.cup_assoc (ha : Pure p a) (hb : Pure q b) (hc : Pure r c) :
    cup (cup a b) c = cup a (cup b c) := by
  funext t
  obtain ⟨n, x, rfl⟩ := t.mk_surjective
  by_cases h : p + q + r = n
  · subst n
    rw [(ha.on_cup hb).cup_mk hc x rfl, ha.cup_mk hb _ rfl,
      ha.cup_mk (hb.on_cup hc) x (add_assoc _ _ _).symm, hb.cup_mk hc _ rfl,
      slice_slice, slice_slice, slice_slice, slice_slice]
    simp only [zero_add, add_zero, mul_assoc]
  · exact ((ha.on_cup hb).on_cup hc _ (Ne.symm h)).trans
      ((ha.on_cup (hb.on_cup hc)) _ (show n ≠ p + (q + r) by omega)).symm

end TopologyByExample.CellLike
