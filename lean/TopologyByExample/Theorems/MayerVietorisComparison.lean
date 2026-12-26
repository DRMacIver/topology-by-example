/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MayerVietorisNaturality

/-!
# Comparison of Mayer–Vietoris sequences

The two four lemmas give separate injectivity and surjectivity criteria
for the map on a union. Their hypotheses concern just the two open sets
and their intersection, in two consecutive degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample

universe u

variable (R : Type) [CommRing R] {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {U V : Set X} {S T : Set Y} (p : C(X, Y)) (a : MapsTo p U S) (b : MapsTo p V T)

/-- The map on the pair of open sets in a Mayer–Vietoris comparison. -/
def mayerVietorisPair (a : MapsTo p U S) (b : MapsTo p V T) (n : ℕ) :
    SingularHomology R U n × SingularHomology R V n →ₗ[R]
      SingularHomology R S n × SingularHomology R T n :=
  (singularHomologyMap R (mvRestriction p a) n).hom.prodMap
    (singularHomologyMap R (mvRestriction p b) n).hom

/-- Naturality of the difference of the two inclusions. -/
theorem mayerVietorisIn_naturality (n : ℕ) (z : SingularHomology R (U ∩ V : Set X) n) :
    mayerVietorisPair R p a b n (mayerVietorisIn R U V n z) =
      mayerVietorisIn R S T n (singularHomologyMap R (mvRestriction p (a.inter_inter b)) n z) := by
  rw [mayerVietorisIn_apply, mayerVietorisIn_apply, mayerVietorisPair, LinearMap.prodMap_apply,
    map_neg]
  apply Prod.ext
  · have e : (mvRestriction p a).comp (mvInclUVToU U V) =
        (mvInclUVToU S T).comp (mvRestriction p (a.inter_inter b)) := rfl
    have h := congrArg (fun g ↦ singularHomologyMap R g n) e
    rw [singularHomologyMap_comp, singularHomologyMap_comp] at h
    exact congrArg (fun m ↦ m.hom z) h
  · have e : (mvRestriction p b).comp (mvInclUVToV U V) =
        (mvInclUVToV S T).comp (mvRestriction p (a.inter_inter b)) := rfl
    have h := congrArg (fun g ↦ singularHomologyMap R g n) e
    rw [singularHomologyMap_comp, singularHomologyMap_comp] at h
    exact congrArg (fun m ↦ -m.hom z) h

/-- Naturality of the sum of the two inclusions. -/
theorem mayerVietorisOut_naturality (n : ℕ) (z : SingularHomology R U n × SingularHomology R V n) :
    singularHomologyMap R p n (mayerVietorisOut R U V n z) =
      mayerVietorisOut R S T n (mayerVietorisPair R p a b n z) := by
  have h {A : Set X} {B : Set Y} (i : MapsTo p A B) (v : SingularHomology R A n) :
      singularHomologyMap R p n (singularHomologyMap R (mvInclUToX A) n v) =
        singularHomologyMap R (mvInclUToX B) n (singularHomologyMap R (mvRestriction p i) n v) := by
    have e : p.comp (mvInclUToX A) = (mvInclUToX B).comp (mvRestriction p i) := rfl
    have e' := congrArg (fun g ↦ singularHomologyMap R g n) e
    rw [singularHomologyMap_comp, singularHomologyMap_comp] at e'
    exact congrArg (fun m ↦ m.hom v) e'
  obtain ⟨x, y⟩ := z
  rw [mayerVietorisPair, LinearMap.prodMap_apply, mayerVietorisOut_apply,
    mayerVietorisOut_apply, map_add]
  exact congrArg₂ (· + ·) (h a x) (h b y)

variable (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = univ)
  (hS : IsOpen S) (hT : IsOpen T) (hd : S ∪ T = univ)

include hU hV hc hS hT hd

/-- Injectivity on a union from injections on the pieces and overlap
and a surjection on the overlap in the degree of the relation. -/
theorem mayerVietoris_injective (n : ℕ)
    (ha : Injective (singularHomologyMap R (mvRestriction p a) (n + 1)))
    (hb : Injective (singularHomologyMap R (mvRestriction p b) (n + 1)))
    (hi : Injective (singularHomologyMap R (mvRestriction p (a.inter_inter b)) n))
    (hs : Surjective (singularHomologyMap R (mvRestriction p (a.inter_inter b)) (n + 1))) :
    Injective (singularHomologyMap R p (n + 1)) := by
  rw [injective_iff_map_eq_zero]
  intro z hz
  have h := mayerVietorisBoundary_naturality R hU hV hc hS hT hd p a b n z
  rw [hz, map_zero] at h
  obtain ⟨v, rfl⟩ := (mayerVietoris_exact_right R hU hV hc n z).mp
    (hi (h.trans (map_zero _).symm))
  rw [mayerVietorisOut_naturality R p a b] at hz
  obtain ⟨w, hw⟩ := (mayerVietoris_exact_mid R hS hT hd (n + 1) _).mp hz
  obtain ⟨x, rfl⟩ := hs w
  rw [← mayerVietorisIn_naturality R p a b] at hw
  refine (mayerVietoris_exact_mid R hU hV hc (n + 1) _).mpr ⟨x, ?_⟩
  exact Prod.ext (ha (congrArg Prod.fst hw)) (hb (congrArg Prod.snd hw))

/-- Surjectivity on a union by lifting the boundary and adjusting the
lift by classes on the two open sets. -/
theorem mayerVietoris_surjective (n : ℕ)
    (ha : Surjective (singularHomologyMap R (mvRestriction p a) (n + 1)))
    (hb : Surjective (singularHomologyMap R (mvRestriction p b) (n + 1)))
    (hi : Injective (singularHomologyMap R (mvRestriction p a) n))
    (hj : Injective (singularHomologyMap R (mvRestriction p b) n))
    (hs : Surjective (singularHomologyMap R (mvRestriction p (a.inter_inter b)) n)) :
    Surjective (singularHomologyMap R p (n + 1)) := by
  intro z
  obtain ⟨w, hw⟩ := hs (mayerVietorisBoundary R hS hT hd n z)
  have h : mayerVietorisPair R p a b n (mayerVietorisIn R U V n w) =
      mayerVietorisPair R p a b n 0 := by
    rw [mayerVietorisIn_naturality, hw, map_zero]
    exact (mayerVietoris_exact_left R hS hT hd n _).mpr ⟨z, rfl⟩
  obtain ⟨v, hv⟩ := (mayerVietoris_exact_left R hU hV hc n w).mp
    (Prod.ext (hi (congrArg Prod.fst h)) (hj (congrArg Prod.snd h)))
  have he := mayerVietorisBoundary_naturality R hU hV hc hS hT hd p a b n v
  rw [hv, hw] at he
  obtain ⟨⟨x, y⟩, hxy⟩ := (mayerVietoris_exact_right R hS hT hd n
    (z - singularHomologyMap R p (n + 1) v)).mp (by rw [map_sub, he, sub_self])
  obtain ⟨u, rfl⟩ := ha x
  obtain ⟨t, rfl⟩ := hb y
  refine ⟨mayerVietorisOut R U V (n + 1) (u, t) + v, ?_⟩
  rw [map_add, mayerVietorisOut_naturality R p a b]
  exact eq_sub_iff_add_eq.mp hxy

end TopologyByExample
