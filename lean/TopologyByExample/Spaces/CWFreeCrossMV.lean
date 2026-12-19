/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import Mathlib.RingTheory.Noetherian.Orzech

/-!
# Homology of a union with two independent circle directions

The two axes in the intersection each generate first homology on one side
and map trivially to the other. Surjectivity then suffices by Noetherianity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function CategoryTheory

namespace TopologyByExample.CrossMV

variable {X : Type} [TopologicalSpace X] {U V : Set X} {R : Type} [CommRing R]

/-- Injectivity and surjectivity in consecutive degrees force vanishing on the union. -/
theorem vanish (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (n : ℕ)
    (hinj : Injective (mayerVietorisIn R U V n))
    (hsur : Surjective (mayerVietorisIn R U V (n + 1))) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  suffices h : ∀ z : SingularHomology R X (n + 1), z = 0 from
    ⟨fun x y ↦ (h x).trans (h y).symm⟩
  intro z
  have h0 := (mayerVietoris_exact_left R hu hv hc n
    (mayerVietorisBoundary R hu hv hc n z)).2 ⟨z, rfl⟩
  obtain ⟨w, rfl⟩ := (mayerVietoris_exact_right R hu hv hc n z).1
    (hinj (h0.trans (map_zero _).symm))
  exact (mayerVietoris_exact_mid R hu hv hc (n + 1) w).2 (hsur w)

/-- Connected overlap gives injectivity of the first Mayer–Vietoris map in degree zero. -/
theorem injective_zero (R : Type) [CommRing R] [PathConnectedSpace (U ∩ V : Set X)] :
    Injective (mayerVietorisIn R U V 0) := by
  rw [injective_iff_map_eq_zero]
  intro a ha
  have hfst := congrArg Prod.fst ha
  simp only [mayerVietorisIn_apply, Prod.fst_zero] at hfst
  have haug := congrArg (singularHomologyZeroAug R U) hfst
  rw [singularHomologyZeroAug_naturality, map_zero] at haug
  exact (pathConnectedSingularHomologyZeroEquiv R).injective
    (by simpa [pathConnectedSingularHomologyZeroEquiv_apply] using haug)

/-- Above the homology of the two pieces, the boundary identifies the homology of
the union with that of the intersection shifted up by one. -/
noncomputable def shift (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (n : ℕ)
    [Subsingleton (SingularHomology R U n)] [Subsingleton (SingularHomology R V n)]
    [Subsingleton (SingularHomology R U (n + 1))]
    [Subsingleton (SingularHomology R V (n + 1))] :
    SingularHomology R X (n + 1) ≃ₗ[R] SingularHomology R (U ∩ V : Set X) n := by
  refine LinearEquiv.ofBijective (mayerVietorisBoundary R hu hv hc n) ⟨?_, ?_⟩
  · rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨p, rfl⟩ := (mayerVietoris_exact_right R hu hv hc n x).mp hx
    rw [Subsingleton.elim p 0, map_zero]
  · exact fun x ↦ (mayerVietoris_exact_left R hu hv hc n x).mp (Subsingleton.elim _ _)

variable {A : Type} [TopologicalSpace A]

/-- An inclusion split on homology is surjective if both source and target are free
modules of rank one over a Noetherian ring. -/
theorem axis_surjective [IsNoetherianRing R] (i : C(A, U)) (p : C(U, A))
    (hi : p.comp i = ContinuousMap.id A)
    (ea : SingularHomology R A 1 ≃ₗ[R] R) (eu : SingularHomology R U 1 ≃ₗ[R] R) :
    Surjective (singularHomologyMap R i 1) := by
  have h : ∀ x : SingularHomology R A 1,
      singularHomologyMap R p 1 (singularHomologyMap R i 1 x) = x := by
    intro x
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, hi,
      singularHomologyMap_id, ConcreteCategory.id_apply]
  have : IsNoetherian R (SingularHomology R A 1) := isNoetherian_of_injective
    ea.toLinearMap ea.injective
  have hinj := IsNoetherian.injective_of_surjective_of_injective
    (eu.trans ea.symm).toLinearMap (singularHomologyMap R p 1).hom
    (eu.trans ea.symm).injective (fun x ↦ ⟨_, h x⟩)
  exact fun x ↦ ⟨_, hinj (h (singularHomologyMap R p 1 x))⟩

/-- Two independent circle axes give a bijective first Mayer–Vietoris map. -/
theorem axes [IsNoetherianRing R]
    (i j : C(A, (U ∩ V : Set X))) (p : C(U, A)) (q : C(V, A))
    (hi : p.comp ((mvInclUVToU U V).comp i) = ContinuousMap.id A)
    (hj : q.comp ((mvInclUVToV U V).comp j) = ContinuousMap.id A)
    (hiv : ∀ x, singularHomologyMap R ((mvInclUVToV U V).comp i) 1 x = 0)
    (hju : ∀ x, singularHomologyMap R ((mvInclUVToU U V).comp j) 1 x = 0)
    (ea : SingularHomology R A 1 ≃ₗ[R] R)
    (eu : SingularHomology R U 1 ≃ₗ[R] R)
    (ev : SingularHomology R V 1 ≃ₗ[R] R)
    (ew : SingularHomology R (U ∩ V : Set X) 1 ≃ₗ[R] R × R) :
    Bijective (mayerVietorisIn R U V 1) := by
  have hs : Surjective (mayerVietorisIn R U V 1) := by
    rintro ⟨x, y⟩
    obtain ⟨a, ha⟩ := axis_surjective _ p hi ea eu x
    obtain ⟨b, hb⟩ := axis_surjective _ q hj ea ev (-y)
    refine ⟨singularHomologyMap R i 1 a + singularHomologyMap R j 1 b, ?_⟩
    rw [mayerVietorisIn_apply, map_add, map_add, ← ConcreteCategory.comp_apply,
      ← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
      ← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
      ← singularHomologyMap_comp, ← singularHomologyMap_comp, ← singularHomologyMap_comp,
      ha, hb, hiv, hju, add_zero, zero_add, neg_neg]
  let e := eu.prodCongr ev
  have : IsNoetherian R (SingularHomology R U 1 × SingularHomology R V 1) :=
    isNoetherian_of_injective e.toLinearMap e.injective
  exact ⟨IsNoetherian.injective_of_surjective_of_injective (ew.trans e.symm).toLinearMap
    _ (ew.trans e.symm).injective hs, hs⟩

/-- A map factoring through vanishing first homology induces zero. -/
theorem axis_zero {B D : Type} [TopologicalSpace B] [TopologicalSpace D]
    [Subsingleton (SingularHomology R B 1)] (f : C(A, B)) (g : C(B, D))
    (x : SingularHomology R A 1) : singularHomologyMap R (g.comp f) 1 x = 0 := by
  rw [singularHomologyMap_comp, ConcreteCategory.comp_apply,
    Subsingleton.elim (singularHomologyMap R f 1 x) 0, map_zero]

end TopologyByExample.CrossMV
