/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFlatBase
import Mathlib.RingTheory.Noetherian.Orzech

/-!
# Coinvariants of the cyclic permutation of a three-torus

In degrees one and two the three coordinate projections, onto one or two
circles respectively, give an equivariant isomorphism with three copies of
the integers. The differences generate exactly the kernel of the sum.
The remaining homology groups are cyclic with trivial action.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFlat

section Algebra

variable {M : Type} [AddCommGroup M] [Module ℤ M] (c : M →ₗ[ℤ] M) (hc : ∀ x, c (c (c x)) = x)
include hc

private theorem saturated_one (e : M ≃ₗ[ℤ] ℤ) (x : M) (k : ℤ) (hk : k ≠ 0)
    (h : ∃ y, k • x = c y - y) : ∃ y, x = c y - y := by
  let a := e (c (e.symm 1))
  have mult (y : M) : e (c y) = e y * a := by
    have he : e y • e.symm 1 = y := e.injective (by rw [map_zsmul, e.apply_symm_apply,
      smul_eq_mul, mul_one])
    calc
      e (c y) = e (c (e y • e.symm 1)) := by rw [he]
      _ = e y * a := by rw [map_zsmul, map_zsmul, smul_eq_mul]
  have ha : a = 1 := by
    apply (show Odd 3 from ⟨1, rfl⟩).pow_inj.mp
    have h3 := congrArg e (hc (e.symm 1))
    rw [mult, mult, mult, e.apply_symm_apply, one_mul] at h3
    rw [one_pow, pow_succ, sq]
    exact h3
  obtain ⟨y, hy⟩ := h
  refine ⟨0, e.injective ?_⟩
  have hh := congrArg e hy
  rw [map_zsmul, smul_eq_mul, map_sub, mult, ha, mul_one, sub_self] at hh
  rw [map_zero, sub_zero, map_zero]
  exact (mul_eq_zero.mp hh).resolve_left hk

private theorem saturated_three (e : M ≃ₗ[ℤ] ℤ × ℤ × ℤ)
    (p : M →ₗ[ℤ] ℤ) (j : ℤ → M) (hj : ∀ a, p (j a) = a)
    (h₁ : ∀ a, p (c (j a)) = 0) (h₂ : ∀ a, p (c (c (j a))) = 0)
    (x : M) (k : ℤ) (hk : k ≠ 0) (h : ∃ y, k • x = c y - y) : ∃ y, x = c y - y := by
  let f := p.prod ((p.comp c).prod ((p.comp c).comp c))
  have hf0 (m : M) : f m = (p m, p (c m), p (c (c m))) := rfl
  have hf : Function.Surjective f := by
    rintro ⟨a, b, d⟩
    refine ⟨j a + c (c (j b)) + c (j d), ?_⟩
    simp only [hf0, map_add, hc, hj, h₁, h₂,
      zero_add, add_zero]
  have hi := IsNoetherian.injective_of_surjective_of_injective e.toLinearMap f e.injective hf
  obtain ⟨y, hy⟩ := h
  have sum : p x + p (c x) + p (c (c x)) = 0 := by
    apply (mul_eq_zero.mp (show k * (p x + p (c x) + p (c (c x))) = 0 from ?_)).resolve_left hk
    rw [mul_add, mul_add, ← smul_eq_mul, ← smul_eq_mul, ← smul_eq_mul,
      ← map_zsmul, ← map_zsmul, ← map_zsmul, ← map_zsmul, ← map_zsmul, ← map_zsmul, hy]
    simp only [map_sub, hc]
    omega
  obtain ⟨z, hz⟩ := hf (0, p x, p x + p (c x))
  change (p z, p (c z), p (c (c z))) = _ at hz
  obtain ⟨hz₀, hz₁, hz₂⟩ := Prod.mk.inj hz |>.imp_right Prod.mk.inj
  refine ⟨z, hi ?_⟩
  simp only [hf0, map_sub, hc, hz₀, hz₁, hz₂,
    Prod.mk.injEq]
  omega

end Algebra

open CategoryTheory

/-- The action of cyclic permutation on integral homology of the fibre. -/
def cycleMap (n : ℕ) : SingularHomology ℤ T n ⟶ SingularHomology ℤ T n :=
  singularHomologyMap ℤ cycle.toContinuousMap n

private theorem compose {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (g : C(Y, Z)) (f : C(X, Y)) (n : ℕ) (x : SingularHomology ℤ X n) :
    singularHomologyMap ℤ g n (singularHomologyMap ℤ f n x) =
      singularHomologyMap ℤ (g.comp f) n x := by
  rw [singularHomologyMap_comp]
  rfl

/-- The induced map also has cube the identity. -/
theorem cycleMap_three (n : ℕ) (x : SingularHomology ℤ T n) :
    cycleMap n (cycleMap n (cycleMap n x)) = x := by
  unfold cycleMap
  rw [compose, compose]
  change singularHomologyMap ℤ (ContinuousMap.id T) n x = x
  rw [singularHomologyMap_id]
  rfl

private theorem saturated_low {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ)
    (e : SingularHomology ℤ T n ≃ₗ[ℤ] ℤ × ℤ × ℤ) (d : SingularHomology ℤ X n ≃ₗ[ℤ] ℤ)
    (p : C(T, X)) (j : C(X, T)) (hj : p.comp j = ContinuousMap.id X)
    (hy : Subsingleton (SingularHomology ℤ Y n))
    (u₁ u₂ : C(X, Y)) (v₁ v₂ : C(Y, X))
    (h₁ : (p.comp cycle.toContinuousMap).comp j = v₁.comp u₁)
    (h₂ : ((p.comp cycle.toContinuousMap).comp cycle.toContinuousMap).comp j = v₂.comp u₂)
    (x : SingularHomology ℤ T n) (k : ℤ) (hk : k ≠ 0)
    (h : ∃ y, k • x = cycleMap n y - y) : ∃ y, x = cycleMap n y - y := by
  refine saturated_three (cycleMap n).hom (cycleMap_three n) e
    (d.toLinearMap.comp (singularHomologyMap ℤ p n).hom)
    (fun a ↦ singularHomologyMap ℤ j n (d.symm a)) ?_ ?_ ?_ x k hk h
  · intro a
    change d (singularHomologyMap ℤ p n (singularHomologyMap ℤ j n (d.symm a))) = a
    rw [compose, hj, singularHomologyMap_id]
    exact d.apply_symm_apply a
  · intro a
    change d (singularHomologyMap ℤ p n (cycleMap n
      (singularHomologyMap ℤ j n (d.symm a)))) = 0
    unfold cycleMap
    rw [compose, compose, h₁, ← compose,
      hy.elim (singularHomologyMap ℤ u₁ n (d.symm a)) 0,
      map_zero, map_zero]
  · intro a
    change d (singularHomologyMap ℤ p n (cycleMap n (cycleMap n
      (singularHomologyMap ℤ j n (d.symm a))))) = 0
    unfold cycleMap
    rw [compose, compose, compose, h₂, ← compose,
      hy.elim (singularHomologyMap ℤ u₂ n (d.symm a)) 0,
      map_zero, map_zero]

/-- The subgroup of differences is saturated in each integral homology group. -/
theorem cycle_saturated_int (n : ℕ) (x : SingularHomology ℤ T n) (k : ℤ) (hk : k ≠ 0)
    (h : ∃ y, k • x = cycleMap n y - y) : ∃ y, x = cycleMap n y - y := by
  let e := singularHomologyTorusEquiv ℤ
  match n with
  | 0 =>
    have : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0
    have : PathConnectedSpace Circle :=
      pathConnectedSpace_of_homotopyEquiv circleHomeomorphEuclSphereOne.toHomotopyEquiv
    exact saturated_one (cycleMap 0).hom (cycleMap_three 0)
      (pathConnectedSingularHomologyZeroEquiv ℤ) x k hk h
  | 1 =>
    let p : C(T, Circle) := ⟨Prod.fst, continuous_fst⟩
    let j : C(Circle, T) := ⟨fun a ↦ (a, 1, 1), by fun_prop⟩
    let u : C(Circle, PUnit) := ContinuousMap.const _ PUnit.unit
    let v : C(PUnit, Circle) := ContinuousMap.const _ 1
    let l := (singularHomologyCircleProdSuccEquiv ℤ (Circle × Circle) 0).trans
      ((e.2.1.prodCongr e.1).trans (LinearEquiv.prodAssoc ℤ ℤ ℤ ℤ))
    exact saturated_low 1 l (singularHomologyCircleEquiv ℤ).2.1 p j rfl
      (totallyDisconnected_singularHomology_subsingleton ℤ le_rfl) u u v v rfl rfl x k hk h
  | 2 =>
    let p : C(T, Circle × Circle) := ⟨fun t ↦ (t.1, t.2.1), by fun_prop⟩
    let j : C(Circle × Circle, T) := ⟨fun t ↦ (t.1, t.2, 1), by fun_prop⟩
    let u₁ : C(Circle × Circle, Circle) := ⟨Prod.snd, continuous_snd⟩
    let u₂ : C(Circle × Circle, Circle) := ⟨Prod.fst, continuous_fst⟩
    let v₁ : C(Circle, Circle × Circle) := ⟨fun a ↦ (a, 1), by fun_prop⟩
    let v₂ : C(Circle, Circle × Circle) := ⟨fun a ↦ (1, a), by fun_prop⟩
    let l := (singularHomologyCircleProdSuccEquiv ℤ (Circle × Circle) 1).trans
      (e.2.2.1.prodCongr e.2.1)
    exact saturated_low 2 l e.2.2.1 p j rfl ((singularHomologyCircleEquiv ℤ).2.2 2 le_rfl)
      u₁ u₂ v₁ v₂ rfl rfl x k hk h
  | 3 =>
    have : Subsingleton (SingularHomology ℤ (Circle × Circle) 3) := e.2.2.2 3 le_rfl
    let : Unique (SingularHomology ℤ (Circle × Circle) 3) := ⟨⟨0⟩, fun _ ↦ Subsingleton.elim _ _⟩
    let l := (singularHomologyCircleProdSuccEquiv ℤ (Circle × Circle) 2).trans
      (LinearEquiv.uniqueProd.trans e.2.2.1)
    exact saturated_one (cycleMap 3).hom (cycleMap_three 3) l x k hk h
  | m + 4 =>
    have : Subsingleton (SingularHomology ℤ (Circle × Circle) (m + 4)) := e.2.2.2 _ (by omega)
    have : Subsingleton (SingularHomology ℤ (Circle × Circle) (m + 3)) := e.2.2.2 _ (by omega)
    have : Subsingleton (SingularHomology ℤ T (m + 4)) :=
      (singularHomologyCircleProdSuccEquiv ℤ (Circle × Circle) (m + 3)).toEquiv.subsingleton
    exact ⟨0, Subsingleton.elim _ _⟩

/-- A positive multiple is a cyclic difference only if the original class is one. -/
theorem cycle_saturated (n : ℕ) (x : SingularHomology ℤ T n) (k : ℕ) (hk : k ≠ 0)
    (h : ∃ y, k • x = cycleMap n y - y) : ∃ y, x = cycleMap n y - y := by
  apply cycle_saturated_int n x k (Int.ofNat_ne_zero.mpr hk)
  simpa only [natCast_zsmul] using h

end TopologyByExample.CWFlat
