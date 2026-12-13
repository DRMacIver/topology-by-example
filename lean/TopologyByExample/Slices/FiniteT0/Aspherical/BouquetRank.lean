/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Module.LinearMap.Rat
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.DirectSum.Finsupp
public import Mathlib.RepresentationTheory.Homological.GroupHomology.LowDegree
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Slices.FiniteT0.Aspherical.DeckHomology

/-!
# The first rational Betti number of a bouquet

The Cayley tree is a contractible regular cover of the bouquet. Its quotient
comparison identifies rational homology with group homology of the free group.
In degree one the latter is the rationalization of the free abelianization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.Limits MonoidalCategory TensorProduct

namespace TopologyByExample

universe u

/-- Singular homology of a regular quotient of an acyclic cover is group homology with
trivial coefficients. -/
def singularHomologyIsoGroupHomologyOfAcyclicRegularCover
    {E X G : Type} [TopologicalSpace E] [TopologicalSpace X]
    [Group G] [MulAction G E] [PathConnectedSpace E]
    {p : E → X} (hp : IsQuotientCoveringMap p G)
    (R : Type) [CommRing R] [IsNoetherianRing R]
    (he : ∀ n, IsZero (SingularHomology R E (n + 1))) (n : ℕ) :
    SingularHomology R X n ≅ groupHomology (Rep.trivial R G (ULift.{0} R)) n := by
  let _ := hp.toContinuousConstSMul
  let A : Rep.{0} R G := Rep.trivial R G (ULift.{0} R)
  let P := Rep.barResolution R G
  let e : (𝟙_ (Rep.{0} R G)) ≅ A :=
    (Rep.trivialFunctor R G).mapIso
      ((ULift.moduleEquiv : ULift.{0} R ≃ₗ[R] R).symm.toModuleIso)
  let P' : ProjectiveResolution A :=
    { complex := P.complex
      projective := P.projective
      π := P.π ≫ (ChainComplex.single₀ (Rep.{0} R G)).map e.hom
      quasiIso := by infer_instance }
  let F := Rep.coinvariantsFunctor R G
  let eUnit : ((Rep.coinvariantsTensor R G).obj (𝟙_ (Rep.{0} R G))) ≅ F :=
    NatIso.ofComponents (fun V ↦ F.mapIso (λ_ V)) (fun {V W} f ↦ by
      change F.map ((𝟙_ (Rep.{0} R G)) ◁ f) ≫ F.map (λ_ W).hom =
        F.map (λ_ V).hom ≫ F.map f
      rw [← F.map_comp, ← F.map_comp, leftUnitor_naturality])
  let eF : (Rep.coinvariantsTensor R G).obj A ≅ F :=
    (Rep.coinvariantsTensor R G).mapIso e.symm ≪≫ eUnit
  let eChain := (NatIso.mapHomologicalComplex eF (ComplexShape.down ℕ)).app P.complex
  exact singularHomologyIsoCoinvariantsOfCover hp R he P' n ≪≫
    (HomologicalComplex.homologyMapIso eChain n).symm ≪≫ (groupHomologyIso A n P).symm

namespace Bouquet

/-- First rational singular homology of a small bouquet is the free rational vector space
on the indexing type. -/
def singularHomologyOneRatEquivSmall (ι : Type) :
    SingularHomology ℚ (Bouquet ι) 1 ≃ₗ[ℚ] (ι →₀ ℚ) := by
  classical
  let _ := CayleyTree.contractibleSpace (ι := ι)
  let A : Rep.{0} ℚ (FreeGroup ι) := Rep.trivial ℚ (FreeGroup ι) (ULift.{0} ℚ)
  have hac (n : ℕ) : IsZero (SingularHomology ℚ (CayleyTree ι) (n + 1)) :=
    ModuleCat.isZero_iff_subsingleton.mpr (contractible_singularHomology_subsingleton ℚ (by omega))
  let eTop : SingularHomology ℚ (Bouquet ι) 1 ≅ groupHomology A 1 :=
    singularHomologyIsoGroupHomologyOfAcyclicRegularCover CayleyTree.isQuotientCoveringMap_proj
      ℚ hac 1
  let eAb : Additive (Group.Abelianization (FreeGroup ι)) ≃ₗ[ℤ] (ι →₀ ℤ) :=
    (MulEquiv.toAdditive (freeGroupAbelianizationEquiv ι)).toIntLinearEquiv
  let eTensor : (Additive (Group.Abelianization (FreeGroup ι))) ⊗[ℤ] A ≃ₗ[ℤ] (ι →₀ ℚ) :=
    TensorProduct.congr eAb (ULift.moduleEquiv : ULift.{0} ℚ ≃ₗ[ℤ] ℚ) ≪≫ₗ
      TensorProduct.finsuppScalarLeft ℤ ℚ ι
  let eAdd := eTop.toLinearEquiv.toAddEquiv.trans
    ((groupHomology.H1AddEquivOfIsTrivial A).trans eTensor.toAddEquiv)
  exact { eAdd with map_smul' := eAdd.toAddMonoidHom.toRatLinearMap.map_smul }

/-- First rational singular homology of a finite bouquet is the free rational vector space
on the indexing type, in any universe. -/
def singularHomologyOneRatEquiv (ι : Type u) [Finite ι] :
    SingularHomology ℚ (Bouquet ι) 1 ≃ₗ[ℚ] (ι →₀ ℚ) := by
  let _ := Fintype.ofFinite ι
  let e := Fintype.equivFin ι
  exact (Homeomorph.singularHomologyEquiv ℚ (CWComplexes.bouquetCongr e) 1).trans
    ((singularHomologyOneRatEquivSmall _).trans (Finsupp.domLCongr e.symm))

/-- A finite bouquet has one independent rational first homology class per petal. -/
theorem finrank_singularHomologyOneRat (ι : Type u) [Finite ι] :
    Module.finrank ℚ (SingularHomology ℚ (Bouquet ι) 1) = Nat.card ι := by
  let _ := Fintype.ofFinite ι
  rw [(singularHomologyOneRatEquiv ι).finrank_eq, Module.finrank_finsupp_self,
    Nat.card_eq_fintype_card]

end Bouquet

end TopologyByExample
