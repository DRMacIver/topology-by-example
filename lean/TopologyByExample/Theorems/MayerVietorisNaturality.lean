/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.Algebra.Homology.HomologySequenceLemmas

/-!
# Naturality of the Mayer–Vietoris connecting homomorphism

For a map preserving two open covers, the map on small chains is the
cokernel map induced by the restrictions to the two open sets. After
composing with the small-chain inclusion this agrees with the ordinary
map on chains. This identifies the naturality square of the short exact
sequences with that of the connecting homomorphism in singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set CategoryTheory Limits

namespace TopologyByExample

universe u

section Product

variable {R : Type} [CommRing R] {K L M N : ChainComplex (ModuleCat.{u} R) ℕ}
  (a : K ⟶ M) (b : L ⟶ N)

/-- The product of two chain maps. -/
def prodChainMap : prodChainComplex K L ⟶ prodChainComplex M N :=
  prodChainFst _ _ ≫ a ≫ prodChainInl _ _ + prodChainSnd _ _ ≫ b ≫ prodChainInr _ _

/-- Left inclusion followed by the product map. -/
@[reassoc]
theorem prodChainInl_map : prodChainInl K L ≫ prodChainMap a b = a ≫ prodChainInl M N := by
  rw [prodChainMap, Preadditive.comp_add, ← Category.assoc, ← Category.assoc (prodChainInl K L),
    prodChainInl_fst, prodChainInl_snd, Category.id_comp, zero_comp, add_zero]

/-- Right inclusion followed by the product map. -/
@[reassoc]
theorem prodChainInr_map : prodChainInr K L ≫ prodChainMap a b = b ≫ prodChainInr M N := by
  rw [prodChainMap, Preadditive.comp_add, ← Category.assoc, ← Category.assoc (prodChainInr K L),
    prodChainInr_fst, prodChainInr_snd, Category.id_comp, zero_comp, zero_add]

/-- Product map followed by the first projection. -/
@[reassoc]
theorem prodChainMap_fst : prodChainMap a b ≫ prodChainFst M N = prodChainFst K L ≫ a := by
  simp only [prodChainMap, Preadditive.add_comp, Category.assoc, prodChainInl_fst,
    prodChainInr_fst, Category.comp_id, comp_zero, add_zero]

/-- Product map followed by the second projection. -/
@[reassoc]
theorem prodChainMap_snd : prodChainMap a b ≫ prodChainSnd M N = prodChainSnd K L ≫ b := by
  simp only [prodChainMap, Preadditive.add_comp, Category.assoc, prodChainInl_snd,
    prodChainInr_snd, Category.comp_id, comp_zero, zero_add]

end Product

variable (R : Type) [CommRing R] {X Y Z : Type u}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The map of concrete singular chain complexes respects composition. -/
@[reassoc]
theorem concreteSingularChainMap_comp (g : C(Y, Z)) (f : C(X, Y)) :
    concreteSingularChainMap R f ≫ concreteSingularChainMap R g =
      concreteSingularChainMap R (g.comp f) := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  apply ModuleCat.hom_ext
  exact (concreteMapChain_comp R g f n).symm

variable {U V : Set X} {S T : Set Y} (p : C(X, Y)) (h₁ : MapsTo p U S) (h₂ : MapsTo p V T)

/-- Restriction of a continuous map to specified subspaces of its domain and codomain. -/
def mvRestriction (h : MapsTo p U S) : C(U, S) :=
  ⟨fun u ↦ ⟨p u, h u.property⟩, (p.continuous.comp continuous_subtypeVal).subtype_mk _⟩

include h₁ h₂ in
private theorem mvShortMap :
    ∃ φ : mayerVietorisShortComplex R U V ⟶ mayerVietorisShortComplex R S T,
      φ.τ₁ = concreteSingularChainMap R (mvRestriction p (h₁.inter_inter h₂)) ∧
      φ.τ₃ ≫ smallChainInclusion R S T =
        smallChainInclusion R U V ≫ concreteSingularChainMap R p := by
  let A := mayerVietorisShortComplex R U V
  let B := mayerVietorisShortComplex R S T
  let f := concreteSingularChainMap R (mvRestriction p (h₁.inter_inter h₂))
  let g := prodChainMap (concreteSingularChainMap R (mvRestriction p h₁))
    (concreteSingularChainMap R (mvRestriction p h₂))
  have hf : f ≫ B.f = A.f ≫ g := by
    dsimp only [A, B, f, g, mayerVietorisShortComplex]
    rw [Preadditive.comp_sub, Preadditive.sub_comp, Category.assoc, Category.assoc,
      prodChainInl_map, prodChainInr_map, concreteSingularChainMap_comp_assoc,
      concreteSingularChainMap_comp_assoc, concreteSingularChainMap_comp_assoc,
      concreteSingularChainMap_comp_assoc]
    rfl
  have : Epi A.g := (mayerVietorisShortExact R U V).epi_g
  obtain ⟨k, hk⟩ := (mayerVietorisShortExact R U V).exact.desc' (g ≫ B.g)
    (by rw [← Category.assoc, ← hf, Category.assoc, B.zero, comp_zero])
  refine ⟨⟨f, g, k, hf, hk.symm⟩, rfl, ?_⟩
  change k ≫ _ = _
  apply (cancel_epi A.g).mp
  rw [← Category.assoc, hk, Category.assoc, ← Category.assoc A.g]
  dsimp only [A, B, g, mayerVietorisShortComplex]
  simp only [Preadditive.add_comp, Preadditive.comp_add, Category.assoc, prodChainMap_fst_assoc,
    prodChainMap_snd_assoc, smallMapFromUChainMap_comp_incl, smallMapFromVChainMap_comp_incl]
  simp only [concreteSingularChainMap_comp]
  rfl

private theorem mvEquivX₃_naturality
    (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = univ)
    (hS : IsOpen S) (hT : IsOpen T) (hd : S ∪ T = univ)
    (k : smallSingularChainComplex R U V ⟶ smallSingularChainComplex R S T)
    (hk : k ≫ smallChainInclusion R S T =
      smallChainInclusion R U V ≫ concreteSingularChainMap R p)
    (n : ℕ) (z : SingularHomology R X n) :
    mvEquivX₃ R hS hT hd n (singularHomologyMap R p n z) =
      HomologicalComplex.homologyMap k n (mvEquivX₃ R hU hV hc n z) := by
  have : IsIso (HomologicalComplex.homologyMap (smallChainInclusion R S T) n) :=
    isIso_smallChainInclusion_homology R hS hT hd n
  apply (asIso (HomologicalComplex.homologyMap
    (smallChainInclusion R S T) n)).toLinearEquiv.injective
  have h := congrArg (fun m ↦ m (mvEquivX₃ R hU hV hc n z))
    (congrArg (fun f ↦ HomologicalComplex.homologyMap f n) hk)
  simp only [HomologicalComplex.homologyMap_comp] at h
  refine Eq.trans ?_ h.symm
  have : IsIso (HomologicalComplex.homologyMap (smallChainInclusion R U V) n) :=
    isIso_smallChainInclusion_homology R hU hV hc n
  change _ = HomologicalComplex.homologyMap (concreteSingularChainMap R p) n
    ((asIso (HomologicalComplex.homologyMap (smallChainInclusion R U V) n)).hom
      (mvEquivX₃ R hU hV hc n z))
  dsimp only [mvEquivX₃, LinearEquiv.trans_apply]
  simp only [Iso.toLinearEquiv_apply, Iso.symm_hom, Iso.inv_hom_id_apply]
  exact congrArg (fun m ↦ m z) (singularHomologyIsoConcrete_naturality R p n)

/-- Naturality of the connecting homomorphism for a map preserving
each member of a pair of open covers. -/
theorem mayerVietorisBoundary_naturality
    (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = univ)
    (hS : IsOpen S) (hT : IsOpen T) (hd : S ∪ T = univ)
    (p : C(X, Y)) (h₁ : MapsTo p U S) (h₂ : MapsTo p V T)
    (n : ℕ) (z : SingularHomology R X (n + 1)) :
    singularHomologyMap R (mvRestriction p (h₁.inter_inter h₂)) n
      (mayerVietorisBoundary R hU hV hc n z) =
    mayerVietorisBoundary R hS hT hd n (singularHomologyMap R p (n + 1) z) := by
  obtain ⟨φ, hφ, hk⟩ := mvShortMap R p h₁ h₂
  apply (mvEquivX₁ R S T n).injective
  have h (x : SingularHomology R (U ∩ V : Set X) n) :
      mvEquivX₁ R S T n (singularHomologyMap R (mvRestriction p (h₁.inter_inter h₂)) n x) =
        HomologicalComplex.homologyMap φ.τ₁ n (mvEquivX₁ R U V n x) := by
    rw [hφ]
    exact congrArg (fun m ↦ m x)
      (singularHomologyIsoConcrete_naturality R (mvRestriction p (h₁.inter_inter h₂)) n)
  rw [h, mvEquiv_comm_δ, mvEquiv_comm_δ, mvEquivX₃_naturality R p hU hV hc hS hT hd φ.τ₃ hk]
  exact congrArg (fun m ↦ m (mvEquivX₃ R hU hV hc (n + 1) z))
    (HomologicalComplex.HomologySequence.δ_naturality φ (mayerVietorisShortExact R U V)
      (mayerVietorisShortExact R S T) (n + 1) n (by simp))

/-- If the first open set has trivial homology in a degree, a class in
that degree has zero boundary exactly when it comes from the second set. -/
theorem mayerVietorisBoundary_eq_zero_iff
    (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = univ)
    (n : ℕ) [Subsingleton (SingularHomology R U (n + 1))] (z : SingularHomology R X (n + 1)) :
    mayerVietorisBoundary R hU hV hc n z = 0 ↔
      ∃ w, singularHomologyMap R (mvInclUToX V) (n + 1) w = z := by
  rw [mayerVietoris_exact_right R hU hV hc n z]
  constructor
  · rintro ⟨⟨v, w⟩, hvw⟩
    rw [mayerVietorisOut_apply, Subsingleton.elim v 0, map_zero, zero_add] at hvw
    exact ⟨w, hvw⟩
  · rintro ⟨w, rfl⟩
    exact ⟨(0, w), by rw [mayerVietorisOut_apply, map_zero, zero_add]; rfl⟩

end TopologyByExample
