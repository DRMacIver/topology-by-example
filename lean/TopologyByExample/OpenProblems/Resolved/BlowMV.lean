/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Gluing along a homology sphere

We record consequences of the Mayer–Vietoris sequence for a cover by two open sets when the
homology of the intersection vanishes in most degrees, and compare two covers which share one
of the open sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

variable (R : Type) [CommRing R] {Y : Type} [TopologicalSpace Y] {U V : Set Y}

theorem in_injective_of_subsingleton (n : ℕ)
    [Subsingleton (SingularHomology R (U ∩ V : Set Y) n)] :
    Injective (mayerVietorisIn R U V n) := injective_of_subsingleton _

theorem in_injective_of_connected [PathConnectedSpace (U ∩ V : Set Y)] :
    Injective (mayerVietorisIn R U V 0) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  have hf := congrArg Prod.fst hx
  rw [mayerVietorisIn_apply, Prod.fst_zero] at hf
  have ha := congrArg (singularHomologyZeroAug R U) hf
  simp only [singularHomologyZeroAug_naturality, map_zero] at ha
  apply (pathConnectedSingularHomologyZeroEquiv R).injective
  rw [pathConnectedSingularHomologyZeroEquiv_apply, map_zero, ha]

theorem out_surjective (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (n : ℕ)
    (hn : Injective (mayerVietorisIn R U V n)) :
    Surjective (mayerVietorisOut R U V (n + 1)) := by
  intro z
  apply (mayerVietoris_exact_right R hu hv hc n z).mp
  apply hn
  rw [map_zero]
  exact (mayerVietoris_exact_left R hu hv hc n _).mpr ⟨z, rfl⟩

theorem out_injective (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (n : ℕ)
    [Subsingleton (SingularHomology R (U ∩ V : Set Y) n)] :
    Injective (mayerVietorisOut R U V n) := by
  rw [injective_iff_map_eq_zero]
  intro z hz
  obtain ⟨x, hx⟩ := (mayerVietoris_exact_mid R hu hv hc n z).mp hz
  rw [Subsingleton.elim x 0, map_zero] at hx
  exact hx.symm

/-- Away from the degrees of the intersection the homology is a direct sum. -/
noncomputable def outEquiv (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (n : ℕ)
    (hn : Injective (mayerVietorisIn R U V n))
    [Subsingleton (SingularHomology R (U ∩ V : Set Y) (n + 1))] :
    (SingularHomology R U (n + 1) × SingularHomology R V (n + 1)) ≃ₗ[R]
      SingularHomology R Y (n + 1) :=
  LinearEquiv.ofBijective (mayerVietorisOut R U V (n + 1))
    ⟨out_injective R hu hv hc (n + 1), out_surjective R hu hv hc n hn⟩

/-- The map from the intersection to the second set. -/
@[expose] noncomputable def cross (U V : Set Y) (n : ℕ) :
    SingularHomology R (U ∩ V : Set Y) n →ₗ[R] SingularHomology R V n :=
  (singularHomologyMap R (mvInclUVToV U V) n).hom

theorem in_eq_zero_iff (n : ℕ) [Subsingleton (SingularHomology R U n)]
    (x : SingularHomology R (U ∩ V : Set Y) n) :
    mayerVietorisIn R U V n x = 0 ↔ cross R U V n x = 0 := by
  rw [mayerVietorisIn_apply]
  constructor
  · intro h
    exact neg_eq_zero.mp (congrArg Prod.snd h)
  · intro h
    exact Prod.ext (Subsingleton.elim _ _) (neg_eq_zero.mpr h)

/-- The homology in the degree of the intersection is a cokernel. -/
theorem subsingleton_iff_cross (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (n : ℕ)
    (hn : Injective (mayerVietorisIn R U V n)) [Subsingleton (SingularHomology R U (n + 1))] :
    Subsingleton (SingularHomology R Y (n + 1)) ↔ Surjective (cross R U V (n + 1)) := by
  constructor
  · intro h y
    obtain ⟨x, hx⟩ := (mayerVietoris_exact_mid R hu hv hc (n + 1) (0, y)).mp
      (Subsingleton.elim _ _)
    refine ⟨-x, ?_⟩
    rw [mayerVietorisIn_apply] at hx
    have h1 := congrArg Prod.snd hx
    rw [map_neg]
    exact h1
  · intro h
    refine subsingleton_of_forall_eq 0 fun z ↦ ?_
    obtain ⟨⟨a, y⟩, rfl⟩ := out_surjective R hu hv hc n hn z
    obtain ⟨x, hx⟩ := h y
    refine (mayerVietoris_exact_mid R hu hv hc (n + 1) (a, y)).mpr ⟨-x, ?_⟩
    rw [mayerVietorisIn_apply]
    refine Prod.ext (Subsingleton.elim _ _) ?_
    change -(cross R U V (n + 1) (-x)) = y
    rw [map_neg, neg_neg, hx]

/-- The dimension of the homology above the degree of the intersection. -/
theorem finrank_above (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (n : ℕ)
    [Subsingleton (SingularHomology ℚ (U ∩ V : Set Y) (n + 1))]
    [Subsingleton (SingularHomology ℚ U n)] [Subsingleton (SingularHomology ℚ U (n + 1))]
    [Module.Finite ℚ (SingularHomology ℚ Y (n + 1))] :
    Module.finrank ℚ (SingularHomology ℚ Y (n + 1)) =
      Module.finrank ℚ (LinearMap.ker (cross ℚ U V n)) +
        Module.finrank ℚ (SingularHomology ℚ V (n + 1)) := by
  let bd := mayerVietorisBoundary ℚ hu hv hc n
  have h1 := LinearMap.finrank_range_add_finrank_ker bd
  have h2 : LinearMap.range bd = LinearMap.ker (cross ℚ U V n) := by
    ext x
    rw [LinearMap.mem_ker, ← in_eq_zero_iff]
    exact (mayerVietoris_exact_left ℚ hu hv hc n x).symm
  have h3 : LinearMap.ker bd = LinearMap.range (mayerVietorisOut ℚ U V (n + 1)) := by
    ext x
    exact mayerVietoris_exact_right ℚ hu hv hc n x
  have h4 := LinearMap.finrank_range_of_inj (out_injective ℚ hu hv hc (n + 1))
  have h5 : Module.finrank ℚ (SingularHomology ℚ U (n + 1) × SingularHomology ℚ V (n + 1)) =
      Module.finrank ℚ (SingularHomology ℚ V (n + 1)) :=
    (LinearEquiv.ofBijective (LinearMap.snd ℚ (SingularHomology ℚ U (n + 1))
        (SingularHomology ℚ V (n + 1)))
      ⟨fun a b h ↦ Prod.ext (Subsingleton.elim _ _) h, fun y ↦ ⟨(0, y), rfl⟩⟩).finrank_eq
  rw [← h1, h2, h3, h4, h5]

variable {Z : Type} [TopologicalSpace Z] (f : C(Z, Y))

/-- A homeomorphism over the second set restricts to the intersections. -/
@[expose] def interHomeo (U : Set Y) {f : C(Z, Y)} (e : (f ⁻¹' V) ≃ₜ V)
    (he : ∀ z, (e z).val = f z.val) :
    (f ⁻¹' U ∩ f ⁻¹' V : Set Z) ≃ₜ (U ∩ V : Set Y) := by
  have back (y : V) : f (e.symm y).val = y.val := by rw [← he, e.apply_symm_apply]
  exact
    { toFun := fun z ↦ ⟨f z.val, z.property⟩
      invFun := fun y ↦ ⟨(e.symm ⟨y.val, y.property.2⟩).val, by
        refine ⟨?_, (e.symm _).property⟩
        change f _ ∈ U
        rw [back]
        exact y.property.1⟩
      left_inv := fun z ↦ by
        apply Subtype.ext
        have h1 : (⟨f z.val, z.property.2⟩ : V) = e ⟨z.val, z.property.2⟩ :=
          Subtype.ext (he ⟨z.val, z.property.2⟩).symm
        have h2 := congrArg Subtype.val (e.symm_apply_eq.mpr h1)
        exact h2
      right_inv := fun y ↦ Subtype.ext (back _)
      continuous_toFun := (f.continuous.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := by
        refine Continuous.subtype_mk (continuous_subtypeVal.comp (e.symm.continuous.comp ?_)) _
        exact continuous_subtypeVal.subtype_mk _ }

theorem interHomeo_apply (U : Set Y) {f : C(Z, Y)} (e : (f ⁻¹' V) ≃ₜ V)
    (he : ∀ z, (e z).val = f z.val) (z : (f ⁻¹' U ∩ f ⁻¹' V : Set Z)) :
    (interHomeo U e he z).val = f z.val := rfl

/-- A homeomorphism over the second set identifies the maps from the intersections. -/
theorem exists_cross_equiv (e : (f ⁻¹' V) ≃ₜ V) (he : ∀ z, (e z).val = f z.val) (n : ℕ) :
    ∃ (a : SingularHomology R (f ⁻¹' U ∩ f ⁻¹' V : Set Z) n ≃ₗ[R]
        SingularHomology R (U ∩ V : Set Y) n)
      (b : SingularHomology R (f ⁻¹' V) n ≃ₗ[R] SingularHomology R V n),
      ∀ x, b (cross R (f ⁻¹' U) (f ⁻¹' V) n x) = cross R U V n (a x) := by
  let i := interHomeo U e he
  refine ⟨homotopyEquivSingularHomologyEquiv R i.toHomotopyEquiv n,
    homotopyEquivSingularHomologyEquiv R e.toHomotopyEquiv n, fun x ↦ ?_⟩
  have h : (e.toHomotopyEquiv.toFun).comp (mvInclUVToV (f ⁻¹' U) (f ⁻¹' V)) =
      (mvInclUVToV U V).comp i.toHomotopyEquiv.toFun := by
    ext z
    exact he ⟨z.val, z.property.2⟩
  have h1 := singularHomologyMap_comp R e.toHomotopyEquiv.toFun
    (mvInclUVToV (f ⁻¹' U) (f ⁻¹' V)) n
  rw [h, singularHomologyMap_comp] at h1
  exact (congrArg (fun k ↦ k.hom x) h1).symm

theorem cross_surjective_iff (e : (f ⁻¹' V) ≃ₜ V) (he : ∀ z, (e z).val = f z.val) (n : ℕ) :
    Surjective (cross R (f ⁻¹' U) (f ⁻¹' V) n) ↔ Surjective (cross R U V n) := by
  obtain ⟨a, b, h⟩ := exists_cross_equiv R (U := U) f e he n
  constructor
  · intro hs y
    obtain ⟨x, hx⟩ := hs (b.symm y)
    exact ⟨a x, by rw [← h, hx, b.apply_symm_apply]⟩
  · intro hs y
    obtain ⟨x, hx⟩ := hs (b y)
    refine ⟨a.symm x, b.injective ?_⟩
    rw [h, a.apply_symm_apply, hx]

theorem cross_finrank_ker (e : (f ⁻¹' V) ≃ₜ V) (he : ∀ z, (e z).val = f z.val) (n : ℕ) :
    Module.finrank ℚ (LinearMap.ker (cross ℚ (f ⁻¹' U) (f ⁻¹' V) n)) =
      Module.finrank ℚ (LinearMap.ker (cross ℚ U V n)) := by
  obtain ⟨a, b, h⟩ := exists_cross_equiv ℚ (U := U) f e he n
  have : (LinearMap.ker (cross ℚ (f ⁻¹' U) (f ⁻¹' V) n)).map (a : _ →ₗ[ℚ] _) =
      LinearMap.ker (cross ℚ U V n) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      change cross ℚ U V n (a x) = 0
      rw [← h, LinearMap.mem_ker.mp hx, map_zero]
    · intro hy
      refine ⟨a.symm y, ?_, a.apply_symm_apply y⟩
      refine b.injective ?_
      rw [h, a.apply_symm_apply, map_zero]
      exact hy
  rw [← this, LinearEquiv.finrank_map_eq]

end TopologyByExample.OpenProblems.Resolved.BlowUp
