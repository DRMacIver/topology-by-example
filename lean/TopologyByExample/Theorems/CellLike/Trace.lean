/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ChartCup

/-!
# Traces of cochains on fibre charts

A cochain can have the same trace over every vertex without being
closed on the total space. Multiplication by a normalized base cochain
then gives the same leading fibre classes in either order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {p q r : ℕ} {f : E ⟶ B}
  {C : Charts f X} {a : Co B} {b b' : Co E} {c c' : Co X}

/-- Constant vertex restrictions in all the chosen product charts. -/
def Trace (C : Charts f X) (b : Co E) (c : Co X) : Prop :=
  ∀ ⦃p⦄ (x : B.nonDegenerate p) (j : Fin (p + 1)), pull (along j X ≫ C.chart x) b = c

theorem Trace.on_cup (h : Trace C b c) (h' : Trace C b' c') :
    Trace C (cup b b') (cup c c') := by
  intro p x j
  rw [← cup_pull, h, h']

theorem Trace.add (h : Trace C b c) (h' : Trace C b' c') : Trace C (b + b') (c + c') := by
  intro p x j
  rw [map_add, h, h']

theorem Trace.smul (h : Trace C b c) (r : F) : Trace C (r • b) (r • c) := by
  intro p x j
  rw [map_smul, h]

theorem Trace.on_normCo (h : Trace C b c) : Trace C (normCo b) (normCo c) := by
  intro p x j
  rw [← normCo_pull, h]

theorem trace_unit (C : Charts f X) : Trace C (unitCo E) (unitCo X) :=
  fun _ _ _ ↦ pull_unitCo _

theorem Cell.pull_to_simplex (ha : Pure p a) (hn : Nrm a) (x : B _⦋p⦌) :
    pull (SSet.yonedaEquiv.symm x) a = a (.mk x) • Cell.fund p := by
  let g := SSet.yonedaEquiv.symm x
  funext t
  obtain ⟨m, t, rfl⟩ := t.mk_surjective
  rw [Pi.smul_apply, smul_eq_mul]
  by_cases hm : m = p
  · subst m
    by_cases ht : t ∈ (SSet.boundary p).obj _
    · rw [(Cell.rel_fund _).eval _ ht, mul_zero]
      apply hn.pull g
      by_contra he
      have hi := (SSet.stdSimplex.mem_nonDegenerate_iff_strictMono t).mp he
      exact (Cell.nonboundary_iff _).mpr (Finite.injective_iff_surjective.mp hi.injective) ht
    · rw [Cell.eq_top t ht]
      change pull g a (Op.top p) = _ * Cell.fund p (Op.top p)
      rw [Cell.fund_top, mul_one]
      exact pull_top a (.mk x)
  · rw [(ha.pull _) _ hm, Cell.pure_fund _ _ hm, mul_zero]

theorem Charts.pull_base (C : Charts f X) (ha : Pure p a) (hn : Nrm a)
    (x : B.nonDegenerate p) :
    pull (C.chart x) (pull f a) = a (.mk x.val) • pull (fst _ X) (Cell.fund p) := by
  rw [← pull_comp, C.over, pull_comp, Cell.pull_to_simplex ha hn, map_smul]

theorem Cell.swap_cross (p : ℕ) (hc : d c = 0) :
    RelEq (Cell.wall p ⊥) (cup (pull (snd _ X) c) (pull (fst _ X) (fund p)))
      (cross (fund p) c) := by
  apply RelEq.uncancel
  have h : Rel (wall p (⊥ : X.Subcomplex)) (pull (fst _ X) (fund p)) := by
    rw [← cross_unit_right]
    exact (rel_fund p).cross_pair (rel_bot _)
  exact ⟨_, h.cupI_left 1 (pull (snd _ X) c), by
    rw [d_cupI_cycles 0 (by rw [d_pull, hc, map_zero]) (by rw [d_pull, d_fund, map_zero]),
      zero_add]
    rfl⟩

theorem Trace.layer (h : Trace C b c) (ha : Pure p a) (hn : Nrm a)
    (hb : Pure q b) (hc : Pure q c) (hd : d c = 0) :
    Layer C p (cup (pull f a) b) (fun x ↦ a (.mk x.val) • cl c) where
  weight := (weight_pull f ha hn).rel.cup_right b
  chart x := by
    rw [← cup_pull, C.pull_base ha hn, map_smul, LinearMap.smul_apply, Submodule.coe_smul_of_tower,
      map_smul, Cell.cup_right (hb.pull _) hc (h x _)]
    exact (RelEq.fund_cross p hd (H.d_val _) (H.cl_val_eq _).symm).smul _

theorem Trace.layer_left (h : Trace C b c) (ha : Pure p a) (hn : Nrm a)
    (hb : Pure q b) (hc : Pure q c) (hd : d c = 0) :
    Layer C p (cup b (pull f a)) (fun x ↦ a (.mk x.val) • cl c) where
  weight := (weight_pull f ha hn).rel.cup_left b
  chart x := by
    rw [← cup_pull, C.pull_base ha hn, map_smul, Submodule.coe_smul_of_tower,
      map_smul, Cell.cup_left (hb.pull _) hc (h x _)]
    exact ((Cell.swap_cross p hd).trans
      (RelEq.fund_cross p hd (H.d_val _) (H.cl_val_eq _).symm)).smul _

end TopologyByExample.CellLike
