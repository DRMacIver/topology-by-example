/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.OrbitAction

/-!
# Reading normal quotient chains on lifts

Finite orbit sets identify chains with invariant coefficient
functions. Translation on chains becomes inverse translation
of the argument. Divisibility can be checked at each lift.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G S : Type} [Group G] [MulAction G S]

theorem read_sample [IsCancelSMul G S] (x : S) (z : Ch S) :
    atCell G x (descend G z) = aug _ (sample G x z) := coeff_sample G z x

theorem push_coeff (g : G) (x : S) (z : Ch S) : push (g • ·) z x = z (g⁻¹ • x) := by
  classical
  induction z using chain_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | term s k =>
    simp only [map_smul, Finsupp.smul_apply, push_atom, atom_apply, smul_eq_iff_eq_inv_smul]

theorem sample_translate [IsCancelSMul G S] (x : S) (z : Ch S) (g : G) :
    sample G x z g = push (g⁻¹ • ·) z x := by rw [push_coeff, inv_inv, sample_apply]

theorem of_invariant [Finite (Orbits G S)] (f : S → ℤ)
    (h : ∀ (g : G) x, f (g • x) = f x) :
    ∃ z : Base G S, ∀ x, atCell G x z = f x := by
  refine ⟨Finsupp.equivFunOnFinite.symm (fun i : Orbits G S ↦ f i.out), fun x ↦ ?_⟩
  change f (orbitOf G x).out = _
  obtain ⟨g, hg⟩ := (orbitOf_eq G (orbitOf G x).out x).mp (Quotient.out_eq _)
  rw [← hg, h]

theorem divide (m : ℤ) (z : Base G S)
    (h : ∀ x, reduce ℤ m (atCell G x z) = 0) :
    ∃ y, m • y = z := by
  let y := z.mapRange (· / m) (Int.zero_ediv _)
  refine ⟨y, ?_⟩
  apply Finsupp.ext
  intro i
  obtain ⟨x, rfl⟩ := orbitOf_surjective G i
  obtain ⟨a, ha⟩ := (reduce_zero _ _).mp (h x)
  exact Int.mul_ediv_cancel' ⟨a, ha.symm⟩

variable (K : Subgroup G) [K.Normal]

theorem read_move (g : G) (x : S) (z : Base K S) :
    atCell K (g • x) (orbitRep K S g z) = atCell K x z := by
  classical
  have hi (x y : S) : orbitOf K (g • y) = orbitOf K (g • x) ↔ orbitOf K y = orbitOf K x := by
    constructor
    · intro h
      have e := congrArg (perm K g⁻¹) h
      change orbitOf K (g⁻¹ • g • y) = orbitOf K (g⁻¹ • g • x) at e
      simpa only [inv_smul_smul] using e
    intro h
    exact congrArg (perm K g) h
  obtain ⟨a, rfl⟩ := descend_surjective K z
  rw [orbitRep_descend]
  induction a using chain_induction with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | term s k =>
    simp only [map_smul, push_atom, descend]
    change k • atom (orbitOf K (g • s)) (orbitOf K (g • x)) =
      k • atom (orbitOf K s) (orbitOf K x)
    simp only [atom_apply, hi]

theorem read_act (g : G) (x : S) (z : Base K S) :
    atCell K x (orbitRep K S g z) = atCell K (g⁻¹ • x) z := by
  rw [← read_move K g (g⁻¹ • x), smul_inv_smul]

end TopologyByExample.TriangleGroups.Dual.Twisted
