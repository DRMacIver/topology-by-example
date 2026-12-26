/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphicOver

/-!
# Splitting off the inverse image of an acyclic open set

Let a map be a homeomorphism over the first member of a two-set open
cover, with the second member acyclic in positive degrees. A retraction
on the homology of the second inverse image which vanishes on the first
splits the positive homology of the source into two parts. The projection
to the other part is the given map to the target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function

namespace TopologyByExample.HomeomorphicOver

universe u

variable (R : Type) [CommRing R] {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {p : C(X, Y)} {U V : Set Y} (h : HomeomorphicOver p U)
  (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)

private theorem cover_preimage (p : C(X, Y)) (hc : U ∪ V = univ) :
    p ⁻¹' U ∪ p ⁻¹' V = univ := by
  rw [← preimage_union, hc, preimage_univ]

variable (r : ∀ i, SingularHomology R X (i + 1) →ₗ[R] SingularHomology R (p ⁻¹' V) (i + 1))
  (hr : ∀ i z, r i (mayerVietorisOut R (p ⁻¹' U) (p ⁻¹' V) (i + 1) z) = z.2)
  [PathConnectedSpace (p ⁻¹' V)]

include hu hv hc hr in
private theorem lift_relation (n : ℕ)
    (w : SingularHomology R (p ⁻¹' U ∩ p ⁻¹' V : Set X) n)
    (hw : (mayerVietorisIn R (p ⁻¹' U) (p ⁻¹' V) n w).1 = 0) :
    mayerVietorisIn R (p ⁻¹' U) (p ⁻¹' V) n w = 0 := by
  refine Prod.ext hw ?_
  cases n with
  | zero =>
    rw [mayerVietorisIn_apply] at hw ⊢
    have h₀ := congrArg (singularHomologyZeroAug R (p ⁻¹' U : Set X)) hw
    simp only [singularHomologyZeroAug_naturality, map_zero] at h₀
    apply (pathConnectedSingularHomologyZeroEquiv R).injective
    simp only [pathConnectedSingularHomologyZeroEquiv_apply, Prod.snd_zero, map_neg,
      singularHomologyZeroAug_naturality, h₀, neg_zero, map_zero]
  | succ n =>
    have hm := (mayerVietoris_exact_mid R (hu.preimage p.continuous)
      (hv.preimage p.continuous) (cover_preimage p hc) (n + 1) _).mpr ⟨w, rfl⟩
    rw [← hr, hm, map_zero, Prod.snd_zero]

variable (ha : ∀ i, Subsingleton (SingularHomology R V (i + 1)))

include h hu hv hc hr ha in
private theorem surjective_of_projection (n : ℕ) :
    Surjective (singularHomologyMap R p (n + 1)) := by
  have := ha n
  let a : MapsTo p (p ⁻¹' U) U := fun _ e ↦ e
  let b : MapsTo p (p ⁻¹' V) V := fun _ e ↦ e
  have hU := hu.preimage p.continuous
  have hV := hv.preimage p.continuous
  have c := cover_preimage p hc
  intro z
  have hs : Surjective (singularHomologyMap R (mvRestriction p (a.inter_inter b)) n) :=
    ((h.mono (inter_subset_left (t := V))).homology R n).surjective
  obtain ⟨w, hw⟩ := hs (mayerVietorisBoundary R hu hv hc n z)
  have he : mayerVietorisPair R p a b n (mayerVietorisIn R _ _ n w) =
      mayerVietorisPair R p a b n 0 := by
    rw [mayerVietorisIn_naturality, map_zero, hw]
    exact (mayerVietoris_exact_left R hu hv hc n _).mpr ⟨z, rfl⟩
  obtain ⟨v, hv'⟩ := (mayerVietoris_exact_left R hU hV c n w).mp
    (lift_relation R hu hv hc r hr n w ((h.homology R n).injective (congrArg Prod.fst he)))
  have he' := mayerVietorisBoundary_naturality R hU hV c hu hv hc p a b n v
  rw [hv'] at he'
  have hh : mayerVietorisBoundary R hu hv hc n (singularHomologyMap R p (n + 1) v) =
      mayerVietorisBoundary R hu hv hc n z := he'.symm.trans hw
  obtain ⟨⟨x, y⟩, hxy⟩ := (mayerVietoris_exact_right R hu hv hc n
    (z - singularHomologyMap R p (n + 1) v)).mp (by rw [map_sub, hh, sub_self])
  obtain ⟨u, rfl⟩ := (h.homology R _).surjective x
  rw [Subsingleton.elim y (singularHomologyMap R (restrict p V) (n + 1) 0)] at hxy
  refine ⟨mayerVietorisOut R _ _ (n + 1) (u, (0 : SingularHomology R (p ⁻¹' V) (n + 1))) + v,
    ?_⟩
  rw [map_add, mayerVietorisOut_naturality R p a b]
  exact eq_sub_iff_add_eq.mp hxy

include h hu hv hc hr ha in
/-- The projection onto the second inverse image and the map on total
homology jointly give an isomorphism in positive degrees. -/
theorem positive_bijective (n : ℕ) :
    Bijective ((r n).prod (singularHomologyMap R p (n + 1)).hom) := by
  have := ha n
  let a : MapsTo p (p ⁻¹' U) U := fun _ e ↦ e
  let b : MapsTo p (p ⁻¹' V) V := fun _ e ↦ e
  have hU := hu.preimage p.continuous
  have hV := hv.preimage p.continuous
  have c := cover_preimage p hc
  constructor
  · rw [injective_iff_map_eq_zero]
    intro z hz
    have hp : singularHomologyMap R p (n + 1) z = 0 := congrArg Prod.snd hz
    have hrz : r n z = 0 := congrArg Prod.fst hz
    have h' := mayerVietorisBoundary_naturality R hU hV c hu hv hc p a b n z
    rw [hp, map_zero] at h'
    obtain ⟨v, rfl⟩ := (mayerVietoris_exact_right R hU hV c n z).mp
      (((h.mono (inter_subset_left (t := V))).homology R n).injective
        (h'.trans (map_zero _).symm))
    rw [mayerVietorisOut_naturality R p a b] at hp
    rw [hr] at hrz
    obtain ⟨w, hw⟩ := (mayerVietoris_exact_mid R hu hv hc (n + 1) _).mp hp
    have hs : Surjective (singularHomologyMap R (mvRestriction p (a.inter_inter b)) (n + 1)) :=
      ((h.mono (inter_subset_left (t := V))).homology R _).surjective
    obtain ⟨x, rfl⟩ := hs w
    rw [← mayerVietorisIn_naturality R p a b] at hw
    have hm := (mayerVietoris_exact_mid R hU hV c (n + 1) _).mpr ⟨x, rfl⟩
    refine (mayerVietoris_exact_mid R hU hV c (n + 1) _).mpr ⟨x, Prod.ext
      ((h.homology R _).injective (congrArg Prod.fst hw)) ?_⟩
    rw [← hr, hm, map_zero, hrz]
  · rintro ⟨x, y⟩
    obtain ⟨z, rfl⟩ := surjective_of_projection R h hu hv hc r hr ha n y
    let w : SingularHomology R (p ⁻¹' U) (n + 1) × SingularHomology R (p ⁻¹' V) (n + 1) :=
      (0, x - r n z)
    refine ⟨mayerVietorisOut R _ _ (n + 1) w + z, Prod.ext ?_ ?_⟩
    · change r n (_ + z) = x
      rw [map_add, hr]
      exact sub_add_cancel _ _
    · change singularHomologyMap R p (n + 1) (_ + z) = _
      have hw : mayerVietorisPair R p a b (n + 1) w = 0 :=
        Prod.ext (map_zero (singularHomologyMap R (restrict p U) (n + 1)).hom)
          (Subsingleton.elim _ _)
      rw [map_add, mayerVietorisOut_naturality R p a b, hw, map_zero, zero_add]

omit [PathConnectedSpace (p ⁻¹' V)] in
include h hu hv hc ha in
/-- The direct sum description using any prescribed model for the second
inverse image as an open subspace of the domain. -/
theorem positive_split {W : Set X} [PathConnectedSpace W] (hw : p ⁻¹' V = W)
    (hs : ∀ i, ∃ r : SingularHomology R X (i + 1) →ₗ[R] SingularHomology R W (i + 1),
      ∀ z, r (mayerVietorisOut R (p ⁻¹' U) W (i + 1) z) = z.2) (n : ℕ) :
    Nonempty ((SingularHomology R W (n + 1) × SingularHomology R Y (n + 1)) ≃ₗ[R]
      SingularHomology R X (n + 1)) := by
  subst W
  choose r hr using hs
  exact ⟨(LinearEquiv.ofBijective _ (positive_bijective R h hu hv hc r hr ha n)).symm⟩

end TopologyByExample.HomeomorphicOver
