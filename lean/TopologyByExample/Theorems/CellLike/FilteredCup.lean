/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BlockFactor
public import TopologyByExample.Theorems.CellLike.Cross
public import TopologyByExample.Theorems.CellLike.Filtration

/-!
# Multiplicativity of filtration over the base

If a simplex factors through m dimensions of the base, the two parts
of each Alexander–Whitney term factor through dimensions summing to m.
The same argument for the identity projection gives the normalized
product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B X : SSet.{0}} {p q n : ℕ} {f : X ⟶ B} {a b : Co X}

theorem W.on_cup (h : W f p a) (h' : W f q b) : W f (p + q) (cup a b) := by
  refine W.mk fun n x hx ↦ ?_
  obtain ⟨m, hm, g, y, he⟩ := (skeleton_iff _).mp hx
  rw [cup_mk]
  refine Finset.sum_eq_zero fun i _ ↦ ?_
  let j := (g.toOrderHom i).val
  have hj : j ≤ m := Nat.le_of_lt_succ (g.toOrderHom i).isLt
  by_cases hji : j < p
  · obtain ⟨r, hr⟩ := slice_factor g y (show 0 + i.val ≤ n by omega)
      (show 0 + j ≤ m by omega) (Nat.zero_le _)
      (by simp only [zero_add]; exact le_rfl)
    rw [seam]
    apply mul_eq_zero_of_left
    apply h.factor _ hji r (slice y 0 j _)
    rw [← slice_map, he, hr]
  · obtain ⟨r, hr⟩ := slice_factor g y (show i.val + (n - i.val) ≤ n by omega)
      (show j + (m - j) ≤ m by omega) le_rfl (by
        rw [Nat.add_sub_of_le hj]
        exact Nat.le_of_lt_succ (g.toOrderHom _).isLt)
    rw [seam]
    apply mul_eq_zero_of_right
    apply h'.factor _ (show m - j < q by omega) r (slice y j (m - j) _)
    rw [← slice_map, he, hr]

theorem Nrm.on_part (h : Nrm a) (n : ℕ) : Nrm (part n a) := by
  intro x hx
  rw [part_apply, h x hx, ite_self]

theorem Nrm.on_cup (ha : Nrm a) (hb : Nrm b) : Nrm (cup a b) := by
  rintro @⟨n, x⟩ hx
  rw [cup_mk]
  refine Finset.sum_eq_zero fun i _ ↦ ?_
  have h := (weight_id (pure_part i.val _) (ha.on_part _)).on_cup
    (weight_id (pure_part (n - i.val) _) (hb.on_part _))
  have he : i.val + (n - i.val) = n := by omega
  have hz := (h.normal ((pure_part _ a).on_cup (pure_part _ b))) (.mk x) hx
  rw [(pure_part _ a).cup_mk (pure_part _ b) _ he, part_mk, part_mk] at hz
  exact hz

theorem Nrm.on_cross {Y : SSet.{0}} {c : Co Y} (ha : Nrm a) (hc : Nrm c) :
    Nrm (cross a c) :=
  (ha.pull _).on_cup (hc.pull _)

end TopologyByExample.CellLike
