/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Coefficient
public import TopologyByExample.Theorems.MaltsevCompact.K.PencilClass

/-!
# Parametrization of the degree-one recurrence

For a linear polynomial, the positive bundle is a parametrization.
Equivariance of its evaluation maps follows from the character of the
impulse response and the opposite character of the linear coefficient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Pencil

variable (L : Pencil χ E F)

/-- Time-i evaluation on the bundle of positive initial data. -/
def time (i : ℕ) : L.positive.Arrow (E.twist (χ ^ i)) where
  a x := (L.response (i + 1) x).comp (L.B.a x)
  cont := (L.continuous_response _).clm_comp L.B.cont
  maps x v _ := L.response_fixed _ _ _
  equiv g x v h := by
    change L.response (i + 1) (X.act g x) (L.B.a _ (E.V.act g v)) =
      ((χ ^ i) g : ℂ) • E.V.act g (L.response (i + 1) x (L.B.a x v))
    rw [MonoidHom.pow_apply, Circle.coe_pow]
    have e := L.response_equiv g x (L.B.a x v) (i + 1)
    rw [← L.B_equiv g x v (L.pos_source h), map_smul, zpow_add₀ (χ g).coe_ne_zero,
      zpow_one, zpow_natCast, mul_comm, mul_smul] at e
    exact (inv_smul_smul₀ (χ g).coe_ne_zero _).symm.trans
      ((congrArg ((χ g : ℂ)⁻¹ • ·) e).trans (inv_smul_smul₀ (χ g).coe_ne_zero _))

theorem time_zero (x : X) (v : E.V) (h : L.positive.p x v = v) :
    (L.time 0).a x v = v :=
  (L.pos_apply x v (L.pos_source h)).symm.trans h

end Pencil

namespace Poly

variable (T : Poly χ E F) (h : T.Degree 1) {a : Clutch χ E F} (ha : T.Matches a)

theorem solution_iff (x : X) (u : ℕ → E.V) :
    T.Solution x u ↔ (T.pencil h ha).Forward x u := by
  constructor
  · intro hu
    exact ⟨hu.fixed, hu.bounded, fun i ↦
      (T.two_terms h x (fun j ↦ u (i + j))).symm.trans (hu.equation i)⟩
  · intro hu
    exact ⟨hu.fixed, hu.bounded, fun i ↦
      (T.two_terms h x (fun j ↦ u (i + j))).trans (hu.equation i)⟩

/-- Parametrization for degree at most one. -/
def linearParam : T.Param (T.pencil h ha).positive where
  value := (T.pencil h ha).time
  valid x v _ := (T.solution_iff h ha _ _).mpr ((T.pencil h ha).tail_forward x _)
  onto x u hu := by
    have e := (T.solution_iff h ha _ _).mp hu
    exact ⟨u 0, ((T.pencil h ha).pos_fixed _ _).mpr ⟨u, e, rfl⟩,
      (T.pencil h ha).forward_tail e⟩
  inject x v hv e := ((T.pencil h ha).time_zero x v hv).symm.trans (e 0)

/-- Parametrization and Bott formula for a linear polynomial. -/
theorem linear_index (h : T.Degree 1) {a : Clutch χ E F} (ha : T.Matches a) :
    ∃ P, Nonempty (T.Param P) ∧ symbol a = bott χ (k P) :=
  ⟨_, ⟨T.linearParam h ha⟩, (T.pencil h ha).symbol_pencil a
    fun x z v hv ↦ (ha x z v hv).trans (T.two_eval h x z v)⟩

end Poly

end TopologyByExample.MaltsevCompact.K
