/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Binary

/-!
# Degree bounds for higher diagonals

The explicit primitive on two inputs lowers the output degree by one.
This includes the cases where a contraction would have negative degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {m n i : ℕ} {a : Co (Simplex m)}

theorem Pure.hom_zero (h : Pure 0 a) : Simplex.hom a = 0 := by
  funext x
  exact h (.mk (Simplex.cone x.simplex)) (Nat.succ_ne_zero _)

theorem Pure.hom (h : Pure (n + 1) a) : Pure n (Simplex.hom a) :=
  fun x hx ↦ h (.mk (Simplex.cone x.simplex)) (Nat.succ_ne_succ_iff.mpr hx)

theorem pure_retract (a : Co (Simplex m)) : Pure 0 (Simplex.retract a) := by
  rintro @⟨k, x⟩ hk
  rw [Simplex.retract_apply, ite_eq_right (show k ≠ 0 from hk)]

theorem Pure.retract_zero (h : Pure (n + 1) a) : Simplex.retract a = 0 := by
  funext x
  obtain ⟨k, x, rfl⟩ := x.mk_surjective
  rw [Simplex.retract_apply, h _ (show 0 ≠ n + 1 from Nat.zero_ne_add_one _), ite_self]
  rfl

namespace Op

variable {V : Binary}

theorem degree_primitive (h : V.Degree i) : V.primitive.Degree (i + 1) := by
  suffices ∀ m ⦃X p q⦄ ⦃a b : Co X⦄, Pure p a → Pure q b → ∀ x : X.S, x.dim = m →
      x.dim + (i + 1) ≠ p + q → V.primitive.ev a b x = 0 from
    fun _ _ _ _ _ ha hb x ↦ this _ ha hb x rfl
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro X p q a b ha hb x hm hx
    let f := SSet.yonedaEquiv.symm x.simplex
    have he {k l} {u v : Co (Simplex x.dim)} (hu : Pure k u) (hv : Pure l v)
        (hle : x.dim + i ≠ k + l) : V.residual.ev u v (top x.dim) = 0 := by
      have hz : d (V.primitive.ev u v) (top x.dim) = d (0 : Co (Simplex x.dim)) (top x.dim) := by
        refine d_eq_on _ fun y hy ↦ ih _ ?_ hu hv y rfl ?_
        all_goals rw [top_dim] at hy; omega
      change (V.ev u v + d (V.primitive.ev u v)) (top x.dim) = _
      rw [Pi.add_apply, hz, h hu hv _ hle, map_zero, Pi.zero_apply, add_zero]
    rw [ev_primitive]
    change V.residual.ev (Simplex.hom (pull f a)) (pull f b) (top x.dim) +
      V.residual.ev (Simplex.retract (pull f a)) (Simplex.hom (pull f b)) (top x.dim) = 0
    cases p with
    | zero =>
      rw [(ha.pull f).hom_zero, map_zero, LinearMap.zero_apply, Pi.zero_apply, zero_add]
      cases q with
      | zero => rw [(hb.pull f).hom_zero, map_zero, Pi.zero_apply]
      | succ q => exact he (pure_retract _) (hb.pull f).hom (by omega)
    | succ p =>
      rw [(ha.pull f).retract_zero, map_zero, LinearMap.zero_apply, Pi.zero_apply, add_zero]
      exact he (ha.pull f).hom (hb.pull f) (by omega)

theorem degree_diagonal (h : V.Degree 0) (i : ℕ) : (V.diagonal i).Degree i := by
  induction i with
  | zero => exact h
  | succ i ih => exact degree_primitive (degree_symm _ ih)

end Op

end TopologyByExample.CellLike
