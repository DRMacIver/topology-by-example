/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareRealization
public import TopologyByExample.Spaces.CWSquareTrace
public import TopologyByExample.Spaces.CWAcyclicCollapse
import TopologyByExample.Slices.FiniteT0.PromotedCorePart03

/-!
# Transporting a square from a finite order to its realisation

The preimage of a principal open under McCord's comparison is contractible. Taking
the product with a rationally acyclic factor gives a rationally acyclic preimage,
so the projection to the finite model still induces rational homology isomorphisms.
A map from the square of a finite order lifts to a map from the square of its
realisation. The homology isomorphisms identify the induced maps on each axis.

The product argument adapts the principal-open calculation in `CWAcyclicCollapse`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set CategoryTheory Function Topology

namespace TopologyByExample.SquareTrace

open FinitePoset McCord CWComplexes

variable {P : Type} [PartialOrder P] [Fintype P] [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The comparison to a finite order equipped with its upper-set topology. -/
def toModel : C(Realization P, P) :=
  Topology.IsUpperSet.WithUpperSetHomeomorph.toContinuousMap.comp Realization.comparison

theorem toModel_vertex (x : P) : toModel (Realization.vertex x) = x :=
  congrArg WithUpperSet.ofUpperSet (Realization.comparison_vertex x)

/-- The comparison induces a bijection in every degree. -/
theorem toModel_bijective (n : ℕ) :
    Bijective (singularHomologyMap ℚ (toModel (P := P)) n) := by
  have h : QuasiIso (concreteSingularChainMap ℚ (toModel (P := P))) := by
    apply quasiIso_of_principalOpen
    intro x
    have := contractibleSpace_Ici x
    have : ContractibleSpace (toModel ⁻¹' Ici x) := Realization.contractibleSpace_openFiber_Ici x
    exact quasiIso_concreteSingularChainMap_of_contractible ℚ _
  exact (ConcreteCategory.isIso_iff_bijective _).mp
    ((quasiIso_concreteSingularChainMap_iff ℚ _).mp h n)

variable {A : Type} [TopologicalSpace A] [ha : RationallyAcyclicSpace A]

/-- A rationally acyclic factor does not change the homology comparison. -/
theorem toModel_prod_bijective (n : ℕ) :
    Bijective (singularHomologyMap ℚ
      (toModel.comp (ContinuousMap.fst : C(Realization P × A, Realization P))) n) := by
  let p : C(Realization P × A, P) := toModel.comp ContinuousMap.fst
  have h : QuasiIso (concreteSingularChainMap ℚ p) := by
    apply quasiIso_of_principalOpen
    intro x
    have := contractibleSpace_Ici x
    have : ContractibleSpace (toModel ⁻¹' Ici x) := Realization.contractibleSpace_openFiber_Ici x
    let e : (p ⁻¹' Ici x) ≃ₜ ((toModel ⁻¹' Ici x) × A) := {
      toFun z := (⟨z.val.1, z.property⟩, z.val.2)
      invFun z := ⟨(z.1.val, z.2), z.1.property⟩
      left_inv _ := rfl
      right_inv _ := rfl
      continuous_toFun := (continuous_subtypeVal.fst.subtype_mk _).prodMk continuous_subtypeVal.snd
      continuous_invFun := (continuous_fst.subtypeVal.prodMk continuous_snd).subtype_mk _ }
    have hp := (Homeomorph.rationallyAcyclicSpace_iff e).mpr
      (prod_rationallyAcyclic_iff_of_contractible_left.mpr ha)
    have := hp.pathConnected
    exact quasiIso_of_vanishing ℚ hp.vanish contractible_rationallyAcyclic.vanish _
  exact (ConcreteCategory.isIso_iff_bijective _).mp
    ((quasiIso_concreteSingularChainMap_iff ℚ p).mp h n)

variable {Q : Type} [PartialOrder Q] [Fintype Q] [TopologicalSpace Q] [Topology.IsUpperSet Q]

omit ha in
private theorem lift_product (j : C(P × P, Q)) (a : A) :
    ∃ μ : C(Realization P × Realization P, Realization Q × A),
      (toModel.comp ContinuousMap.fst).comp μ = j.comp (toModel.prodMap toModel) := by
  let : MetricSpace (Realization P) := Realization.coordinateMetric
  let e : WithUpperSet Q ≃ₜ Q := Topology.IsUpperSet.WithUpperSetHomeomorph
  let u := j.comp (toModel.prodMap toModel)
  obtain ⟨k, hk⟩ := Realization.exists_lift_metric (e.symm.toContinuousMap.comp u)
  refine ⟨⟨fun x ↦ (k x, a), k.continuous.prodMk continuous_const⟩, ContinuousMap.ext fun x ↦ ?_⟩
  exact (congrArg e (DFunLike.congr_fun hk x)).trans (e.apply_symm_apply (u x))

/-- A pair of axes with a common surjective homology map to a finite order yields such
a pair on the order complexes, even after including a rationally acyclic factor. -/
theorem lift_axes (j : C(P × P, Q)) (o : P)
    (hi : Surjective (singularHomologyMap ℚ (j.comp (alongFirst o)) 2))
    (he : ∀ x, singularHomologyMap ℚ (j.comp (alongFirst o)) 2 x =
      singularHomologyMap ℚ (j.comp (alongSecond o)) 2 x) :
    ∃ μ : C(Realization P × Realization P, Realization Q × A),
      Surjective (singularHomologyMap ℚ (μ.comp (alongFirst (Realization.vertex o))) 2) ∧
      singularHomologyMap ℚ (μ.comp (alongSecond (Realization.vertex o))) 2 =
        singularHomologyMap ℚ (μ.comp (alongFirst (Realization.vertex o))) 2 := by
  have := ha.pathConnected
  obtain ⟨μ, hμ⟩ := lift_product j (Classical.arbitrary A)
  let p := toModel (P := P)
  let q : C(Realization Q × A, Q) := toModel.comp ContinuousMap.fst
  let v := Realization.vertex o
  have hv : p v = o := toModel_vertex o
  have h₁ : q.comp (μ.comp (alongFirst v)) = (j.comp (alongFirst o)).comp p := by
    apply ContinuousMap.ext
    intro x
    change q (μ (x, v)) = j (p x, o)
    exact (DFunLike.congr_fun hμ (x, v)).trans (congrArg (fun t ↦ j (p x, t)) hv)
  have h₂ : q.comp (μ.comp (alongSecond v)) = (j.comp (alongSecond o)).comp p := by
    apply ContinuousMap.ext
    intro x
    change q (μ (v, x)) = j (o, p x)
    exact (DFunLike.congr_fun hμ (v, x)).trans (congrArg (fun t ↦ j (t, p x)) hv)
  have nat {i : C(Realization P, Realization Q × A)} {k : C(P, Q)} (h : q.comp i = k.comp p)
      (x : SingularHomology ℚ (Realization P) 2) :
      singularHomologyMap ℚ q 2 (singularHomologyMap ℚ i 2 x) =
        singularHomologyMap ℚ k 2 (singularHomologyMap ℚ p 2 x) := by
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, h, singularHomologyMap_comp,
      ConcreteCategory.comp_apply]
  have hq : Injective (singularHomologyMap ℚ q 2) := (toModel_prod_bijective 2).1
  refine ⟨μ, ?_, ?_⟩
  · intro y
    obtain ⟨z, hz⟩ := hi (singularHomologyMap ℚ q 2 y)
    obtain ⟨x, hx⟩ := (toModel_bijective 2).2 z
    exact ⟨x, hq ((nat h₁ x).trans ((congrArg _ hx).trans hz))⟩
  · ext x
    exact hq ((nat h₂ x).trans ((he _).symm.trans (nat h₁ x).symm))

end TopologyByExample.SquareTrace

namespace TopologyByExample.CWSquare

open SquareTrace

/-- Rational homology of a product is computed in the finite order. -/
def prodHomology (A : Type) [TopologicalSpace A] [RationallyAcyclicSpace A] (n : ℕ) :
    SingularHomology ℚ (Space × A) n ≃ₗ[ℚ] SingularHomology ℚ D n :=
  LinearEquiv.ofBijective (singularHomologyMap ℚ (toModel.comp ContinuousMap.fst) n).hom
    (toModel_prod_bijective n)

end TopologyByExample.CWSquare
