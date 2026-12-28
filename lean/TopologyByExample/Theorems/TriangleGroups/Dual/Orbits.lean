/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Chains
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.Data.ZMod.Basic

/-!
# Coefficients of chains modulo an action

Passing to orbits adds the coefficients over each orbit. Free
actions allow that sum to be computed by translating the cell.
Divisibility can be checked one orbit at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

variable (G : Type) [Group G] {S : Type} [MulAction G S]

/-- The set of orbits. -/
abbrev Orbits (G S : Type) [Group G] [MulAction G S] := Quotient (MulAction.orbitRel G S)

/-- The orbit of a point. -/
def orbitOf (x : S) : Orbits G S := Quotient.mk _ x

theorem orbitOf_surjective : Function.Surjective (orbitOf G (S := S)) :=
  Quotient.mk_surjective

theorem orbitOf_eq (x y : S) : orbitOf G x = orbitOf G y ↔ ∃ g : G, g • y = x :=
  Quotient.eq

/-- Passage from chains on cells to chains on orbits. -/
def descend : Ch S →ₗ[ℤ] Ch (Orbits G S) := push (orbitOf G)

theorem descend_surjective : Function.Surjective (descend G (S := S)) := by
  intro z
  let L := push (fun x : Orbits G S ↦ x.out)
  refine ⟨L z, ?_⟩
  have eq : (descend G).comp L = LinearMap.id := by
    apply on_atoms
    intro x
    dsimp only [L]
    rw [LinearMap.comp_apply, push_atom, descend, push_atom, LinearMap.id_apply]
    exact congrArg atom (Quotient.out_eq x)
  exact DFunLike.congr_fun eq z

/-- Pull a quotient coefficient back upstairs. -/
def coeff (z : Ch S) (x : S) := descend G z (orbitOf G x)

theorem coeff_smul (z : Ch S) (x : S) (g : G) : coeff G z (g • x) = coeff G z x := by
  rw [coeff, coeff, (orbitOf_eq G _ x).mpr ⟨g, rfl⟩]

theorem descend_eq_zero (z : Ch S) : descend G z = 0 ↔ ∀ x, coeff G z x = 0 := by
  refine ⟨fun h x ↦ by rw [coeff, h]; rfl, fun h ↦ ?_⟩
  ext q
  obtain ⟨x, rfl⟩ := orbitOf_surjective G q
  exact h x

theorem descend_divide (z : Ch S) (m : ℕ) (h : ∀ x, (coeff G z x : ZMod m) = 0) :
    ∃ y : Ch S, descend G z = (m : ℤ) • descend G y := by
  let d := (descend G z).mapRange (· / (m : ℤ)) (Int.zero_ediv _)
  obtain ⟨y, hy⟩ := descend_surjective G d
  refine ⟨y, ?_⟩
  rw [hy]
  ext q
  obtain ⟨x, rfl⟩ := orbitOf_surjective G q
  exact (Int.mul_ediv_cancel' ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (h x))).symm

theorem finite_orbits (h : ∃ T : Set S, T.Finite ∧ ∀ w, ∃ x ∈ T, ∃ g : G, g • x = w) :
    Finite (Orbits G S) := by
  obtain ⟨T, ht, h⟩ := h
  have := ht.to_subtype
  apply Finite.of_surjective (fun x : T ↦ orbitOf G x.val)
  intro y
  obtain ⟨w, rfl⟩ := orbitOf_surjective G y
  obtain ⟨x, hx, g, rfl⟩ := h w
  exact ⟨⟨x, hx⟩, ((orbitOf_eq G _ _).mpr ⟨g, rfl⟩).symm⟩

theorem lift_invariant [Finite (Orbits G S)] {m : ℕ} (f : S → ZMod m)
    (h : ∀ (g : G) x, f (g • x) = f x) :
    ∃ z : Ch S, ∀ x, (coeff G z x : ZMod m) = f x := by
  choose k hk using fun q : Orbits G S ↦ ZMod.intCast_surjective (f q.out)
  obtain ⟨z, hz⟩ := descend_surjective G (Finsupp.equivFunOnFinite.symm k)
  refine ⟨z, fun x ↦ ?_⟩
  rw [coeff, hz]
  change (k (orbitOf G x) : ZMod m) = _
  rw [hk]
  obtain ⟨g, hg⟩ := (orbitOf_eq G (orbitOf G x).out x).mp (Quotient.out_eq _)
  rw [← hg, h]

end TopologyByExample.TriangleGroups.Dual
