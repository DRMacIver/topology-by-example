/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Filling singular cycles by order chains on locally finite spaces

In a space with finite open neighbourhoods a singular cycle has finite image.
Replace it there by an order cycle using the finite comparison theorem.
A filling of the order cycle anywhere in the ambient space then gives a
singular filling by naturality. In particular this applies on infinite covers
of finite spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Set

universe u

namespace TopologyByExample.OrderHomologyR

variable (R : Type) [CommRing R]

private theorem lift_cycle {S T : ShortComplex (ModuleCat.{u} R)} (φ : S ⟶ T)
    (h : ShortComplex.QuasiIso φ) (c : T.X₂) (hc : T.g c = 0) :
    ∃ x : S.X₂, S.g x = 0 ∧ ∃ y : T.X₁, T.f y = c - φ.τ₂ x := by
  have := (ShortComplex.quasiIso_iff φ).mp h
  let z := T.moduleCatCyclesIso.inv ⟨c, hc⟩
  obtain ⟨a, ha⟩ := (ModuleCat.epi_iff_surjective
    (S.homologyπ ≫ ShortComplex.homologyMap φ)).mp inferInstance (T.homologyπ z)
  refine ⟨S.iCycles a, ?_, (T.moduleCat_pOpcycles_eq_iff _ _).mp ?_⟩
  · exact DFunLike.congr_fun (congrArg ModuleCat.Hom.hom S.iCycles_g) a
  · have eq := congrArg (fun b ↦ T.homologyι b) ha
    change (S.homologyπ ≫ ShortComplex.homologyMap φ ≫ T.homologyι) a =
      (T.homologyπ ≫ T.homologyι) z at eq
    rw [ShortComplex.π_homologyMap_ι, ShortComplex.homology_π_ι] at eq
    have hz : T.iCycles z = c := T.moduleCatCyclesIso_inv_iCycles_apply ⟨c, hc⟩
    simpa only [ConcreteCategory.comp_apply, hz] using eq.symm

variable {P : Type u} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]

theorem exists_order_cycle [Finite P] (n : ℕ) (c : ConcreteChain R P (n + 1))
    (hc : concreteBoundary R P n c = 0) :
    ∃ x : ChainSpace R P (n + 2), boundary R P (n + 1) x = 0 ∧
      ∃ y : ConcreteChain R P (n + 2),
        concreteBoundary R P (n + 1) y = c - compareChain R P (n + 1) x := by
  have := quasiIso_comparison R P
  have h := (quasiIsoAt_iff' (comparison R P) (n + 2) (n + 1) n (by simp) (by simp)).mp
    inferInstance
  obtain ⟨x, hx, y, hy⟩ := lift_cycle R _ h c (by
    change (concreteSingularChainComplex R P).d (n + 1) n c = 0
    rwa [concreteSingularChainComplex_d_succ])
  refine ⟨x, ?_, y, ?_⟩
  · change (orderChainComplex R P).d (n + 1) n x = 0 at hx
    rwa [orderChainComplex_d] at hx
  · change (concreteSingularChainComplex R P).d (n + 2) (n + 1) y =
      c - (comparison R P).f (n + 1) x at hy
    rwa [concreteSingularChainComplex_d_succ, comparison_f] at hy

/-- On a poset with finite open neighbourhoods, exactness of the order chains
in a positive degree implies vanishing of singular homology in that degree. -/
theorem subsingleton_of_locally_finite
    (hfin : ∀ x : P, ∃ V : Set P, IsOpen V ∧ x ∈ V ∧ V.Finite) (n : ℕ)
    (h : LinearMap.ker (boundary R P (n + 1)) ≤ LinearMap.range (boundary R P (n + 2))) :
    Subsingleton (SingularHomology R P (n + 1)) := by
  refine FiniteT0.subsingleton_of_finite_cycles hfin R n ?_
  intro W _ c hc
  obtain ⟨x, hx, y, hy⟩ := exists_order_cycle R n c hc
  let i := OrderHomology.inclSub W
  let j : C(W, P) := ⟨i, continuous_subtypeVal⟩
  obtain ⟨b, hb⟩ := h (show mapChainSpace R i (n + 2) x ∈
      LinearMap.ker (boundary R P (n + 1)) by
    rw [LinearMap.mem_ker, boundary_mapChainSpace, hx, map_zero])
  refine ⟨concreteMapChain R j (n + 2) y + compareChain R P (n + 2) b, ?_⟩
  rw [map_add, ← LinearMap.comp_apply, concreteBoundary_comp_mapChain,
    LinearMap.comp_apply, hy, map_sub, ← LinearMap.comp_apply (concreteBoundary R P (n + 1)),
    concreteBoundary_comp_compareChain, LinearMap.comp_apply, hb,
    ← LinearMap.comp_apply (compareChain R P (n + 1)), compareChain_naturality R i
      continuous_subtypeVal, LinearMap.comp_apply]
  exact sub_add_cancel _ _

assert_standard_axioms subsingleton_of_locally_finite

end TopologyByExample.OrderHomologyR
