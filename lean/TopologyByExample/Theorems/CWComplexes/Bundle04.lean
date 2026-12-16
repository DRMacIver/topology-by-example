/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Nat.Factorization.Induction
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.Topology.Homotopy.HSpaces
public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWComplexes.Bundle06
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.General.Bundle30
public import TopologyByExample.Theorems.AlgebraicTopology.Hurewicz
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexes.Bundle01
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.CWComplexes.Bundle03
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Connectedness.Bundle10
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
import all TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
public import TopologyByExample.Theorems.Polish.Bundle17
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# `TopologyByExample.Theorems.CWComplexes.Bundle04`

Consolidated from 32 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CWAbelian
section _Consolidated_001

/-!
# Abelian fundamental groups of rationally acyclic spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- Finite generation turns the torsion in positive degrees into finite groups. -/
theorem rationallyAcyclic_finite_homology [RationallyAcyclicSpace X]
    [h : FinitelyGeneratedHomologySpace X] (m : ℕ) :
    Finite (SingularHomology ℤ X (m + 1)) := by
  have hfg := h.fg (m + 1)
  have heq : (SingularHomology ℤ X (m + 1)).isModule =
      AddCommGroup.toIntModule _ := Subsingleton.elim _ _
  rw [heq] at hfg
  have := Module.Finite.iff_addGroup_fg.mp hfg
  exact AddCommGroup.finite_of_fg_isAddTorsion _ (rationallyAcyclic_homology_torsion m)

/-- In degree one this gives finiteness of the fundamental group when it is abelian. -/
theorem rationallyAcyclic_fgHomology_abelian_finiteFundamentalGroup
    [h : RationallyAcyclicSpace X] [FinitelyGeneratedHomologySpace X]
    [AbelianFundamentalGroupSpace X] : FiniteFundamentalGroupSpace X := by
  have := h.pathConnected
  have := rationallyAcyclic_finite_homology (X := X) 0
  refine ⟨fun x ↦ ?_⟩
  exact Finite.of_equiv _ (Multiplicative.ofAdd.trans
    (abelianFundamentalGroupMulEquivH1 x).symm.toEquiv)

end TopologyByExample.CWComplexes

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWCoverEulerTransfer
section _Consolidated_002

/-!
# Transfer for finite coverings by a group action

On a singular simplex downstairs, the transfer sums all lifts, obtained by
translating a single lift. On homology the composite of projection and transfer
is the sum of the actions. When all actions are homotopic to the identity,
this composite acts by the order of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes.CoverTransfer

universe u

variable {E B G : Type u} [TopologicalSpace E] [TopologicalSpace B] [Group G]
    [MulAction G E] {q : E → B} (hq : IsQuotientCoveringMap q G)

private abbrev S (X : Type u) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

private abbrev Cn (X : Type u) [TopologicalSpace X] (n : ℕ) := ConcreteChain ℚ X n


private def π (n : ℕ) (s : S E n) : S B n :=
  (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)).comp s

private theorem onto (n : ℕ) : Function.Surjective (π hq n) := by
  intro s
  obtain ⟨x, ⟨H⟩⟩ := id_nullhomotopic (StdSimplex ℝ (Fin (n + 1)))
  obtain ⟨y, hy⟩ := hq.surjective (s x)
  let F := s.comp H.symm.toContinuousMap
  let g := ContinuousMap.const (StdSimplex ℝ (Fin (n + 1))) y
  have h0 (a) : F (0, a) = q (g a) := (congrArg s (H.symm.map_zero_left a)).trans hy.symm
  let L := hq.isCoveringMap.liftHomotopy F g h0
  refine ⟨⟨fun a ↦ L (1, a), by fun_prop⟩, ContinuousMap.ext fun a ↦ ?_⟩
  exact (congrFun (hq.isCoveringMap.liftHomotopy_lifts F g h0) (1, a)).trans
    (congrArg s (H.symm.map_one_left a))

variable [ContinuousConstSMul G E]

private theorem orbit (n : ℕ) (a b : S E n) : π hq n a = π hq n b ↔ ∃ g : G, g • b = a := by
  constructor
  · intro h
    let x : StdSimplex ℝ (Fin (n + 1)) := .single 0
    obtain ⟨g, hg⟩ := hq.apply_eq_iff_mem_orbit.mp (DFunLike.congr_fun h x)
    refine ⟨g, DFunLike.coe_injective (hq.isCoveringMap.eq_of_comp_eq
      (g • b).continuous a.continuous (funext fun z ↦ ?_) x hg)⟩
    exact (hq.map_smul g).trans (DFunLike.congr_fun h.symm z)
  · rintro ⟨g, rfl⟩
    exact ContinuousMap.ext fun _ ↦ hq.map_smul g

private def action (g : G) : C(E, E) := ⟨(g • ·), continuous_const_smul g⟩

private def projection : C(E, B) := ⟨q, hq.isCoveringMap.continuous⟩

omit [ContinuousConstSMul G E] in
private theorem project_surj (n : ℕ) :
    Function.Surjective (concreteMapChain ℚ (projection hq) n) := by
  intro z
  refine ⟨z.mapDomain (Function.surjInv (onto hq n)), ?_⟩
  change Finsupp.mapDomain (π hq n) _ = _
  rw [← Finsupp.mapDomain_comp, Function.comp_surjInv, Finsupp.mapDomain_id]

variable [Fintype G]

private def lift (n : ℕ) : Cn B n →ₗ[ℚ] Cn E n :=
  (∑ g : G, concreteMapChain ℚ (action (E := E) g) n).comp
    (Finsupp.lmapDomain ℚ ℚ (Function.surjInv (onto hq n)))

private theorem lift_project (n : ℕ) (z : Cn E n) :
    lift hq n (concreteMapChain ℚ (projection hq) n z) =
      ∑ g : G, concreteMapChain ℚ (action g) n z := by
  refine Finsupp.induction_linear z (by simp) (fun x y hx hy ↦ by
    simp only [map_add, hx, hy, Finset.sum_add_distrib]) fun s r ↦ ?_
  simp only [lift, LinearMap.comp_apply, Finsupp.lmapDomain_apply, concreteMapChain_single,
    Finsupp.mapDomain_single, LinearMap.sum_apply]
  obtain ⟨a, ha⟩ := (orbit hq n _ s).mp (Function.surjInv_eq (onto hq n) (π hq n s))
  change ∑ g : G, Finsupp.single ((action g).comp (Function.surjInv (onto hq n)
    (π hq n s))) r = _
  rw [← ha]
  refine Eq.trans ?_ (Equiv.sum_comp (Equiv.mulRight a)
    (fun g ↦ Finsupp.single ((action g).comp s) r))
  refine Finset.sum_congr rfl fun g _ ↦ ?_
  have he : (action g).comp (a • s) = (action (g * a)).comp s :=
    ContinuousMap.ext fun t ↦ (mul_smul g a (s t)).symm
  rw [he]
  rfl

private def transfer : concreteSingularChainComplex ℚ B ⟶ concreteSingularChainComplex ℚ E where
  f n := ModuleCat.ofHom (lift hq n)
  comm' i j hij := by
    change j + 1 = i at hij
    subst i
    rw [concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    change (concreteBoundary ℚ E j).comp (lift hq (j+1)) =
      (lift hq j).comp (concreteBoundary ℚ B j)
    apply LinearMap.ext
    intro z
    obtain ⟨x, rfl⟩ := project_surj hq (j+1) z
    have d (f : C(E, B)) := LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ f j) x
    simp only [LinearMap.comp_apply] at d ⊢
    rw [lift_project, map_sum, d, lift_project]
    exact Finset.sum_congr rfl fun g _ ↦
      LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ (action g) j) x

private theorem project_transfer :
    concreteSingularChainMap ℚ (projection hq) ≫ transfer hq =
      ∑ g : G, concreteSingularChainMap ℚ (action (E := E) g) := by
  ext n : 2
  have he := (HomologicalComplex.eval (ModuleCat.{u} ℚ) (ComplexShape.down ℕ) n).map_sum
    (fun g : G ↦ concreteSingularChainMap ℚ (action (E := E) g)) Finset.univ
  rw [show (∑ g : G, concreteSingularChainMap ℚ (action (E := E) g)).f n =
    ∑ g : G, (concreteSingularChainMap ℚ (action (E := E) g)).f n from he]
  rw [ModuleCat.hom_sum]
  apply LinearMap.ext
  intro z
  rw [LinearMap.sum_apply]
  exact lift_project hq n z

private theorem action_homology (f : C(E, E)) (hf : f.Homotopic (ContinuousMap.id E)) (n : ℕ) :
    HomologicalComplex.homologyMap (concreteSingularChainMap ℚ f) n = 𝟙 _ := by
  rw [← cancel_epi (singularHomologyIsoConcrete ℚ E n).hom,
    ← singularHomologyIsoConcrete_naturality]
  change singularHomologyMap ℚ f n ≫ _ = _
  rw [singularHomologyMap_congr_homotopic ℚ hf n, singularHomologyMap_id,
    Category.id_comp, Category.comp_id]

omit [Fintype G] in
include hq in
/-- A path-connected finite regular cover of a rationally acyclic space is rationally
acyclic if every deck translation is homotopic to the identity. -/
theorem acyclic [Finite G] [PathConnectedSpace E] [hB : RationallyAcyclicSpace B]
    (hh : ∀ g : G, (⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).Homotopic
      (ContinuousMap.id E)) : RationallyAcyclicSpace E := by
  let := Fintype.ofFinite G
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  let H := HomologicalComplex.homologyFunctor (ModuleCat.{u} ℚ) (ComplexShape.down ℕ) n
  have h₀ := hB.vanish n hn
  have : Subsingleton (H.obj (concreteSingularChainComplex ℚ B)) :=
    (singularHomologyIsoConcrete ℚ B n).toLinearEquiv.symm.toEquiv.subsingleton
  have hz : H.map (concreteSingularChainMap ℚ (projection hq)) = 0 := by
    ext
    exact Subsingleton.elim _ _
  have he : (0 : H.obj (concreteSingularChainComplex ℚ E) ⟶ _) =
      Fintype.card G • 𝟙 (H.obj (concreteSingularChainComplex ℚ E)) := by
    have h (g : G) : H.map (concreteSingularChainMap ℚ (action (E := E) g)) = 𝟙 _ :=
      action_homology _ (hh g) n
    have e := congrArg H.map (project_transfer hq)
    rw [H.map_comp, hz, Limits.zero_comp, H.map_sum] at e
    simpa only [h, Finset.sum_const, Finset.card_univ] using e
  have : Subsingleton (H.obj (concreteSingularChainComplex ℚ E)) := by
    refine ⟨fun x y ↦ ?_⟩
    have ha (a : H.obj (concreteSingularChainComplex ℚ E)) : 0 = Fintype.card G • a := by
      simpa using congrArg (fun f : H.obj (concreteSingularChainComplex ℚ E) ⟶
        H.obj (concreteSingularChainComplex ℚ E) ↦ f a) he
    have h := (ha x).symm.trans (ha y)
    have hr : (Fintype.card G : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    apply smul_right_injective _ hr
    simpa only [Nat.cast_smul_eq_nsmul] using h
  have : Subsingleton ((concreteSingularChainComplex ℚ E).homology n) := this
  exact (singularHomologyIsoConcrete ℚ E n).toLinearEquiv.toEquiv.subsingleton

end TopologyByExample.CWComplexes.CoverTransfer

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWCoverEulerHSpace
section _Consolidated_003

/-!
# A rationally acyclic compact CW H-space is simply connected

Lift a family of left multiplications along a path joining two points over the
unit. The unit homotopies identify the endpoints of the lifted family up to
homotopy with the identity and a deck transformation. The transfer and Euler
characteristic then force a finite universal covering to have one sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped HSpaces unitInterval

namespace TopologyByExample.CWComplexes

universe u

variable {E X : Type u} [TopologicalSpace E] [TopologicalSpace X] {q : E → X}

private lemma lift_unit (hp : IsCoveringMap q) {x : X} {f : C(X, X)}
    (H : f.HomotopyRel (ContinuousMap.id X) {x}) :
    ∃ A : C(E, E), A.Homotopic (ContinuousMap.id E) ∧
      (∀ y, q (A y) = f (q y)) ∧ ∀ y, q y = x → A y = y := by
  let F : C(I × E, X) := ⟨fun p ↦ H.symm (p.1, q p.2),
    H.symm.continuous.comp (continuous_fst.prodMk (hp.continuous.comp continuous_snd))⟩
  have h0 (y : E) : F (0, y) = q (ContinuousMap.id E y) :=
    H.symm.toHomotopy.map_zero_left _
  let L := hp.liftHomotopy F (ContinuousMap.id E) h0
  have hl (t : I) (y : E) : q (L (t, y)) = H.symm (t, q y) :=
    congrFun (hp.liftHomotopy_lifts F _ h0) (t, y)
  refine ⟨⟨fun y ↦ L (1, y), by fun_prop⟩, ContinuousMap.Homotopic.symm ⟨{
    toContinuousMap := L
    map_zero_left := hp.liftHomotopy_zero F _ h0
    map_one_left := fun _ ↦ rfl }⟩,
    fun y ↦ (hl 1 y).trans (H.symm.toHomotopy.map_one_left _), fun y hy ↦ ?_⟩
  have hh : (fun t : I ↦ L (t, y)) = fun _ ↦ y := by
    refine hp.eq_of_comp_eq (by fun_prop) continuous_const (funext fun t ↦ ?_) 0
      (hp.liftHomotopy_zero F _ h0 y)
    exact (hl t y).trans (H.symm.eq_fst t hy)
  exact congrFun hh 1

/-- A deck transformation of a path-connected covering of an H-space is
homotopic to the identity. -/
theorem hSpace_deck_homotopic [HSpace X] [PathConnectedSpace E] (hp : IsCoveringMap q)
    (a : E) (ha : q a = HSpace.e) (d : C(E, E)) (hd : ∀ y, q (d y) = q y) :
    d.Homotopic (ContinuousMap.id E) := by
  obtain ⟨A, hA, hqA, hfixA⟩ := lift_unit hp HSpace.eHmul
  obtain ⟨D, _, hqD, hfixD⟩ := lift_unit hp HSpace.hmulE
  let γ := PathConnectedSpace.somePath a (d a)
  let F : C(I × E, X) := ⟨fun p ↦ q (γ p.1) ⋀ q p.2,
    HSpace.hmul.continuous.comp ((hp.continuous.comp (γ.continuous.comp continuous_fst)).prodMk
      (hp.continuous.comp continuous_snd))⟩
  have h0 (y : E) : F (0, y) = q (A y) := by
    change (q (γ 0) ⋀ q y) = _
    rw [γ.source, ha, hqA]
    rfl
  let L := hp.liftHomotopy F A h0
  have hl (t : I) (y : E) : q (L (t, y)) = q (γ t) ⋀ q y :=
    congrFun (hp.liftHomotopy_lifts F _ h0) (t, y)
  have he : (fun t : I ↦ L (t, a)) = fun t ↦ D (γ t) := by
    refine hp.eq_of_comp_eq (by fun_prop) (by fun_prop) (funext fun t ↦ ?_) 0 ?_
    · simp only [Function.comp_apply, hl, ha, hqD]
      rfl
    · rw [γ.source]
      exact (hp.liftHomotopy_zero F _ h0 a).trans ((hfixA a ha).trans (hfixD a ha).symm)
  have hend : (fun y ↦ L (1, y)) = d.comp A := by
    refine hp.eq_of_comp_eq (by fun_prop) (d.comp A).continuous (funext fun y ↦ ?_) a ?_
    · simp only [Function.comp_apply, hl, γ.target, ContinuousMap.comp_apply, hd, ha, hqA]
      rfl
    · rw [congrFun he 1, γ.target, hfixD (d a) ((hd a).trans ha), ContinuousMap.comp_apply,
        hfixA a ha]
  have hh : A.Homotopic (d.comp A) := ⟨{
    toContinuousMap := L
    map_zero_left := hp.liftHomotopy_zero F _ h0
    map_one_left := congrFun hend }⟩
  exact (ContinuousMap.Homotopic.comp (.refl d) hA.symm).trans (hh.symm.trans hA)

/-- Every path-connected finite regular cover of a compact rationally acyclic
CW H-space has trivial deck group. -/
theorem hSpace_cover_subsingleton [HSpace X] [CWComplexSpace X] [CompactSpace X]
    [RationallyAcyclicSpace X] [PathConnectedSpace E] {G : Type u} [Group G] [Finite G]
    [MulAction G E] (hq : IsQuotientCoveringMap q G) : Subsingleton G := by
  classical
  let := Fintype.ofFinite G
  have := hq.toContinuousConstSMul
  obtain ⟨a, ha⟩ := hq.surjective HSpace.e
  have : RationallyAcyclicSpace E := CoverTransfer.acyclic hq fun g ↦
    hSpace_deck_homotopic hq.isCoveringMap a ha _ (fun _ ↦ hq.map_smul g)
  have he : Fintype.card G = 1 := by
    apply covering_acyclic_card_one hq.isCoveringMap
    intro x
    obtain ⟨y, hy⟩ := hq.surjective x
    exact ⟨(hq.fiberEquivGroup ⟨y, hy⟩).trans (Fintype.equivFin G)⟩
  exact Fintype.card_le_one_iff_subsingleton.mp he.le

/-- A rationally acyclic compact CW complex admitting an H-space structure
is simply connected. -/
theorem cw_rationallyAcyclic_hSpace_simplyConnected [CWComplexSpace X] [CompactSpace X]
    [h : RationallyAcyclicSpace X] [hH : AdmitsHSpaceStructure X] : SimplyConnectedSpace X := by
  have := h.pathConnected
  have := cw_locallyPathConnected (X := X)
  have := cw_compact_finitelyGeneratedHomology (X := X)
  have := pathConnected_admitsHSpaceStructure_abelianFundamentalGroup (X := X)
  have hf := rationallyAcyclic_fgHomology_abelian_finiteFundamentalGroup (X := X)
  obtain ⟨hs⟩ := hH.out
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨inferInstance, fun x γ ↦ ?_⟩
  have := hf.out x
  have : Finite (FundamentalGroup X x)ᵐᵒᵖ := Finite.of_equiv _ MulOpposite.opEquiv
  have := hSpace_cover_subsingleton
    (PathCover.quotientCover (x := x) cw_compact_semilocallySimple)
  have : Subsingleton (FundamentalGroup X x) := MulOpposite.opEquiv.subsingleton
  have he : (.of ⟦γ⟧ : FundamentalGroup X x) = (1 : FundamentalGroup X x) := Subsingleton.elim _ _
  exact Quotient.exact (congrArg CategoryTheory.End.asHom he)

end TopologyByExample.CWComplexes

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWCyclicHomology
section _Consolidated_004

/-!
# Unbounded homology of a cyclic quotient of a contractible space

Lift singular simplices to the covering space and use the periodic resolution of a
finite cyclic group directly on chains. Starting with a path from a point to its
translate, alternating the norm and the generator difference advances a nonzero
homology class by two degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u

/-- In a degree with trivial singular homology every concrete cycle bounds. -/
theorem concrete_boundary_exists {X : Type u} [TopologicalSpace X] {R : Type} [CommRing R]
    {n : ℕ} [Subsingleton (SingularHomology R X (n + 1))]
    (z : ConcreteChain R X (n + 1)) (hz : concreteBoundary R X n z = 0) :
    z ∈ LinearMap.range (concreteBoundary R X (n + 1)) := by
  have : Subsingleton (ConcreteHSucc R X n) :=
    (singularHomologySuccEquivConcrete R X n).symm.toEquiv.subsingleton
  have he := (concreteHSucc_mk_eq_iff R n ⟨z, hz⟩ 0).mp (Subsingleton.elim _ _)
  simpa using he

namespace CyclicChains

variable {E B G : Type u} [TopologicalSpace E] [TopologicalSpace B] [Group G]
    [MulAction G E] {q : E → B} (hq : IsQuotientCoveringMap q G)

private abbrev S (X : Type u) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

private abbrev Cn (X : Type u) [TopologicalSpace X] (n : ℕ) := ConcreteChain ℤ X n

private abbrev d {X : Type u} [TopologicalSpace X] (n : ℕ) := concreteBoundary ℤ X n

private def π (n : ℕ) (s : S E n) : S B n :=
  (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)).comp s

private theorem onto (n : ℕ) : Function.Surjective (π hq n) := by
  intro s
  obtain ⟨x, ⟨H⟩⟩ := id_nullhomotopic (StdSimplex ℝ (Fin (n + 1)))
  obtain ⟨y, hy⟩ := hq.surjective (s x)
  let F := s.comp H.symm.toContinuousMap
  let g := ContinuousMap.const (StdSimplex ℝ (Fin (n + 1))) y
  have h0 (a) : F (0, a) = q (g a) := (congrArg s (H.symm.map_zero_left a)).trans hy.symm
  let L := hq.isCoveringMap.liftHomotopy F g h0
  refine ⟨⟨fun a ↦ L (1, a), by fun_prop⟩, ContinuousMap.ext fun a ↦ ?_⟩
  exact (congrFun (hq.isCoveringMap.liftHomotopy_lifts F g h0) (1, a)).trans
    (congrArg s (H.symm.map_one_left a))

variable [ContinuousConstSMul G E]

private theorem orbit (n : ℕ) (a b : S E n) : π hq n a = π hq n b ↔ ∃ g : G, g • b = a := by
  constructor
  · intro h
    let x : StdSimplex ℝ (Fin (n + 1)) := .single 0
    obtain ⟨g, hg⟩ := hq.apply_eq_iff_mem_orbit.mp (DFunLike.congr_fun h x)
    refine ⟨g, DFunLike.coe_injective (hq.isCoveringMap.eq_of_comp_eq
      (g • b).continuous a.continuous (funext fun z ↦ ?_) x hg)⟩
    exact (hq.map_smul g).trans (DFunLike.congr_fun h.symm z)
  · rintro ⟨g, rfl⟩
    exact ContinuousMap.ext fun _ ↦ hq.map_smul g

omit [ContinuousConstSMul G E] in
private theorem d_project (n : ℕ) (z : Cn E (n + 1)) :
    d n (project (π hq (n + 1)) z) = project (π hq n) (d n z) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain ℤ
    (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)) n) z

private theorem d_translate (n : ℕ) (z : Cn E (n + 1)) (g : G) :
    d n (translate g z) = translate g (d n z) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain ℤ
    (⟨(g • ·), continuous_const_smul g⟩ : C(E, E)) n) z

private theorem d_diff (n : ℕ) (z : Cn E (n + 1)) (g : G) :
    d n (diff g z) = diff g (d n z) := by
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, d_translate]

private theorem d_norm [Fintype G] (n : ℕ) (z : Cn E (n + 1)) :
    d n (norm G z) = norm G (d n z) := by
  simp only [norm, LinearMap.sum_apply, map_sum, d_translate]

private theorem dd (n : ℕ) (z : Cn E (n + 2)) : d n (d (n + 1) z) = 0 :=
  LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℤ E n) z

section FiniteAction

variable [Fintype G] {g : G} (hg : ∀ t : G, t ∈ Submonoid.powers g)

include hg in
private theorem descend {n : ℕ} (z : Cn E (n + 1)) (a : Cn E n)
    (hz : d n z = diff g a)
    (hb : project (π hq (n + 1)) z ∈ LinearMap.range (d (X := B) (n + 1))) :
    ∃ b : Cn E (n + 1), ∃ y : Cn E n, a = d n b + norm G y := by
  obtain ⟨c, hc⟩ := hb
  obtain ⟨l, rfl⟩ := project_surjective _ (onto hq (n + 2)) c
  have h0 : project (π hq (n + 1)) (z - d (n + 1) l) = 0 := by
    rw [map_sub, ← d_project, hc, sub_self]
  obtain ⟨b, hb⟩ := ker_project hg _ (orbit hq _) (onto hq _) h0
  have he : diff g (a - d n b) = 0 := by
    rw [map_sub, ← d_diff, hb, map_sub, dd, sub_zero, hz, sub_self]
  have := hq.isCancelSMul
  have : IsCancelSMul G (S E n) :=
    ⟨fun i j s h ↦ IsCancelSMul.right_cancel i j (s (.single 0))
      (DFunLike.congr_fun h (.single 0))⟩
  obtain ⟨y, hy⟩ := ker_diff hg _ (orbit hq _) (onto hq _) he
  exact ⟨b, y, by rw [hy, add_sub_cancel]⟩

private def aug : Cn E 0 →ₗ[ℤ] ℤ := Finsupp.lsum ℤ fun _ ↦ LinearMap.id

private theorem aug_d (x : Cn E 1) : aug (d 0 x) = 0 := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, map_add, ha, hb, add_zero]
  | single s c =>
    unfold d
    rw [concreteBoundary_zero_single, map_sub]
    simp [aug]

private theorem aug_norm (x : Cn E 0) : aug (norm G x) = Fintype.card G • aug x := by
  have ha (g : G) : aug (translate g x) = aug x := by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add, ha, hb, map_add]
    | single s c => simp [translate, Finsupp.lmapDomain_apply, aug]
  simp [norm, LinearMap.sum_apply, ha]

private def Detected (n : ℕ) (g : G) : Prop :=
  ∃ z : Cn E (n + 1), (∃ a, d n z = diff g a) ∧
    project (π hq (n + 1)) z ∉ LinearMap.range (d (X := B) (n + 1))

end FiniteAction

variable [ContractibleSpace E] {g : G} (hg : ∀ t : G, t ∈ Submonoid.powers g)

include hg in
private theorem start [Finite G] [Nontrivial G] : Detected hq 0 g := by
  let := Fintype.ofFinite G
  obtain ⟨x⟩ := (inferInstance : Nonempty E)
  let a : Cn E 0 := Finsupp.single (constSimplex 0 x) 1
  let z := pathChain (PathConnectedSpace.somePath x (g • x))
  have hz : d 0 z = diff g a := by
    rw [show d 0 z = _ from concreteBoundary_zero_pathChain _]
    simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, a, translate,
      Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
    rfl
  refine ⟨z, ⟨a, hz⟩, fun hb ↦ ?_⟩
  obtain ⟨b, y, h⟩ := descend hq hg z a hz hb
  have ha : aug a = 1 := by simp [a, aug]
  rw [h, map_add, aug_d, zero_add, aug_norm, nsmul_eq_mul] at ha
  have hdiv : (Fintype.card G : ℤ) ∣ 1 := ⟨_, ha.symm⟩
  have hn := Int.natCast_dvd_natCast.mp (show (Fintype.card G : ℤ) ∣ (↑(1 : ℕ) : ℤ) by
    simpa using hdiv)
  exact (Fintype.one_lt_card (α := G)).ne' (Nat.eq_one_of_dvd_one hn)

include hg in
private theorem step [Finite G] {n : ℕ} (h : Detected hq n g) : Detected hq (n + 2) g := by
  let := Fintype.ofFinite G
  obtain ⟨z, ⟨a, ha⟩, hn⟩ := h
  have : Subsingleton (SingularHomology ℤ E (n + 1)) :=
    contractible_singularHomology_subsingleton ℤ (Nat.succ_pos _)
  obtain ⟨b, hb⟩ := concrete_boundary_exists (norm G z) (by
    change d n (norm G z) = 0
    rw [d_norm, ha, norm_diff])
  have : Subsingleton (SingularHomology ℤ E (n + 2)) :=
    contractible_singularHomology_subsingleton ℤ (Nat.succ_pos _)
  change d (n + 1) b = norm G z at hb
  obtain ⟨w, hw⟩ := concrete_boundary_exists (diff g b) (by
    change d (n + 1) (diff g b) = 0
    rw [d_diff, hb, diff_norm])
  refine ⟨w, ⟨b, hw⟩, fun hw' ↦ ?_⟩
  obtain ⟨c, y, he⟩ := descend hq hg w b hw hw'
  rw [he, map_add, dd, zero_add, d_norm] at hb
  have hp := congrArg (project (π hq (n + 1))) hb
  rw [project_norm _ (orbit hq _), project_norm _ (orbit hq _)] at hp
  apply hn
  exact ⟨project (π hq (n + 2)) y, (d_project hq _ _).trans
    (nsmul_right_injective Fintype.card_ne_zero hp)⟩

omit [ContractibleSpace E] in
private theorem nontrivial_of_detected {n : ℕ} (h : Detected hq n g) :
    Nontrivial (SingularHomology ℤ B (n + 1)) := by
  obtain ⟨z, ⟨a, ha⟩, hn⟩ := h
  by_contra! hsub
  apply hn
  apply concrete_boundary_exists
  change d n (project (π hq (n + 1)) z) = 0
  rw [d_project, ha]
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub,
    project_translate _ (orbit hq _), sub_self]

end CyclicChains

open CyclicChains

/-- A contractible space modulo a nontrivial finite cyclic covering action has
nonzero integral homology in arbitrarily high degrees. -/
theorem cyclic_quotient_unbounded {E B G : Type u} [TopologicalSpace E] [TopologicalSpace B]
    [ContractibleSpace E] [Group G] [Finite G] [IsCyclic G] [Nontrivial G] [MulAction G E]
    {q : E → B} (hq : IsQuotientCoveringMap q G) (N : ℕ) :
    ∃ n > N, Nontrivial (SingularHomology ℤ B n) := by
  have := hq.toContinuousConstSMul
  obtain ⟨g, hg⟩ := IsCyclic.exists_monoid_generator (α := G)
  have h (k : ℕ) : Detected hq (k * 2) g := by
    induction k with
    | zero => exact start hq hg
    | succ k ih => rw [Nat.succ_mul]; exact step hq hg ih
  exact ⟨N * 2 + 1, by omega, nontrivial_of_detected hq (h N)⟩

end TopologyByExample.CWComplexes

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CWCoverEulerMod
section _Consolidated_005

/-!
# Detecting torsion in homology by reducing modulo primes

If every cycle modulo a prime is a boundary, every integral homology class
in that degree is divisible by the prime. A finite abelian group divisible
by all primes is trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes

open Convexity

variable {X : Type*} [TopologicalSpace X]

private def reduce (p n : ℕ) : ConcreteChain ℤ X n →ₗ[ℤ] ConcreteChain (ZMod p) X n :=
  Finsupp.mapRange.linearMap (Int.castAddHom (ZMod p)).toIntLinearMap

private lemma reduce_single (p n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), X)) (r : ℤ) :
    reduce p n (Finsupp.single s r) = Finsupp.single s (r : ZMod p) := by
  simp [reduce, Finsupp.mapRange_single]

private lemma reduce_d (p n : ℕ) (c : ConcreteChain ℤ X (n + 1)) :
    concreteBoundary (ZMod p) X n (reduce p (n + 1) c) =
      reduce p n (concreteBoundary ℤ X n c) := by
  refine Finsupp.induction_linear c (by simp) (fun a b ha hb ↦ by simp [ha, hb]) fun s r ↦ ?_
  simp only [reduce_single, concreteBoundary_single, map_sum, map_zsmul]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp only [Finsupp.smul_single, smul_eq_mul, zsmul_eq_mul, Int.cast_pow, Int.cast_neg,
    Int.cast_one]

private lemma reduce_onto (p n : ℕ) : Function.Surjective (reduce (X := X) p n) :=
  Finsupp.mapRange_surjective ((↑) : ℤ → ZMod p) (Int.cast_zero) ZMod.intCast_surjective

private lemma reduce_ker (p n : ℕ) (c : ConcreteChain ℤ X n) (hc : reduce p n c = 0) :
    ∃ z, c = p • z := by
  refine ⟨c.mapRange (fun r ↦ r / (p : ℤ)) (Int.zero_ediv _), ?_⟩
  ext s
  have h : (c s : ZMod p) = 0 := DFunLike.congr_fun hc s
  have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h
  rw [Finsupp.smul_apply, Finsupp.mapRange_apply, nsmul_eq_mul, Int.mul_ediv_cancel' hd]

/-- If homology modulo `p` vanishes, integral homology in the same positive
degree is divisible by `p`. -/
theorem homology_divisible_of_mod_zero (p m : ℕ) (hp : p ≠ 0)
    [Subsingleton (SingularHomology (ZMod p) X (m + 1))] (x : ConcreteHSucc ℤ X m) :
    ∃ y, p • y = x := by
  obtain ⟨⟨z, hz⟩, rfl⟩ := Submodule.Quotient.mk_surjective (concreteBSucc ℤ X m) x
  obtain ⟨w, hw⟩ := concrete_boundary_exists (reduce p (m + 1) z)
    (by rw [reduce_d, LinearMap.mem_ker.mp hz, map_zero])
  obtain ⟨a, rfl⟩ := reduce_onto p _ w
  have hh : reduce p (m + 1) (z - concreteBoundary ℤ X (m + 1) a) = 0 := by
    rw [map_sub, ← reduce_d, hw, sub_self]
  obtain ⟨b, hb⟩ := reduce_ker p _ _ hh
  have hc : concreteBoundary ℤ X m b = 0 := by
    apply nsmul_right_injective hp
    change p • concreteBoundary ℤ X m b = p • (0 : ConcreteChain ℤ X m)
    have hdd : concreteBoundary ℤ X m (concreteBoundary ℤ X (m + 1) a) = 0 :=
      LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℤ X m) a
    rw [← map_nsmul, ← hb, map_sub, LinearMap.mem_ker.mp hz, hdd, sub_zero, smul_zero]
  refine ⟨(concreteBSucc ℤ X m).mkQ ⟨b, hc⟩, ?_⟩
  rw [← map_nsmul, Submodule.mkQ_apply, eq_comm, concreteHSucc_mk_eq_iff]
  refine ⟨a, ?_⟩
  change concreteBoundary ℤ X (m + 1) a = z - p • b
  rw [← hb, sub_sub_cancel]

private lemma divisible_zero {A : Type*} [AddCommGroup A] [Finite A]
    (h : ∀ p : ℕ, p.Prime → ∀ x : A, ∃ y, p • y = x) : Subsingleton A := by
  have hd : ∀ n : ℕ, n ≠ 0 → ∀ x : A, ∃ y, n • y = x := by
    refine Nat.recOnMul (fun hn ↦ (hn rfl).elim) (fun _ x ↦ ⟨x, one_smul _ _⟩)
      (fun p hp _ ↦ h p hp) ?_
    intro a b ha hb hn x
    obtain ⟨y, rfl⟩ := ha (left_ne_zero_of_mul hn) x
    obtain ⟨z, rfl⟩ := hb (right_ne_zero_of_mul hn) y
    exact ⟨z, mul_smul a b z⟩
  have h0 (x : A) : x = 0 := by
    obtain ⟨y, rfl⟩ := hd (Nat.card A) Nat.card_pos.ne' x
    exact card_nsmul_eq_zero'
  exact ⟨fun x y ↦ (h0 x).trans (h0 y).symm⟩

/-- For spaces with finitely generated homology, rational acyclicity together
with vanishing positive homology over all prime fields implies integral acyclicity. -/
theorem rationallyAcyclic_acyclic_of_mod_primes [h : RationallyAcyclicSpace X]
    [FinitelyGeneratedHomologySpace X]
    (hz : ∀ (p : ℕ) [Fact p.Prime] (m : ℕ), Subsingleton (SingularHomology (ZMod p) X (m + 1))) :
    AcyclicSpace X := by
  refine ⟨h.pathConnected, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have := rationallyAcyclic_finite_homology (X := X) m
  let e := singularHomologySuccEquivConcrete ℤ X m
  have : Finite (ConcreteHSucc ℤ X m) := Finite.of_equiv _ e.toEquiv
  have : Subsingleton (ConcreteHSucc ℤ X m) := by
    apply divisible_zero
    intro p hp
    have : Fact p.Prime := ⟨hp⟩
    have := hz p m
    exact homology_divisible_of_mod_zero p m hp.ne_zero
  exact e.toEquiv.subsingleton

end TopologyByExample.CWComplexes

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CWCylinders
section _Consolidated_006

/-!
# A cylinder over a nonempty compact CW complex is not homogeneous

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u


variable {X : Type u} [TopologicalSpace X]

private theorem stable_centre {N : ℕ} {U : Set X} (ho : IsOpen U)
    (e : ball (0 : Fin N → ℝ) 1 ≃ₜ U)
    (H : C(I × X, X)) (h : ∀ x, H (0, x) = x) :
    ∃ t : I, t ≠ 0 ∧ ∃ x, H (t, x) = (e ⟨0, mem_ball_self zero_lt_one⟩).val := by
  let a : (Fin N → I) → ball (0 : Fin N → ℝ) 1 := fun v ↦
    ⟨fun i ↦ (v i).val - 1 / 2, by
      rw [mem_ball, dist_pi_lt_iff zero_lt_one]
      intro i
      rw [Real.dist_eq, Pi.zero_apply, sub_zero, abs_lt]
      constructor <;> linarith [(v i).property.1, (v i).property.2]⟩
  have ha : Continuous a := (continuous_pi fun i ↦
    ((continuous_apply i).subtypeVal.sub continuous_const)).subtype_mk _
  let F (p : I × (Fin N → I)) := H (p.1, (e (a p.2)).val)
  have hF : Continuous F :=
    H.continuous.comp (continuous_fst.prodMk
      (continuous_subtypeVal.comp (e.continuous.comp (ha.comp continuous_snd))))
  let O : Set ((Fin N → I) × U) :=
    {p | ∀ i, |(a p.1).val i - (e.symm p.2).val i| < 1 / 2}
  have hO : IsOpen O := by
    simp only [O, ofPred_forall]
    apply isOpen_iInter_of_finite
    intro i
    apply isOpen_lt _ continuous_const
    exact (((continuous_apply i).comp (ha.comp continuous_fst).subtypeVal).sub
      ((continuous_apply i).comp (e.symm.continuous.comp continuous_snd).subtypeVal)).abs
  let R := (fun p ↦ (p.2, F p)) ⁻¹' (Prod.map id Subtype.val '' O)
  have hr : IsOpen R :=
    ((IsOpenMap.id.prodMap ho.isOpenMap_subtypeVal) O hO).preimage (continuous_snd.prodMk hF)
  have hsub : ({0} : Set I) ×ˢ univ ⊆ R := by
    rintro ⟨t, v⟩ ⟨ht, _⟩
    change t = 0 at ht
    subst t
    refine ⟨(v, e (a v)), fun i ↦ ?_, ?_⟩
    · simp
    · simp [F, h]
  obtain ⟨T, V, hT, _, h0, hV, hTV⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hr hsub
  obtain ⟨t, ht, ht0⟩ : ∃ t ∈ T, t ≠ 0 := by
    by_contra! hn
    have he : T = {0} := Subset.antisymm (fun _ ht ↦ hn _ ht) h0
    have hc : IsClopen T := ⟨he ▸ isClosed_singleton, hT⟩
    exact one_ne_zero (hn 1 (by rw [hc.eq_univ ⟨0, h0 rfl⟩]; trivial))
  have hs (v : Fin N → I) : ∃ y : U, (v, y) ∈ O ∧ y.val = F (t, v) := by
    obtain ⟨⟨w, y⟩, hy, he⟩ := hTV (mk_mem_prod ht (hV (mem_univ v)))
    have hw : w = v := congrArg Prod.fst he
    exact ⟨y, hw ▸ hy, congrArg Prod.snd he⟩
  choose y hy hy' using hs
  have hcy : Continuous y := continuous_induced_rng.mpr (by
    change Continuous (fun v ↦ (y v).val)
    simp_rw [hy']
    exact hF.comp (continuous_const.prodMk continuous_id))
  let g : (Fin N → I) → Fin N → I := fun v i ↦
    ⟨(v i).val - (e.symm (y v)).val i, by
      have hi : |(v i).val - 1 / 2 - (e.symm (y v)).val i| < 1 / 2 := hy v i
      rw [abs_lt] at hi
      constructor <;> linarith⟩
  have hg : Continuous g := continuous_pi fun i ↦
    ((continuous_apply i).subtypeVal.sub
      ((continuous_apply i).comp (e.symm.continuous.comp hcy).subtypeVal)).subtype_mk _
  obtain ⟨v, hv⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval N).out g hg
  have he : e.symm (y v) = ⟨0, mem_ball_self zero_lt_one⟩ := by
    apply Subtype.ext
    funext i
    have hgi : (v i).val - (e.symm (y v)).val i = (v i).val :=
      congrArg Subtype.val (congrFun hv i)
    change (e.symm (y v)).val i = 0
    linarith
  refine ⟨t, ht0, (e (a v)).val, ?_⟩
  change F (t, v) = _
  rw [← hy', ← he, e.apply_symm_apply]

/-- Every point in a compact homogeneous CW complex is the image of the centre
of a Euclidean cell under a homeomorphism. -/
theorem cw_centre_chart [h : CWComplexSpace X] [CompactSpace X]
    [hh : HomogeneousSpace X] (x : X) :
    ∃ (N : ℕ) (U : Set X), IsOpen U ∧
      ∃ (e : ball (0 : Fin N → ℝ) 1 ≃ₜ U) (g : X ≃ₜ X),
        g (e ⟨0, mem_ball_self zero_lt_one⟩).val = x := by
  classical
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  have hc := cw_compact_finiteCells (X := X)
  rw [Topology.CWComplex.finite_iff_finite_cells] at hc
  let := Fintype.ofFinite (Σ n, hCW.cell n)
  have hn : Nonempty (Σ n, hCW.cell n) := by
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), hCW.map n i '' closedBall 0 1 := by
      rw [hCW.union']; exact Set.mem_univ x
    obtain ⟨n, hs⟩ := Set.mem_iUnion.mp hx
    obtain ⟨i, _⟩ := Set.mem_iUnion.mp hs
    exact ⟨⟨n, i⟩⟩
  obtain ⟨c, _, hc⟩ := (Finset.univ : Finset (Σ n, hCW.cell n)).exists_max_image
    Sigma.fst Finset.univ_nonempty
  have hmax (m) (hm : c.1 < m) : IsEmpty (hCW.cell m) :=
    ⟨fun j ↦ (hc ⟨m, j⟩ (Finset.mem_univ _)).not_gt hm⟩
  obtain ⟨ho, ⟨e⟩⟩ := cw_openCell_isOpen_of_maxDim hmax c.2
  obtain ⟨g, hg⟩ := hh.out (e ⟨0, mem_ball_self zero_lt_one⟩).val x
  exact ⟨c.1, _, ho, e, g, hg⟩

/-- A compact homogeneous CW complex has no point omitted by every positive-time
map in a deformation of its identity. -/
theorem cw_compact_homogeneous_stable [h : CWComplexSpace X] [CompactSpace X]
    [hh : HomogeneousSpace X] (x : X) (H : C(I × X, X)) (h0 : ∀ y, H (0, y) = y) :
    ∃ t : I, t ≠ 0 ∧ ∃ y, H (t, y) = x := by
  obtain ⟨N, U, ho, e, g, hg⟩ := cw_centre_chart x
  let F : C(I × X, X) :=
    ⟨fun p ↦ g.symm (H (p.1, g p.2)), by fun_prop⟩
  obtain ⟨t, ht, y, hy⟩ := stable_centre ho e F (by intro y; simp [F, h0])
  exact ⟨t, ht, g y, (g.symm_apply_eq.mp hy).trans hg⟩

/-- The free boundary of the cylinder can be moved off itself by arbitrarily
small deformations. -/
theorem cylinder_not_homogeneous [CWComplexSpace X] [CompactSpace X] [Nonempty X] :
    ¬HomogeneousSpace (X × I) := by
  intro h
  have : CWComplexSpace I := CWManifolds.unitInterval_cwComplexSpace
  have : CWComplexSpace (X × I) := prod_cwComplex_of_locallyCompact_right
  let H : C(I × X × I, X × I) := ⟨fun p ↦ (p.2.1, max p.1 p.2.2), by fun_prop⟩
  obtain ⟨t, ht, y, hy⟩ := cw_compact_homogeneous_stable
    (Classical.arbitrary X, (0 : I)) H (by intro p; simp [H])
  have he : max t y.2 = 0 := congrArg Prod.snd hy
  exact ht (le_antisymm ((le_max_left _ _).trans he.le) (unitInterval.nonneg t))

end TopologyByExample.CWComplexes

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CWBranchProducts
section _Consolidated_007

/-!
# Branching points in products of a figure-eight and a manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter Function
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]


/-- Every map supported inside a sufficiently small chart and preserving the
chart is surjective onto the smaller neighbourhood. -/
theorem small_support_surjective [CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]
    (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ f : C(X, X),
      MapsTo f U U → (∀ z, z ∉ U → f z = z) → U ⊆ range f := by
  obtain ⟨N, O, ho, e, g, hg⟩ := cw_centre_chart x
  let b : ball (0 : Fin N → ℝ) 1 → X := fun v ↦ g (e v).val
  have hb : IsOpenEmbedding b :=
    g.isOpenEmbedding.comp (ho.isOpenEmbedding_subtypeVal.comp e.isOpenEmbedding)
  let K : Set (ball (0 : Fin N → ℝ) 1) := Subtype.val ⁻¹' ball 0 (1 / 8)
  let U := b '' K
  refine ⟨U, hb.isOpenMap K (isOpen_ball.preimage continuous_subtypeVal),
    ⟨⟨0, mem_ball_self zero_lt_one⟩, mem_ball_self (by norm_num : (0 : ℝ) < 1 / 8), hg⟩, ?_⟩
  rintro f hf hfix _ ⟨y, hy, rfl⟩
  let a : (Fin N → I) → ball (0 : Fin N → ℝ) 1 := fun v ↦
    ⟨fun i ↦ (v i).val - 1 / 2, by
      rw [mem_ball, dist_pi_lt_iff zero_lt_one]
      intro i
      rw [Real.dist_eq, Pi.zero_apply, sub_zero, abs_lt]
      constructor <;> linarith [(v i).property.1, (v i).property.2]⟩
  have ha : Continuous a := (continuous_pi fun i ↦
    ((continuous_apply i).subtypeVal.sub continuous_const)).subtype_mk _
  have hh (v) : ∃ w, b w = f (b (a v)) := by
    by_cases hv : b (a v) ∈ U
    · obtain ⟨w, _, hw⟩ := hf hv
      exact ⟨w, hw⟩
    · exact ⟨a v, (hfix _ hv).symm⟩
  choose H hH using hh
  have hc : Continuous H := hb.isEmbedding.continuous_iff.mpr (by
    rw [show b ∘ H = f ∘ b ∘ a from funext hH]
    exact f.continuous.comp (hb.continuous.comp ha))
  have bound {t} (ht : t ∈ K) (i : Fin N) : |t.val i| < 1 / 8 := by
    have hd := (dist_pi_lt_iff (by norm_num : (0 : ℝ) < 1 / 8)).mp (mem_ball.mp ht) i
    simpa only [Real.dist_eq, Pi.zero_apply, sub_zero] using hd
  let F : (Fin N → I) → Fin N → I := fun v i ↦
    ⟨(v i).val - (H v).val i + y.val i, by
      have hx := abs_lt.mp (bound hy i)
      by_cases h : b (a v) ∈ U
      · obtain ⟨w, hw, hw'⟩ := h
        obtain ⟨z, hz, hz'⟩ := hf (show b (a v) ∈ U from ⟨w, hw, hw'⟩)
        have hv := abs_lt.mp (bound (show a v ∈ K by rwa [← hb.injective hw']) i)
        have hH' := abs_lt.mp (bound (show H v ∈ K by
          rwa [← hb.injective (hz'.trans (hH v).symm)]) i)
        change -(1 / 8 : ℝ) < (v i).val - 1 / 2 ∧ (v i).val - 1 / 2 < 1 / 8 at hv
        constructor <;> linarith
      · rw [hb.injective ((hH v).trans (hfix _ h))]
        change (v i).val - ((v i).val - 1 / 2) + y.val i ∈ Icc (0 : ℝ) 1
        constructor <;> linarith⟩
  have hF : Continuous F := continuous_pi fun i ↦
    (((continuous_apply i).subtypeVal.sub
      ((continuous_apply i).comp hc.subtypeVal)).add continuous_const).subtype_mk _
  obtain ⟨v, hv⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval N).out F hF
  have he : H v = y := by
    apply Subtype.ext
    funext i
    have hgi : (v i).val - (H v).val i + y.val i = (v i).val :=
      congrArg Subtype.val (congrFun hv i)
    linarith
  exact ⟨b (a v), (hH v).symm.trans (congrArg b he)⟩

open Bouquet

private theorem vertex_image (i : Bool) : petalCircle i 1 = Bouquet.center := by
  have h : unitToCircle 0 = 1 := by simp [unitToCircle]
  rw [← h, petalCircle_unitToCircle, petal_zero]

private theorem branch_range {x : FigureEight} (hx : retractCircle false x ≠ 1) :
    petalCircle false (retractCircle false x) = x := by
  cases x with
  | center => exact (hx rfl).elim
  | pt i r =>
    cases i with
    | true => exact (hx (by simp [retractCircle])).elim
    | false =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have he : petal false t = pt false r := petal_of_mem_Ioo _ r.property.1 r.property.2
      rw [← he, retractCircle_petal_self]
      exact petalCircle_unitToCircle _ _

private theorem nearby {S : Set Circle} (hS : IsOpen S) (h : 1 ∈ S) :
    ∃ z ∈ S, z ≠ 1 := by
  by_contra! hn
  have he : S = {1} := Subset.antisymm (fun _ hx ↦ hn _ hx) (singleton_subset_iff.mpr h)
  have hc : IsClopen S := ⟨he ▸ isClosed_singleton, hS⟩
  have hz : (-1 : Circle) ≠ 1 := by
    intro e
    have := congrArg (fun c : Circle ↦ (c : ℂ)) e
    norm_num at this
  exact hz (hn (-1) (by rw [hc.eq_univ ⟨1, h⟩]; trivial))

/-- No product of the figure-eight with a nonempty compact homogeneous CW
complex is homogeneous. A homeomorphism with small support cannot move the
join off a given petal, by projection to that petal and local surjectivity. -/
theorem figureEight_prod_not_homogeneous [CWComplexSpace X] [CompactSpace X] [Nonempty X]
    [h : HomogeneousSpace X] : ¬HomogeneousSpace (FigureEight × X) := by
  intro hhom
  have : T2Space X := cw_t2
  have : CWComplexSpace FigureEight := FigureEight.cwComplexSpace
  have : CompactSpace FigureEight := FigureEight.compactSpace
  have : CWComplexSpace Circle := CWManifolds.circle_cwComplexSpace
  have : CWComplexSpace (Circle × X) := prod_cwComplex_of_locallyCompact_left
  have : CWComplexSpace (FigureEight × X) := prod_cwComplex_of_locallyCompact_left
  have : FiniteDimensionalSpace (FigureEight × X) := cw_compact_finiteDimensional
  have hs : StronglyLocallyHomogeneousSpace (FigureEight × X) :=
    cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
  have : HomogeneousSpace (Circle × X) := by
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨e, he⟩ := (CWManifolds.topologicalGroup_homogeneous Circle).out x.1 y.1
    obtain ⟨f, hf⟩ := h.out x.2 y.2
    exact ⟨e.prodCongr f, Prod.ext he hf⟩
  let x := Classical.arbitrary X
  let a : Circle × X → FigureEight × X := Prod.map (petalCircle false) id
  let r : FigureEight × X → Circle × X := Prod.map (retractCircle false) id
  have ha : Continuous a := (continuous_petalCircle false).prodMap continuous_id
  have hr : Continuous r := (continuous_retractCircle false).prodMap continuous_id
  have hret (z) : r (a z) = z := Prod.ext (retractCircle_petalCircle_self _ _) rfl
  obtain ⟨U, ho, hx, hp⟩ := small_support_surjective ((1 : Circle), x)
  obtain ⟨V, hV, hv, hsub, ht⟩ :=
    hs.out (Bouquet.center, x) (r ⁻¹' U) (ho.preimage hr) hx
  obtain ⟨z, hz, hz1⟩ := nearby
    (hV.preimage ((continuous_petalCircle true).prodMk (continuous_const (y := x))))
    (by simpa only [mem_preimage, vertex_image] using hv)
  obtain ⟨g, hg, hfix⟩ := ht (petalCircle true z, x) hz (Bouquet.center, x) hv
  have hmiss : (Bouquet.center, x) ∉ range (g ∘ a) := by
    rintro ⟨v, he⟩
    have hq : petalCircle false v.1 = petalCircle true z :=
      congrArg Prod.fst (g.injective (he.trans hg.symm))
    have hq' := congrArg (retractCircle true) hq
    rw [retractCircle_petalCircle_self, retractCircle_petalCircle_ne (by decide)] at hq'
    exact hz1 hq'.symm
  let f : C(Circle × X, Circle × X) := ⟨r ∘ g ∘ a, hr.comp (g.continuous.comp ha)⟩
  have him : MapsTo f U U := by
    intro u hu
    by_cases hove : g (a u) ∈ V
    · exact hsub hove
    have hq := g.injective (hfix _ hove)
    change r (g (a u)) ∈ U
    rwa [hq, hret]
  have hsupp (u) (hu : u ∉ U) : f u = u := by
    have hq : a u ∉ V := fun h ↦ hu (hret u ▸ (show r (a u) ∈ U from hsub h))
    exact (congrArg r (hfix _ hq)).trans (hret u)
  have hco : IsOpen (range (g ∘ a))ᶜ :=
    (isCompact_range (g.continuous.comp ha)).isClosed.isOpen_compl
  have hcc : Continuous (fun c : Circle ↦ (c, x)) := continuous_id.prodMk continuous_const
  obtain ⟨b, ⟨hb, hbad⟩, hb1⟩ := nearby
    ((ho.inter (hco.preimage ha)).preimage hcc) (by
      refine ⟨hx, ?_⟩
      change (petalCircle false 1, x) ∉ range (g ∘ a)
      rwa [vertex_image])
  obtain ⟨w, hw⟩ := hp f him hsupp hb
  apply hbad
  refine ⟨w, ?_⟩
  change r (g (a w)) = (b, x) at hw
  change g (a w) = a (b, x)
  rw [← hw]
  exact Prod.ext (branch_range (x := (g (a w)).1)
    (fun h ↦ hb1 ((congrArg Prod.fst hw).symm.trans h))).symm rfl

end TopologyByExample.CWComplexes

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CWGraphRank
section _Consolidated_008

/-!
# Finite graphs with abelian fundamental group

We transport a group multiplication along a homotopy equivalence. A homotopy extension
retraction at a vertex makes the unit laws pointed even if the equivalence is unpointed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u

variable {X : Type u} [TopologicalSpace X] [hX : CWComplexSpace X] [CompactSpace X]

/-- A compact CW-complex of the homotopy type of a topological group is an H-space. -/
theorem cw_compact_hSpace_of_group_homotopyEquiv {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] (f : ContinuousMap.HomotopyEquiv X G) : AdmitsHSpaceStructure X := by
  classical
  have : Nonempty X := ⟨f.invFun 1⟩
  have : T2Space X := hX.t2
  obtain ⟨e, R, himg, hzero, he⟩ := cw_compact_zeroCell_hepRetraction (X := X)
  obtain ⟨H⟩ := f.left_inv
  have h0 (x : X) : H (0, x) = f.invFun (f x) := H.map_zero_left x
  have h1 (x : X) : H (1, x) = x := H.map_one_left x
  let p : C(X, X) := ⟨fun x ↦ (R (x, 1)).1, by fun_prop⟩
  let s : C(X, I) := ⟨fun x ↦ (R (x, 1)).2, by fun_prop⟩
  have hp : p e = e := by simp [p, he]
  have hs : s e = 1 := by simp [s, he]
  have hps (x : X) : s x = 0 ∨ p x = e := himg (x, 1)
  let a : X × X → I := fun z ↦ min (s z.1) (s z.2)
  let b : X × X → X := fun z ↦ f.invFun (f (p z.1) * (f e)⁻¹ * f (p z.2))
  let μ : X × X → X := fun z ↦ if a z = 0 then b z else H (a z, e)
  have ha : Continuous a := by unfold a; fun_prop
  have hμ : Continuous μ := by
    let A := {z | a z = 0}
    let B := {z : X × X | p z.1 = e ∧ p z.2 = e}
    have hcover : A ∪ B = univ := by
      refine eq_univ_of_forall fun z ↦ ?_
      rcases hps z.1 with h | h
      · exact Or.inl (by simp [A, a, h])
      rcases hps z.2 with k | k
      · exact Or.inl (by simp [A, a, k])
      exact Or.inr ⟨h, k⟩
    rw [← continuousOn_univ, ← hcover]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (isClosed_eq ha continuous_const)
      ((isClosed_eq (p.continuous.comp continuous_fst) continuous_const).inter
        (isClosed_eq (p.continuous.comp continuous_snd) continuous_const))
    · have hb : Continuous b := by unfold b; fun_prop
      exact hb.continuousOn.congr fun z hz ↦ ite_eq_left hz
    · refine (H.continuous.comp (ha.prodMk (continuous_const (y := e)))).continuousOn.congr ?_
      rintro z ⟨hx, hy⟩
      change μ z = H (a z, e)
      unfold μ
      split_ifs with h
      · rw [h, h0]
        simp [b, hx, hy]
      · rfl
  let q : C(X, X) := ⟨fun x ↦ H (s x, p x), by fun_prop⟩
  have hleft (x : X) : μ (e, x) = q x := by
    have h : a (e, x) = s x := by simp [a, hs, min_eq_right unitInterval.le_one']
    unfold μ
    rw [h]
    change _ = H (s x, p x)
    split_ifs with k
    · rw [k, h0]
      simp [b, hp]
    · rw [(hps x).resolve_left k]
  have hright (x : X) : μ (x, e) = q x := by
    have h : a (x, e) = s x := by simp [a, hs, min_eq_left unitInterval.le_one']
    unfold μ
    rw [h]
    change _ = H (s x, p x)
    split_ifs with k
    · rw [k, h0]
      simp [b, hp, mul_assoc]
    · rw [(hps x).resolve_left k]
  let K : q.HomotopyRel p {e} :=
    { toFun := fun z ↦ H (max z.1 (s z.2), p z.2)
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by rw [max_eq_right unitInterval.nonneg']; rfl
      map_one_left := fun x ↦ by rw [max_eq_left unitInterval.le_one', h1]
      prop' := by
        intro t x hx
        have hx' : x = e := hx
        subst x
        change H (max t (s e), p e) = H (s e, p e)
        rw [hs, max_eq_right unitInterval.le_one'] }
  let L : (ContinuousMap.id X).HomotopyRel p {e} :=
    { toFun := fun z ↦ (R (z.2, z.1)).1
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by simp [hzero]
      map_one_left := fun _ ↦ rfl
      prop' := by
        intro t x hx
        have hx' : x = e := hx
        subst x
        simp [he] }
  exact ⟨⟨{
    hmul := ⟨μ, hμ⟩
    e := e
    hmul_e_e := by
      change μ (e, e) = e
      rw [hleft]
      change H (s e, p e) = e
      rw [hs, hp, h1]
    eHmul := (K.trans L.symm).cast (ContinuousMap.ext fun x ↦ (hleft x).symm) rfl
    hmulE := (K.trans L.symm).cast (ContinuousMap.ext fun x ↦ (hright x).symm) rfl }⟩⟩

variable [PreconnectedSpace X] [DimAtMostOneSpace X] [AbelianFundamentalGroupSpace X]

/-- A noncontractible connected finite graph with abelian fundamental group has rank one. -/
theorem cw_compact_connected_dimAtMostOne_abelian_circle [Nonempty X]
    (hn : ¬ContractibleSpace X) : Nonempty (ContinuousMap.HomotopyEquiv X Circle) := by
  obtain ⟨r, ⟨f⟩⟩ := cw_compact_connected_dimAtMostOne_homotopyEquiv_bouquet (X := X)
  match r with
  | 0 =>
    have := bouquet_fin_zero_contractible
    exact (hn (contractibleSpace_of_homotopyEquiv f)).elim
  | 1 => exact ⟨f.trans bouquetFinOneHomeomorphCircle.toHomotopyEquiv⟩
  | r + 2 =>
    exact (Bouquet.not_abelianFundamentalGroupSpace
      ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv f).mp inferInstance)).elim

/-- The empty graph and all rank-one graphs have Euler characteristic zero. -/
theorem cw_compact_connected_dimAtMostOne_abelian_eulerZero
    (hn : ¬ContractibleSpace X) : EulerCharacteristicZeroSpace X := by
  by_cases hx : Nonempty X
  · obtain ⟨f⟩ := cw_compact_connected_dimAtMostOne_abelian_circle hn
    let e : ULift.{u} Circle ≃ₜ Circle := Homeomorph.ulift
    exact (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
      (f.trans e.symm.toHomotopyEquiv)).mpr
      ((Homeomorph.eulerCharacteristicZeroSpace_iff e).mpr
        CWManifolds.circle_eulerCharacteristicZero)
  · have := not_nonempty_iff.mp hx
    exact subsingleton_not_contractible_eulerCharacteristicZero hn

/-- A nondegenerate connected finite graph with abelian fundamental group is an H-space. -/
theorem cw_compact_connected_dimAtMostOne_abelian_hSpace
    (h : ¬Subsingleton X) : AdmitsHSpaceStructure X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp h
  by_cases hc : ContractibleSpace X
  · exact cw_compact_contractible_admitsHSpaceStructure
  obtain ⟨f⟩ := cw_compact_connected_dimAtMostOne_abelian_circle hc
  exact cw_compact_hSpace_of_group_homotopyEquiv f

end TopologyByExample.CWComplexes

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.CWHopfTotal
section _Consolidated_009

/-!
# Total singular chains over a field

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

open Lefschetz (Simplex)

variable (X : Type*) [TopologicalSpace X]

/-- Singular simplices of all dimensions. -/
abbrev SX := Σ n, Simplex X n

/-- Include a single homogeneous component. -/
def incl (n : ℕ) : ConcreteChain 𝕜 X n →ₗ[𝕜] V (SX X) :=
  extend fun s ↦ e ⟨n, s⟩

/-- Project onto one homogeneous component. -/
def proj (n : ℕ) : V (SX X) →ₗ[𝕜] ConcreteChain 𝕜 X n :=
  extend fun s ↦ if h : s.1 = n then e (h ▸ s.2 : Simplex X n) else 0

@[simp]
theorem incl_e (n : ℕ) (s : Simplex X n) : incl X n (e s) = e ⟨n, s⟩ := by
  simp [incl]

@[simp]
theorem proj_incl (n : ℕ) (c : ConcreteChain 𝕜 X n) : proj X n (incl X n c) = c := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => simp [proj]

theorem proj_ne {m n : ℕ} (hne : m ≠ n) (c : ConcreteChain 𝕜 X n) :
    proj X m (incl X n c) = 0 := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => simp [proj, Ne.symm hne]

private theorem mem (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    incl X n c ∈ G Sigma.fst n := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => rw [map_add]; exact Submodule.add_mem _ ha hb
  | smul r _ ha => rw [map_smul]; exact Submodule.smul_mem _ r ha
  | basis i =>
    rw [incl_e]
    exact Finsupp.single_mem_supported _ _ rfl

/-- Boundary on singular simplices of arbitrary degree. -/
def onBasis : SX X → V (SX X)
  | ⟨0, _⟩ => 0
  | ⟨n + 1, s⟩ => incl X n (concreteBoundary 𝕜 X n (e s))

private lemma dinc (n : ℕ) (c : ConcreteChain 𝕜 X (n + 1)) :
    extend (onBasis X) (incl X (n + 1) c) = incl X n (concreteBoundary 𝕜 X n c) := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => rw [incl_e, extend_e]; rfl

private lemma inc0 (c : ConcreteChain 𝕜 X 0) :
    extend (onBasis X) (incl X 0 c) = 0 := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => rw [incl_e, extend_e]; rfl

private lemma aug_inc (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    aug Sigma.fst (incl X n c) = if n = 0 then
      (Finsupp.lsum 𝕜 (fun _ ↦ (LinearMap.id : 𝕜 →ₗ[𝕜] 𝕜)) c : 𝕜) else 0 := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => rw [map_add, map_add, ha, hb, map_add]; split <;> simp
  | smul _ _ ha => rw [map_smul, map_smul, ha, map_smul]; split <;> simp
  | basis i => rw [incl_e, aug_e]; simp only [e, Finsupp.lsum_single, LinearMap.id_apply]

/-- Singular chains over a field graded by simplex dimension. -/
abbrev sing : Chains where
  B := SX X
  g := Sigma.fst
  d := extend (onBasis X)
  dg := by
    rintro ⟨_ | n, s⟩ <;> rw [extend_e]
    · exact Submodule.zero_mem _
    exact mem X n _
  dz := by
    rintro ⟨n, s⟩ (hn : n = 0)
    subst n
    rw [extend_e]
    rfl
  dd := by
    intro x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis i =>
      rw [extend_e]
      rcases i with ⟨_ | _ | n, s⟩
      · simp [onBasis]
      · exact inc0 X _
      rw [onBasis, dinc, ← LinearMap.comp_apply (concreteBoundary 𝕜 X n),
        concreteBoundary_comp_concreteBoundary, LinearMap.zero_apply, map_zero]
  ad := by
    intro x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis i =>
      rw [extend_e]
      rcases i with ⟨_ | _ | n, s⟩
      · simp [onBasis]
      · rw [onBasis, aug_inc, ite_eq_left rfl, e, concreteBoundary_single, Fin.sum_univ_two]
        simp only [map_add, map_smul, Finsupp.lsum_single, LinearMap.id_apply]
        simp
      rw [onBasis, aug_inc, ite_eq_right (Nat.succ_ne_zero n)]

theorem incl_mem (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    incl X n c ∈ G (sing X).g n := mem X n c

theorem d_incl (n : ℕ) (c : ConcreteChain 𝕜 X (n + 1)) :
    (sing X).d (incl X (n + 1) c) = incl X n (concreteBoundary 𝕜 X n c) :=
  dinc X n c

theorem incl_proj (n : ℕ) {z : V (SX X)} (h : z ∈ G (sing X).g n) :
    incl X n (proj X n z) = z := by
  refine glin h (by simp) (fun _ _ ha hb ↦ by simp [ha, hb])
    (fun _ _ ha ↦ by simp [ha]) ?_
  rintro ⟨m, s⟩ (hm : m = n)
  subst m
  rw [← incl_e, proj_incl]

open Convexity

section

variable {X : Type*} [TopologicalSpace X]

private abbrev zeroAug (X : Type*) [TopologicalSpace X] : ConcreteChain 𝕜 X 0 →ₗ[𝕜] 𝕜 :=
  Finsupp.lsum 𝕜 (fun _ ↦ (LinearMap.id : 𝕜 →ₗ[𝕜] 𝕜))

private lemma path_boundary (x : X) (s : C(StdSimplex ℝ (Fin 1), X)) (r : 𝕜)
    (γ : Path x (s (.single 0))) :
    concreteBoundary 𝕜 X 0 (Finsupp.single (pathToSimplex γ) r) =
      Finsupp.single s r - Finsupp.single (constSimplex 0 x) r := by
  rw [concreteBoundary_single, Fin.sum_univ_two]
  have h0 : (pathToSimplex γ).comp (stdFaceMap (0 : Fin 2)) = s := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t _
    subst t
    simp [stdFaceMap, pathToSimplex, StdSimplex.map_single]
  have h1 : (pathToSimplex γ).comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 x := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t _
    subst t
    simp [stdFaceMap, pathToSimplex, constSimplex, StdSimplex.map_single]
  simp only [h0, h1, Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul,
    sub_eq_add_neg]

private lemma fill_sub_aug [PathConnectedSpace X] (x : X) (z : ConcreteChain 𝕜 X 0) :
    z - Finsupp.single (constSimplex 0 x) (zeroAug X z) ∈
      LinearMap.range (concreteBoundary 𝕜 X 0) := by
  refine Finsupp.induction_linear z (by simp) (fun a b ha hb ↦ ?_) fun s r ↦ ?_
  · rw [map_add, Finsupp.single_add, add_sub_add_comm]
    exact Submodule.add_mem _ ha hb
  · simp only [zeroAug, Finsupp.lsum_single, LinearMap.id_apply]
    obtain ⟨γ⟩ := PathConnectedSpace.joined x (s (.single 0))
    exact ⟨_, path_boundary x s r γ⟩

end

theorem sing_acyclic [ContractibleSpace X] : (sing X).Acyclic := by
  intro n z hz hc
  have h : proj X n z ∈ LinearMap.range (concreteBoundary 𝕜 X n) := by
    cases n with
    | zero =>
      have he := aug_inc X 0 (proj X 0 z)
      rw [ite_eq_left rfl, incl_proj X 0 hz] at he
      have ha : zeroAug X (proj X 0 z) = 0 := he.symm.trans hc.2
      obtain ⟨x⟩ := (inferInstance : Nonempty X)
      simpa only [ha, Finsupp.single_zero, sub_zero] using fill_sub_aug x (proj X 0 z)
    | succ n =>
      have he := d_incl X n (proj X (n + 1) z)
      rw [incl_proj X _ hz, hc.1] at he
      have : Subsingleton (SingularHomology 𝕜 X (n + 1)) :=
        contractible_singularHomology_subsingleton 𝕜 (Nat.succ_pos n)
      apply concrete_boundary_exists
      rw [← proj_incl X n (concreteBoundary 𝕜 X n (proj X (n + 1) z)),
        ← he, map_zero]
  obtain ⟨y, hy⟩ := h
  exact ⟨incl X _ y, incl_mem X _ y, by rw [d_incl, hy, incl_proj X n hz]⟩

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CWHopfMap
section _Consolidated_010

/-!
# Continuous maps on total singular chains

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open Lefschetz (Simplex)

variable {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Postcomposition on all singular simplices. -/
def post (f : C(X, Y)) : V (SX X) →ₗ[𝕜] V (SX Y) :=
  extend fun s ↦ e ⟨s.1, f.comp s.2⟩

private theorem post_incl (f : C(X, Y)) (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    post f (incl X n c) = incl Y n (concreteMapChain 𝕜 f n c) := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i =>
    rw [incl_e, post, extend_e]
    change _ = incl Y n (concreteMapChain 𝕜 f n (Finsupp.single i 1))
    rw [concreteMapChain_single]
    exact (incl_e Y n _).symm

/-- Induced map on total chains. -/
def singMap (f : C(X, Y)) : Morphism (sing X) (sing Y) where
  app := post f
  d x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis b =>
      obtain ⟨_ | n, s⟩ := b
      · rw [post, extend_e, (sing X).dz _ rfl, (sing Y).dz _ rfl, map_zero]
      · rw [← incl_e, post_incl, d_incl, d_incl, post_incl,
          ← LinearMap.comp_apply (concreteBoundary 𝕜 Y n), concreteBoundary_comp_mapChain]
        rfl
  g := by
    intro n x hx
    rw [← incl_proj X n hx, post_incl]
    exact incl_mem _ _ _
  a x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis b => rw [post, extend_e, aug_e, aug_e]

@[simp]
theorem singMap_e (f : C(X, Y)) (n : ℕ) (s : Simplex X n) :
    (singMap f).app (e ⟨n, s⟩) = e ⟨n, f.comp s⟩ := by
  exact extend_e _ _

theorem singMap_incl (f : C(X, Y)) (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    (singMap f).app (incl X n c) = incl Y n (concreteMapChain 𝕜 f n c) :=
  post_incl _ _ _

theorem singMap_comp (g : C(Y, Z)) (f : C(X, Y)) (x : V (SX X)) :
    (singMap (g.comp f)).app x = (singMap g).app ((singMap f).app x) := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis b => obtain ⟨n, s⟩ := b; rw [singMap_e, singMap_e, singMap_e]; rfl

@[simp]
theorem singMap_id (x : V (SX X)) : (singMap (ContinuousMap.id X)).app x = x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis b => obtain ⟨n, s⟩ := b; rw [singMap_e]; rfl

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CWHopfProjection
section _Consolidated_011

/-!
# Projection onto representative cycles in total singular chains

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

/-- A graded deformation retraction onto a complex with zero differential. -/
structure Retraction (A : Chains) where
  /-- Projection. -/
  R : Morphism A A
  /-- The image consists of cycles. -/
  closed : ∀ x, A.d (R.app x) = 0
  /-- Homotopy operator. -/
  h : V A.B →ₗ[𝕜] V A.B
  /-- The operator raises degree by one. -/
  hg : ∀ {n x}, x ∈ G A.g n → h x ∈ G A.g (n + 1)
  /-- The projection is chain homotopic to the identity. -/
  dh : ∀ x, A.d (h x) + h (A.d x) = x - R.app x

namespace Split

variable {X : Type*} [TopologicalSpace X] (s : Split X)

/-- Totalize a family of homogeneous maps. -/
def total {Y : Type*} [AddCommGroup Y] [Module 𝕜 Y]
    (f : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] Y) : V (SX X) →ₗ[𝕜] Y :=
  extend fun z ↦ f z.1 (e z.2)

theorem total_incl {Y : Type*} [AddCommGroup Y] [Module 𝕜 Y]
    (f : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] Y) (n) (c) :
    total f (incl X n c) = f n c := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => rw [incl_e, total, extend_e]

/-- Projection in all degrees. -/
def P := total (X := X) fun n ↦ (incl X n).comp ((s.i n).comp (s.p n))

/-- Chain homotopy in all degrees. -/
def H := total (X := X) fun n ↦ (incl X (n + 1)).comp (s.h n)

theorem P_incl (n) (c) : s.P (incl X n c) = incl X n (s.i n (s.p n c)) :=
  total_incl _ _ _

theorem H_incl (n) (c) : s.H (incl X n c) = incl X (n + 1) (s.h n c) :=
  total_incl _ _ _

theorem closed (x) : (sing X).d (s.P x) = 0 := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    rcases z with ⟨_ | n, t⟩ <;> rw [← incl_e, P_incl]
    · exact (sing X).d_zero (incl_mem X 0 _)
    rw [d_incl, s.di, map_zero]

theorem kills (x) : s.P ((sing X).d x) = 0 := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    rcases z with ⟨_ | n, t⟩ <;> rw [← incl_e]
    · rw [(sing X).d_zero (incl_mem X 0 _), map_zero]
    rw [d_incl, P_incl, s.pd, map_zero, map_zero]

theorem identity_h (x) :
    (sing X).d (s.H x) + s.H ((sing X).d x) = x - s.P x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb =>
    simp only [map_add]
    rw [add_add_add_comm, ha, hb]
    abel
  | smul _ _ ha => simp only [map_smul, ← smul_add, ha, smul_sub]
  | basis z =>
    rcases z with ⟨_ | n, t⟩ <;> rw [← incl_e, P_incl, H_incl, d_incl]
    · rw [(sing X).d_zero (incl_mem X 0 _), map_zero, add_zero, s.dh_zero, map_sub]
    rw [d_incl, H_incl, ← map_add, s.dh, map_sub]

theorem aug_P (x) : aug (sing X).g (s.P x) = aug (sing X).g x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    obtain ⟨n, t⟩ := z
    rw [← incl_e]
    cases n with
    | zero =>
      have he := congrArg (aug (sing X).g) (s.identity_h (incl X 0 (e t)))
      rw [(sing X).d_zero (incl_mem X 0 _), map_zero, add_zero, (sing X).ad, map_sub] at he
      exact (sub_eq_zero.mp he.symm).symm
    | succ n =>
      rw [P_incl, (sing X).aug_zero (incl_mem X _ _) (Nat.succ_ne_zero n),
        (sing X).aug_zero (incl_mem X _ _) (Nat.succ_ne_zero n)]

/-- The splitting in homogeneous degrees gives a retraction of the total complex. -/
def retraction : Retraction (sing X) where
  R := {
    app := s.P
    d := fun x ↦ (s.closed x).trans (s.kills x).symm
    g := by
      intro n x hx
      rw [← incl_proj X n hx, P_incl]
      exact incl_mem X _ _
    a := s.aug_P }
  closed := s.closed
  h := s.H
  hg := by
    intro n x hx
    rw [← incl_proj X n hx, H_incl]
    exact incl_mem X _ _
  dh := s.identity_h

theorem retraction_incl (n) (c) :
    s.retraction.R.app (incl X n c) = incl X n (s.i n (s.p n c)) :=
  s.P_incl n c

end Split

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.CWHopfEuler
section _Consolidated_012

/-!
# Passing a graded commutator to the Euler characteristic

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

variable {X : Type*} [TopologicalSpace X] (s : Split X)

/-- Opposite degree operators on representative cycles with graded commutator one. -/
def Commutator : Prop :=
  ∃ m : ℕ, 0 < m ∧ ∃ M D : Module.End 𝕜 (V (SX X)),
    (∀ n, ∀ x ∈ G (sing X).g n, s.P x = x →
      M x ∈ G (sing X).g (m + n) ∧ s.P (M x) = M x) ∧
    (∀ n, ∀ x ∈ G (sing X).g n, s.P x = x →
      D x ∈ G (sing X).g (n - m) ∧ s.P (D x) = D x ∧ (n < m → D x = 0)) ∧
    (∀ x, s.P x = x → D (M x) = x + (-1 : 𝕜) ^ m • M (D x))

/-- A commutator forces the Euler characteristic to vanish in the field. -/
theorem euler (h : s.Commutator) {z : ℤ} (hz : HasEulerOver 𝕜 X z) : (z : 𝕜) = 0 := by
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hz.value.and hz.bounded)
  have htop (n : ℕ) (hn : N + 1 ≤ n) := (hN n (by omega)).2
  rw [← (hN N le_rfl).1]
  unfold partialEuler
  have hf := hz.finite
  obtain ⟨m, hm, M, D, hM, hD, he⟩ := h
  let j := fun n ↦ (incl X n).comp (s.i n)
  let k := fun n ↦ (s.p n).comp (proj X n)
  have kj (n) (x) : k n (j n x) = x := by simp [k, j, s.pi]
  have mem (n) (x) : j n x ∈ G (sing X).g n := incl_mem X n _
  have fix (n) (x) : s.P (j n x) = j n x := by simp [j, P_incl, s.pi]
  have jk (n) (x) (hx : x ∈ G (sing X).g n) (hp : s.P x = x) : j n (k n x) = x := by
    rw [show j n (k n x) = s.P (incl X n (proj X n x)) from (s.P_incl n _).symm,
      incl_proj X n hx, hp]
  have jM (n) (x) : j (m + n) (k (m + n) (M (j n x))) = M (j n x) :=
    (hM n _ (mem n x) (fix n x)).elim (jk _ _)
  refine trace_zero (fun n ↦ SingularHomology 𝕜 X n) (N + 1) htop m hm
    (fun n ↦ (k (m + n)).comp (M.comp (j n)))
    (fun n ↦ (k n).comp (D.comp (j (m + n)))) ?_ ?_
  · intro n hn x
    simp only [LinearMap.comp_apply, jM, he _ (fix n x),
      (hD n _ (mem n x) (fix n x)).2.2 hn, map_zero, smul_zero, add_zero, kj]
  intro n x
  obtain ⟨hd, hp, _⟩ := hD _ _ (mem (m + n) x) (fix _ _)
  rw [Nat.add_sub_cancel_left] at hd
  simp only [LinearMap.comp_apply, jM, he _ (fix (m + n) x), jk n _ hd hp,
    map_add, map_smul, kj]

end TopologyByExample.CWComplexes.Hopf.Split

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.CWHopfRetraction
section _Consolidated_013

/-!
# Tensoring retractions onto homology

The homotopy first projects the left factor and then projects the right factor,
with the sign dictated by the degree in the left factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

namespace Retraction

variable {A B : Chains.{u}} (p : Retraction A) (q : Retraction B)

/-- Tensor homotopy, with the left factor projected in the second term. -/
def tensorH : V (A.B × B.B) →ₗ[𝕜] V (A.B × B.B) :=
  extend fun z ↦ tens (p.h (e z.1)) (e z.2) +
    tens (sign A (p.R.app (e z.1))) (q.h (e z.2))

theorem tensorH_tens (x : V A.B) (y : V B.B) :
    tensorH p q (tens x y) = tens (p.h x) y + tens (sign A (p.R.app x)) (q.h y) := by
  induction x using lin with
  | zero => simp
  | add a b ha hb => simp [ha, hb, add_add_add_comm]
  | smul r a ha => simp [ha, smul_add]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add a b ha hb => simp [ha, hb, add_add_add_comm]
    | smul r a ha => simp [ha, smul_add]
    | basis j => simp [tensorH]

theorem tensorH_mem {n : ℕ} {x : V (A.B × B.B)} (hx : x ∈ G (tensor A B).g n) :
    tensorH p q x ∈ G (tensor A B).g (n + 1) := by
  refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) ?_
  · rw [map_add]
    exact Submodule.add_mem _ ha hb
  · rw [map_smul]
    exact Submodule.smul_mem _ r ha
  rintro ⟨i, j⟩ (h : A.g i + B.g j = n)
  subst n
  rw [← tens_e, tensorH_tens, sign_mem A (p.R.g (e_mem _ _))]
  refine Submodule.add_mem _ ?_ ?_
  · rw [show A.g i + B.g j + 1 = A.g i + 1 + B.g j by omega]
    exact tens_mem A B (p.hg (e_mem _ _)) (e_mem _ _)
  exact tens_mem A B (n := A.g i) (m := B.g j + 1)
    (Submodule.smul_mem _ _ (p.R.g (e_mem _ _))) (q.hg (e_mem _ _))

theorem tensorH_d (x : V (A.B × B.B)) : (tensor A B).d (tensorH p q x) +
    tensorH p q ((tensor A B).d x) = x - (tmap p.R q.R).app x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb =>
    simp only [map_add]
    rw [add_add_add_comm, ha, hb]
    abel
  | smul _ _ ha => simp only [map_smul, ← smul_add, ha, smul_sub]
  | basis z =>
    obtain ⟨i, j⟩ := z
    have hh : sign A (p.h (e i)) = -p.h (sign A (e i)) := by
      rw [sign_mem A (p.hg (e_mem _ _)), sign_e, map_smul, pow_succ]
      simp
    have hs : sign A (sign A (p.R.app (e i))) = p.R.app (e i) := by
      rw [sign_mem A (p.R.g (e_mem _ _)), map_smul, sign_mem A (p.R.g (e_mem _ _)),
        smul_smul, ← mul_pow]
      simp
    have hz : A.d (sign A (p.R.app (e i))) = 0 := by
      rw [sign_mem A (p.R.g (e_mem _ _)), map_smul, p.closed, smul_zero]
    rw [← tens_e, tensorH_tens, map_add, d_tens, d_tens, d_tens, map_add,
      tensorH_tens, tensorH_tens, tmap_tens, hs, hz, hh, ← p.R.d, p.closed,
      ← p.R.sign_app, hs, eq_sub_of_add_eq (p.dh _), eq_sub_of_add_eq (q.dh _)]
    simp only [map_zero, LinearMap.zero_apply, map_neg, LinearMap.neg_apply,
      map_sub, LinearMap.sub_apply]
    abel

/-- Retraction of the tensor complex onto the tensor product of representative cycles. -/
def tensor : Retraction (Hopf.tensor A B) where
  R := tmap p.R q.R
  closed := by
    intro x
    induction x using lin with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | basis z =>
      obtain ⟨i, j⟩ := z
      rw [← tens_e, tmap_tens, d_tens, p.closed, q.closed]
      simp
  h := tensorH p q
  hg := tensorH_mem p q
  dh := tensorH_d p q

theorem collapse (idemp : ∀ y, p.R.app (p.R.app y) = p.R.app y)
    (ha : A.Acyclic) (a : A.B) (ha0 : A.g a = 0) (x : V A.B) :
    p.R.app x = aug A.g x • p.R.app (e a) := by
  have vanish {n : ℕ} {z : V A.B} (hz : z ∈ G A.g n) (hc : A.Cycle z) :
      p.R.app z = 0 := by
    obtain ⟨y, _, hy⟩ := ha n z hz hc
    rw [← hy, ← p.R.d, p.closed]
  induction x using lin with
  | zero => simp
  | add a b ha hb => simp [ha, hb, add_smul]
  | smul r a ha => simp [ha, mul_smul]
  | basis i =>
    by_cases hi : A.g i = 0
    · have h := vanish (Submodule.sub_mem (G A.g 0)
        (hi ▸ e_mem A.g i) (ha0 ▸ e_mem A.g a))
        ⟨by rw [map_sub, A.dz i hi, A.dz a ha0, sub_zero], by simp [hi, ha0]⟩
      rw [map_sub, sub_eq_zero] at h
      simp [hi, h]
    have h := vanish (p.R.g (e_mem _ i)) ⟨p.closed _, by rw [p.R.a]; simp [hi]⟩
    rw [idemp] at h
    simp [hi, h]

end Retraction

variable {X : Type u} [TopologicalSpace X]

theorem Split.idempotent (s : Split X) (y : V (SX X)) : s.P (s.P y) = s.P y := by
  induction y using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    obtain ⟨n, t⟩ := z
    rw [← incl_e, s.P_incl, s.P_incl, s.pi]

/-- The tensor complex on two contractible spaces has trivial reduced homology. -/
theorem tensor_sing_acyclic (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace X] [ContractibleSpace Y] : (tensor (sing X) (sing Y)).Acyclic := by
  obtain ⟨p⟩ := exists_split X
  obtain ⟨q⟩ := exists_split Y
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  let a : SX X := ⟨0, ContinuousMap.const _ x⟩
  let b : SX Y := ⟨0, ContinuousMap.const _ y⟩
  let r := p.retraction.tensor q.retraction
  have he (z : V (SX X × SX Y)) : r.R.app z =
      aug (tensor (sing X) (sing Y)).g z • tens (p.P (e a)) (q.P (e b)) := by
    induction z using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb, add_smul]
    | smul _ _ ha => simp [ha, mul_smul]
    | basis z =>
      obtain ⟨i, j⟩ := z
      change (tmap p.retraction.R q.retraction.R).app _ = _
      rw [← tens_e, tmap_tens, aug_tens,
        p.retraction.collapse p.idempotent (sing_acyclic X) a rfl,
        q.retraction.collapse q.idempotent (sing_acyclic Y) b rfl,
        map_smul, map_smul, LinearMap.smul_apply, smul_comm, mul_smul]
      rfl
  intro n z hz hc
  refine ⟨r.h z, r.hg hz, ?_⟩
  have h := r.dh z
  rw [hc.1, map_zero, add_zero, he, hc.2, zero_smul, sub_zero] at h
  exact h

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.CWHopfDetect
section _Consolidated_014

/-!
# Detecting the first positive homology group on representative cycles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

/-- Choose a least-degree class together with a homogeneous dual functional. -/
theorem Split.detect {X : Type*} [TopologicalSpace X] (s : Split X)
    (h : ∃ n, 0 < n ∧ ¬Subsingleton (SingularHomology 𝕜 X n)) :
    ∃ m : ℕ, 0 < m ∧ (∀ n, 0 < n → n < m → ∀ x ∈ G (sing X).g n, s.P x = 0) ∧
      ∃ z ∈ G (sing X).g m, s.P z = z ∧ ∃ u : V (SX X) →ₗ[𝕜] 𝕜, u z = 1 ∧
        ∀ n, n ≠ m → ∀ x ∈ G (sing X).g n, u x = 0 := by
  classical
  have he := h
  let m := Nat.find he
  obtain ⟨hm, hh⟩ := Nat.find_spec he
  have : Nontrivial (SingularHomology 𝕜 X m) := not_subsingleton_iff_nontrivial.mp hh
  obtain ⟨v, hv⟩ := exists_ne (0 : SingularHomology 𝕜 X m)
  obtain ⟨f, hf, _⟩ := Submodule.exists_le_ker_of_notMem
    (show v ∉ (⊥ : Submodule 𝕜 (SingularHomology 𝕜 X m)) from hv)
  refine ⟨m, hm, ?_, incl X m (s.i m v), incl_mem X m _, ?_,
    (f v)⁻¹ • f.comp ((s.p m).comp (proj X m)), ?_, ?_⟩
  · intro n hn hnm x hx
    have : Subsingleton (SingularHomology 𝕜 X n) :=
      Classical.byContradiction fun ht ↦ (Nat.find_min he hnm) ⟨hn, ht⟩
    rw [← incl_proj X n hx, s.P_incl, Subsingleton.elim (s.p n _) 0, map_zero, map_zero]
  · rw [s.P_incl, s.pi]
  · simp [s.pi, hf]
  intro n hn x hx
  rw [← incl_proj X n hx]
  simp [proj_ne X hn.symm]

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.CWHopfSpaces
section _Consolidated_015

/-!
# Simplex models for the total singular chain functor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open CategoryTheory Convexity

universe v
variable {D : Type v} [Category.{u} D] {F T U : Diagram D}

/-- Package a diagram map as a chain map. -/
def Diagram.act (F : Diagram D) {X Y : D} (f : X ⟶ Y) : Morphism (F.obj X) (F.obj Y) where
  app := F.map f
  d := F.dm f
  g := F.gm f
  a := F.am f

/-- Component of a natural transformation as a chain map. -/
def Transform.atObj (f : Transform F T) (X : D) : Morphism (F.obj X) (T.obj X) where
  app := f.app X
  d := f.d X
  g := f.g X
  a := f.a X

/-- A family of chain maps forms a natural transformation if it commutes with maps. -/
def mkTransform (f : ∀ X, Morphism (F.obj X) (T.obj X))
    (h : ∀ {X Y} (g : X ⟶ Y) x, (f Y).app (F.map g x) = T.map g ((f X).app x)) :
    Transform F T where
  app X := (f X).app
  nat := h
  g X := (f X).g
  d X := (f X).d
  a X := (f X).a

/-- Composition of natural transformations. -/
def Transform.comp (g : Transform T U) (f : Transform F T) : Transform F U :=
  mkTransform (fun X ↦ (g.atObj X).comp (f.atObj X)) (by
    intro X Y a x
    exact (congrArg (g.app Y) (f.nat a x)).trans (g.nat a _))

/-- The identity natural transformation. -/
def Transform.id (F : Diagram D) : Transform F F :=
  mkTransform (fun X ↦ Morphism.id (F.obj X)) (by intros; rfl)

/-- The total singular chain functor. -/
abbrev singular : Diagram TopCat.{u} where
  obj X := sing X
  map f := (singMap f.hom).app
  comp f g := singMap_comp g.hom f.hom
  dm f := (singMap f.hom).d
  gm f := (singMap f.hom).g
  am f := (singMap f.hom).a

/-- The universal simplex in the ambient universe of spaces. -/
abbrev Δ (n : ℕ) := ULift.{u} (StdSimplex ℝ (Fin (n + 1)))

/-- The identity simplex of the model. -/
def η (n : ℕ) : Lefschetz.Simplex (Δ.{u} n) n := Homeomorph.ulift.symm.toContinuousMap

/-- Represent a singular simplex by a continuous map from a model. -/
def represent (X : TopCat.{u}) (n : ℕ) (s : Lefschetz.Simplex X n) :
    TopCat.of (Δ.{u} n) ⟶ X :=
  TopCat.ofHom (s.comp Homeomorph.ulift.toContinuousMap)

/-- Representability of each degree of the singular chain functor. -/
def freeSing : Free singular.{u} where
  I := ULift.{u} ℕ
  M i := TopCat.of (Δ i.down)
  gen i := ⟨i.down, η i.down⟩
  idx X :=
    { toFun := fun ⟨i, f⟩ ↦ ⟨i.down, f.hom.comp (η _)⟩
      invFun := fun ⟨n, s⟩ ↦ ⟨⟨n⟩, represent X n s⟩
      left_inv := by rintro ⟨⟨n⟩, f⟩; rfl
      right_inv := by rintro ⟨n, s⟩; rfl }
  deg _ _ _ := rfl
  rep _ i f := singMap_e f.hom i.down _

omit [Coefficients] in
/-- A universal simplex is contractible. -/
theorem model_contractible (n : ℕ) : ContractibleSpace (Δ.{u} n) :=
  Homeomorph.ulift.contractibleSpace_iff.mpr inferInstance

/-- Nonempty spaces have a basis element of degree zero. -/
theorem sing_vertex (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ∃ b, (sing X).g b = 0 :=
  ⟨⟨0, ContinuousMap.const _ (Classical.arbitrary X)⟩, rfl⟩

theorem sing_exact : freeSing.{u}.Exact singular := by
  intro i
  have := model_contractible.{u} i.down
  exact ⟨sing_acyclic (Δ i.down), sing_vertex (Δ i.down)⟩

/-- Pairs of spaces. -/
abbrev Pairs := TopCat.{u} × TopCat.{u}

/-- The singular chain functor on products. -/
abbrev prodSing : Diagram Pairs.{u} where
  obj X := sing (X.1 × X.2)
  map f := (singMap (f.1.hom.prodMap f.2.hom)).app
  comp f g := singMap_comp (g.1.hom.prodMap g.2.hom) (f.1.hom.prodMap f.2.hom)
  dm f := (singMap (f.1.hom.prodMap f.2.hom)).d
  gm f := (singMap (f.1.hom.prodMap f.2.hom)).g
  am f := (singMap (f.1.hom.prodMap f.2.hom)).a

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.CWHopfProducts
section _Consolidated_016

/-!
# Natural products and the universal cross product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open CategoryTheory

universe v
variable {D : Type v} [Category.{u} D] {F T U W : Diagram D}

/-- Pointwise tensor product. -/
abbrev pair (F T : Diagram D) : Diagram D where
  obj X := tensor (F.obj X) (T.obj X)
  map f := (tmap (F.act f) (T.act f)).app
  dm f := (tmap (F.act f) (T.act f)).d
  gm f := (tmap (F.act f) (T.act f)).g
  am f := (tmap (F.act f) (T.act f)).a
  comp := by
    intro X Y Z f g x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, tmap_tens, tmap_tens, tmap_tens]
      exact congrArg₂ (fun a b ↦ tens a b) (F.comp f g _) (T.comp f g _)

theorem pair_map (F T : Diagram D) {X Y : D} (f : X ⟶ Y) (x y) :
    (pair F T).map f (tens x y) = tens (F.map f x) (T.map f y) :=
  tmap_tens (F.act f) (T.act f) x y

/-- Tensor two natural transformations. -/
def Transform.prod (f : Transform F T) (g : Transform U W) :
    Transform (pair F U) (pair T W) :=
  mkTransform (fun X ↦ tmap (f.atObj X) (g.atObj X)) (by
    intro X Y a x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, pair_map, tmap_tens, tmap_tens, pair_map]
      exact congrArg₂ (fun a b ↦ tens a b) (f.nat a _) (g.nat a _))

/-- Singular chains on the first space of a pair. -/
abbrev first : Diagram Pairs.{u} where
  obj X := sing X.1
  map f := singular.map f.1
  comp f g := singular.comp f.1 g.1
  dm f := singular.dm f.1
  gm f := singular.gm f.1
  am f := singular.am f.1

/-- Singular chains on the second space of a pair. -/
abbrev second : Diagram Pairs.{u} where
  obj X := sing X.2
  map f := singular.map f.2
  comp f g := singular.comp f.2 g.2
  dm f := singular.dm f.2
  gm f := singular.gm f.2
  am f := singular.am f.2

/-- The tensor product of singular chains is free on pairs of simplices. -/
def freePair : Free (pair first.{u} second) where
  I := freeSing.I × freeSing.I
  M i := (freeSing.M i.1, freeSing.M i.2)
  gen i := (freeSing.gen i.1, freeSing.gen i.2)
  idx X :=
    { toFun := fun ⟨i, f⟩ ↦ (freeSing.idx X.1 ⟨i.1, f.1⟩, freeSing.idx X.2 ⟨i.2, f.2⟩)
      invFun := fun ⟨⟨m, s⟩, ⟨n, t⟩⟩ ↦
        ⟨(⟨m⟩, ⟨n⟩), represent X.1 m s, represent X.2 n t⟩
      left_inv := by rintro ⟨⟨⟨m⟩, ⟨n⟩⟩, ⟨f, g⟩⟩; rfl
      right_inv := by rintro ⟨⟨m, s⟩, ⟨n, t⟩⟩; rfl }
  deg _ _ _ := rfl
  rep := by
    intro X i f
    rw [← tens_e, pair_map]
    exact (congrArg₂ (fun a b ↦ tens a b) (freeSing.rep X.1 i.1 f.1)
      (freeSing.rep X.2 i.2 f.2)).trans (tens_e _ _)

theorem prod_exact : freePair.{u}.Exact prodSing := by
  intro i
  let X := Δ.{u} i.1.down
  let Y := Δ.{u} i.2.down
  have hx : ContractibleSpace X := model_contractible _
  have hy : ContractibleSpace Y := model_contractible _
  exact ⟨sing_acyclic (X × Y), sing_vertex (X × Y)⟩

/-- The natural cross-product map obtained from acyclic models. -/
def cross : Transform (pair first.{u} second) prodSing :=
  freePair.transform prod_exact

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.CWHopfCartan
section _Consolidated_017

/-!
# Naturality of the diagonal and its compatibility with the cross product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open CategoryTheory

variable {A B C D : Chains.{u}}

/-- Exactness of tensor products on contractible models. -/
theorem tensor_exact (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace X] [ContractibleSpace Y] :
    (tensor (sing X) (sing Y)).Acyclic ∧ ∃ b, (tensor (sing X) (sing Y)).g b = 0 := by
  obtain ⟨x, hx⟩ := sing_vertex X
  obtain ⟨y, hy⟩ := sing_vertex Y
  exact ⟨tensor_sing_acyclic X Y, (x, y), congrArg₂ (· + ·) hx hy⟩

theorem diag_exact : freeSing.{u}.Exact (pair singular singular) := by
  intro i
  have := model_contractible.{u} i.down
  exact tensor_exact (Δ i.down) (Δ i.down)

/-- A natural chain diagonal, unique up to homotopy. -/
def diag : Transform singular.{u} (pair singular singular) := freeSing.transform diag_exact

theorem cross_exact : freePair.{u}.Exact (pair prodSing prodSing) := by
  intro i
  let X := Δ.{u} i.1.down
  let Y := Δ.{u} i.2.down
  have hx : ContractibleSpace X := model_contractible _
  have hy : ContractibleSpace Y := model_contractible _
  exact tensor_exact (X × Y) (X × Y)

theorem braid_natural (f : Morphism A C) (g : Morphism B D) (x) :
    (braid C D).app ((tmap (tmap f f) (tmap g g)).app x) =
      (tmap (tmap f g) (tmap f g)).app ((braid A B).app x) := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    obtain ⟨⟨i, j⟩, k, l⟩ := z
    rw [← tens_e, ← tens_e i j, ← tens_e k l, tmap_tens, tmap_tens, tmap_tens,
      braid_tens _ _ (f.g (e_mem _ j)) (g.g (e_mem _ k)),
      braid_tens _ _ (e_mem _ j) (e_mem _ k), map_smul, tmap_tens, tmap_tens, tmap_tens]

private def diagProd : Transform prodSing.{u} (pair prodSing prodSing) :=
  mkTransform (fun X ↦ diag.atObj (TopCat.of (X.1 × X.2))) (by
    intro X Y a x
    exact diag.nat (TopCat.ofHom (a.1.hom.prodMap a.2.hom)) x)

private def diagFirst : Transform first.{u} (pair first first) :=
  mkTransform (fun X ↦ diag.atObj X.1) (by intro X Y a x; exact diag.nat a.1 x)

private def diagSecond : Transform second.{u} (pair second second) :=
  mkTransform (fun X ↦ diag.atObj X.2) (by intro X Y a x; exact diag.nat a.2 x)

private def switch : Transform (pair (pair first.{u} first) (pair second second))
    (pair (pair first second) (pair first second)) :=
  mkTransform (fun X ↦ braid (sing X.1) (sing X.2)) (by
    intro X Y a x
    exact braid_natural (singMap a.1.hom) (singMap a.2.hom) x)

/-- Homology of total chains. -/
def Related (A : Chains.{u}) (x y : V A.B) := ∃ z, A.d z = x - y

theorem Related.map {x y : V A.B} (h : Related A x y) (f : Morphism A B) :
    Related B (f.app x) (f.app y) := by
  obtain ⟨z, hz⟩ := h
  exact ⟨f.app z, by rw [f.d, hz, map_sub]⟩

theorem Related.trans {x y z : V A.B} (h : Related A x y) (g : Related A y z) :
    Related A x z := by
  obtain ⟨a, ha⟩ := h
  obtain ⟨b, hb⟩ := g
  exact ⟨a + b, by rw [map_add, ha, hb]; abel⟩

theorem Related.eq {x y : V A.B} (h : Related A x y) (p : Retraction A) :
    p.R.app x = p.R.app y := by
  obtain ⟨z, hz⟩ := h
  rw [← sub_eq_zero, ← map_sub, ← hz, ← p.R.d, p.closed]

theorem Retraction.related (p : Retraction A) {x : V A.B} (hx : A.d x = 0) :
    Related A x (p.R.app x) :=
  ⟨p.h x, by simpa [hx] using p.dh x⟩

variable (X : Type u) [TopologicalSpace X]

/-- Diagonal on one space. -/
abbrev δ : Morphism (sing X) (tensor (sing X) (sing X)) :=
  diag.atObj (TopCat.of X)

/-- Cross product on two copies of one space. -/
abbrev χ : Morphism (tensor (sing X) (sing X)) (sing (X × X)) :=
  cross.atObj (TopCat.of X, TopCat.of X)

/-- The diagonal of a product is homologous to the product of diagonals
after interchanging the middle two factors with the Koszul sign. -/
theorem cartan {z : V (SX X × SX X)} (hz : (tensor (sing X) (sing X)).d z = 0) :
    Related (tensor (sing (X × X)) (sing (X × X)))
      ((δ (X × X)).app ((χ X).app z))
      ((tmap (χ X) (χ X)).app ((braid (sing X) (sing X)).app
        ((tmap (δ X) (δ X)).app z))) :=
  freePair.homologous cross_exact (diagProd.comp cross)
    ((cross.prod cross).comp (switch.comp (diagFirst.prod diagSecond)))
    (TopCat.of X, TopCat.of X) hz

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.CWHopfCounit
section _Consolidated_018

/-!
# Tensor projections and naturality of augmentation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {I J : Type*}

/-- Evaluate a linear functional on the first tensor factor. -/
def cap (f : V I →ₗ[𝕜] 𝕜) : V (I × J) →ₗ[𝕜] V J :=
  lift (f.smulRight LinearMap.id)

/-- Evaluate a linear functional on the second tensor factor. -/
def capR (f : V J →ₗ[𝕜] 𝕜) : V (I × J) →ₗ[𝕜] V I :=
  lift (f.smulRight LinearMap.id).flip

@[simp]
theorem cap_tens (f : V I →ₗ[𝕜] 𝕜) (x : V I) (y : V J) :
    cap f (tens x y) = f x • y := by simp [cap]

@[simp]
theorem capR_tens (f : V J →ₗ[𝕜] 𝕜) (x : V I) (y : V J) :
    capR f (tens x y) = f y • x := by simp [capR]

private theorem aug_sign (A : Chains.{u}) (x : V A.B) : aug A.g (sign A x) = aug A.g x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i =>
    rw [sign_e, map_smul, aug_e]
    split <;> simp_all

universe v
variable {E : Type v} [CategoryTheory.Category.{u} E]

/-- Tensor projection to the first factor. -/
def fst (A B : Chains.{u}) : Morphism (tensor A B) A where
  app := capR (aug B.g)
  d x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, d_tens, map_add, capR_tens, capR_tens, capR_tens, B.ad]
      simp only [zero_smul, add_zero, map_smul]
  g := by
    intro n x hx
    refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun z hz ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ _ ha
    · obtain ⟨i, j⟩ := z
      change A.g i + B.g j = n at hz
      rw [← tens_e, capR_tens, aug_e]
      split
      · rename_i h
        simp only [h, add_zero] at hz
        rw [one_smul, ← hz]
        exact e_mem _ _
      · simp
  a x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, aug_tens, capR_tens, map_smul, smul_eq_mul, mul_comm]

theorem fst_map {A B C D : Chains.{u}} (f : Morphism A C) (g : Morphism B D) (x) :
    capR (aug D.g) ((tmap f g).app x) = f.app (capR (aug B.g) x) := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, tmap_tens, capR_tens, capR_tens, g.a, map_smul]

/-- Natural projection to factor one. -/
def projOne (F T : Diagram E) : Transform (pair F T) F :=
  mkTransform (fun X ↦ fst (F.obj X) (T.obj X))
    (fun a x ↦ fst_map (F.act a) (T.act a) x)

/-- Tensor projection to the second factor. -/
def snd (A B : Chains.{u}) : Morphism (tensor A B) B where
  app := cap (aug A.g)
  d x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, d_tens, map_add, cap_tens, cap_tens, cap_tens, A.ad, aug_sign]
      simp only [zero_smul, zero_add, map_smul]
  g := by
    intro n x hx
    refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun z hz ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ _ ha
    · obtain ⟨i, j⟩ := z
      change A.g i + B.g j = n at hz
      rw [← tens_e, cap_tens, aug_e]
      split
      · rename_i h
        simp only [h, zero_add] at hz
        rw [one_smul, ← hz]
        exact e_mem _ _
      · simp
  a x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, aug_tens, cap_tens, map_smul, smul_eq_mul]

theorem snd_map {A B C D : Chains.{u}} (f : Morphism A C) (g : Morphism B D) (x) :
    cap (aug C.g) ((tmap f g).app x) = g.app (cap (aug A.g) x) := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, tmap_tens, cap_tens, cap_tens, f.a, map_smul]

/-- Natural projection to factor two. -/
def projTwo (F T : Diagram E) : Transform (pair F T) T :=
  mkTransform (fun X ↦ snd (F.obj X) (T.obj X))
    (fun a x ↦ snd_map (F.act a) (T.act a) x)

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.CWHopfCompatibility
section _Consolidated_019

/-!
# Projected operations on representative cycles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {A B C : Chains.{u}}

theorem through (f : Morphism A B) (p : Retraction A) (q : Retraction B)
    {x : V A.B} (hx : A.d x = 0) :
    q.R.app (f.app x) = q.R.app (f.app (p.R.app x)) :=
  ((p.related hx).map f).eq q

theorem compose_tmap (f : Morphism B C) (g : Morphism A B) (x) :
    (tmap f f).app ((tmap g g).app x) = (tmap (f.comp g) (f.comp g)).app x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    obtain ⟨i, j⟩ := z
    rw [← tens_e, tmap_tens, tmap_tens, tmap_tens]
    rfl

variable {X : Type u} [TopologicalSpace X]

/-- A projection preserves its representative cycles. -/
theorem Split.cycle (s : Split X) {x} (h : s.P x = x) : (sing X).d x = 0 :=
  h ▸ s.closed x

namespace Split

variable (s : Split X)

/-- Tensor product of the two projections. -/
abbrev PP : Morphism (tensor (sing X) (sing X)) (tensor (sing X) (sing X)) :=
  tmap s.retraction.R s.retraction.R

/-- The diagonal projected onto chosen representatives. -/
abbrev com : Morphism (sing X) (tensor (sing X) (sing X)) := s.PP.comp (δ X)

theorem first_com {x} (h : s.P x = x) :
    capR (aug (sing X).g) (s.com.app x) = x := by
  have he : Related (sing X) (capR (aug (sing X).g) ((δ X).app x)) x :=
    freeSing.homologous sing_exact ((projOne singular singular).comp diag)
      (Transform.id singular) (TopCat.of X) (s.cycle h)
  exact (fst_map s.retraction.R s.retraction.R _).trans ((he.eq s.retraction).trans h)

theorem second_com {x} (h : s.P x = x) :
    cap (aug (sing X).g) (s.com.app x) = x := by
  have he : Related (sing X) (cap (aug (sing X).g) ((δ X).app x)) x :=
    freeSing.homologous sing_exact ((projTwo singular singular).comp diag)
      (Transform.id singular) (TopCat.of X) (s.cycle h)
  exact (snd_map s.retraction.R s.retraction.R _).trans ((he.eq s.retraction).trans h)

variable [HSpace X]

/-- Product of total singular chains induced by an H-space multiplication. -/
abbrev μ (X : Type u) [TopologicalSpace X] [HSpace X] :
    Morphism (tensor (sing X) (sing X)) (sing X) :=
  (singMap HSpace.hmul).comp (χ X)

/-- Multiplication projected onto representatives. -/
abbrev mul : Morphism (tensor (sing X) (sing X)) (sing X) :=
  s.retraction.R.comp (μ X)

private theorem cartan_mul {z : V (SX X × SX X)} (hz : (tensor (sing X) (sing X)).d z = 0) :
    Related (tensor (sing X) (sing X))
      ((δ X).app ((μ X).app z))
      ((tmap (μ X) (μ X)).app ((braid (sing X) (sing X)).app
        ((tmap (δ X) (δ X)).app z))) := by
  let m : Morphism (sing (X × X)) (sing X) := singMap HSpace.hmul
  have hn (x) : (δ X).app (m.app x) = (tmap m m).app ((δ (X × X)).app x) :=
    diag.nat (TopCat.ofHom HSpace.hmul) x
  have h := (cartan X hz).map (tmap m m)
  rw [← hn, compose_tmap] at h
  exact h

/-- The coproduct respects multiplication on cycles, with the middle factors interchanged. -/
theorem compatible {x y : V (SX X)} (hx : s.P x = x) (hy : s.P y = y) :
    s.com.app (s.mul.app (tens x y)) =
      (tmap s.mul s.mul).app ((braid (sing X) (sing X)).app
        (tens (s.com.app x) (s.com.app y))) := by
  let z := tens x y
  let b := braid (sing X) (sing X)
  let r := s.retraction.tensor s.retraction
  let w := (tmap (δ X) (δ X)).app z
  let a := (tmap (μ X) (μ X)).comp b
  have hz : (tensor (sing X) (sing X)).d z = 0 := by
    dsimp only [z]
    rw [d_tens, s.cycle hx, s.cycle hy]
    simp
  have hw : (tensor (tensor (sing X) (sing X)) (tensor (sing X) (sing X))).d w = 0 := by
    dsimp only [w]
    rw [ (tmap (δ X) (δ X)).d, hz, map_zero]
  have hm : (sing X).d ((μ X).app z) = 0 := by rw [(μ X).d, hz, map_zero]
  calc
    _ = r.R.app ((δ X).app ((μ X).app z)) := (through (δ X) s.retraction r hm).symm
    _ = r.R.app (a.app w) := (cartan_mul hz).eq r
    _ = r.R.app (a.app ((r.tensor r).R.app w)) := through a (r.tensor r) r hw
    _ = _ := by
      change (tmap s.retraction.R s.retraction.R).app
        ((tmap (μ X) (μ X)).app (b.app ((tmap s.PP s.PP).app
          ((tmap (δ X) (δ X)).app (tens x y))))) = _
      rw [compose_tmap, tmap_tens, tmap_tens]
      rfl

end Split

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.CWHopfUnit
section _Consolidated_020

/-!
# Units for the product induced by an H-space multiplication

The projection of the cross product of two cycles agrees up to a boundary
with evaluation of the augmentation on the omitted factor. For the unit
cycle the naturality of the cross product reduces multiplication to the
left or right unit map, which is homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

open CategoryTheory

universe u

private def pr₁ : Transform prodSing.{u} first :=
  mkTransform (fun _ ↦ singMap ContinuousMap.fst) (by
    intro X Y f x
    exact (singMap_comp ContinuousMap.fst (f.1.hom.prodMap f.2.hom) x).symm.trans
      (singMap_comp f.1.hom ContinuousMap.fst x))

private def pr₂ : Transform prodSing.{u} second :=
  mkTransform (fun _ ↦ singMap ContinuousMap.snd) (by
    intro X Y f x
    exact (singMap_comp ContinuousMap.snd (f.1.hom.prodMap f.2.hom) x).symm.trans
      (singMap_comp f.2.hom ContinuousMap.snd x))

private lemma first_exact : freePair.{u}.Exact first := fun i ↦ sing_exact i.1

private lemma second_exact : freePair.{u}.Exact second := fun i ↦ sing_exact i.2

variable {X : Type u} [TopologicalSpace X]

private lemma project_homotopic (s : Split X) (f : C(X, X))
    (hf : f.Homotopic (ContinuousMap.id X)) (x : V (SX X)) :
    s.P ((singMap f).app (s.P x)) = s.P x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i =>
    obtain ⟨n, σ⟩ := i
    rw [← incl_e, s.P_incl, singMap_incl, s.P_incl, s.homotopy _ _ hf, concreteMapChain_id,
      LinearMap.id_apply, s.pi]

private lemma project_homologous (s : Split X) (f : C(X, X))
    (hf : f.Homotopic (ContinuousMap.id X)) (x : V (SX X)) (hx : s.P x = x)
    (u w : V (SX X)) (hw : (sing X).d w = u - x) : s.P ((singMap f).app u) = x := by
  have h := s.kills ((singMap f).app w)
  rw [(singMap f).d, hw, map_sub, map_sub, sub_eq_zero] at h
  rw [h]
  simpa only [hx] using project_homotopic s f hf x

private lemma cross_nat (f g : C(X, X)) (x y : V (SX X)) :
    cross.app (TopCat.of X, TopCat.of X) (tens ((singMap f).app x) ((singMap g).app y)) =
    (singMap (f.prodMap g)).app (cross.app (TopCat.of X, TopCat.of X) (tens x y)) := by
  let a : (TopCat.of X, TopCat.of X) ⟶ (TopCat.of X, TopCat.of X) :=
    (TopCat.ofHom f, TopCat.ofHom g)
  have h := cross.nat a (tens x y)
  rw [pair_map] at h
  exact h

variable [HSpace X]

/-- The singular zero-simplex at the distinguished point of an H-space. -/
def one : V (SX X) := e ⟨0, ContinuousMap.const _ HSpace.e⟩

theorem one_mem : one ∈ G (sing X).g 0 := e_mem _ _

theorem d_one : (sing X).d one = 0 := (sing X).d_zero one_mem

theorem aug_one : aug (sing X).g one = 1 := by rw [one, aug_e]; rfl

private lemma constant_one :
    (singMap (ContinuousMap.const X (HSpace.e : X))).app one = one := by
  rw [one, singMap_e]
  rfl

theorem unit_left (s : Split X) (x : V (SX X)) (hx : s.P x = x) :
    s.P ((singMap HSpace.hmul).app (cross.app (TopCat.of X, TopCat.of X) (tens one x))) = x := by
  have hdx := s.closed x
  rw [hx] at hdx
  have hcy : (tensor (sing X) (sing X)).d (tens one x) = 0 := by
    rw [d_tens, d_one, hdx]
    simp
  obtain ⟨w, hw⟩ := freePair.homologous second_exact (pr₂.comp cross) (projTwo first second)
    (TopCat.of X, TopCat.of X) (x := tens one x) hcy
  let y := cross.app (TopCat.of X, TopCat.of X) (tens one x)
  change (sing X).d w = (singMap ContinuousMap.snd).app y - cap (aug (sing X).g) (tens one x)
    at hw
  rw [cap_tens, aug_one, one_smul] at hw
  have h := cross_nat (ContinuousMap.const X HSpace.e) (ContinuousMap.id X) one x
  rw [constant_one, singMap_id] at h
  rw [h, ← singMap_comp]
  let f := HSpace.hmul.comp ((ContinuousMap.const X HSpace.e).prodMk (ContinuousMap.id X))
  change s.P ((singMap (f.comp ContinuousMap.snd)).app y) = x
  rw [singMap_comp]
  exact project_homologous s f ⟨HSpace.eHmul.toHomotopy⟩ x hx _ w hw

theorem unit_right (s : Split X) (x : V (SX X)) (hx : s.P x = x) :
    s.P ((singMap HSpace.hmul).app (cross.app (TopCat.of X, TopCat.of X) (tens x one))) = x := by
  have hdx := s.closed x
  rw [hx] at hdx
  have hcy : (tensor (sing X) (sing X)).d (tens x one) = 0 := by
    rw [d_tens, d_one, hdx]
    simp
  obtain ⟨w, hw⟩ := freePair.homologous first_exact (pr₁.comp cross) (projOne first second)
    (TopCat.of X, TopCat.of X) (x := tens x one) hcy
  let y := cross.app (TopCat.of X, TopCat.of X) (tens x one)
  change (sing X).d w = (singMap ContinuousMap.fst).app y -
    capR (aug (sing X).g) (tens x one) at hw
  rw [capR_tens, aug_one, one_smul] at hw
  have h := cross_nat (ContinuousMap.id X) (ContinuousMap.const X HSpace.e) x one
  rw [constant_one, singMap_id] at h
  rw [h, ← singMap_comp]
  let f := HSpace.hmul.comp ((ContinuousMap.id X).prodMk (ContinuousMap.const X HSpace.e))
  change s.P ((singMap (f.comp ContinuousMap.fst)).app y) = x
  rw [singMap_comp]
  exact project_homologous s f ⟨HSpace.hmulE.toHomotopy⟩ x hx _ w hw

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.CWHopfPrimitive
section _Consolidated_021

/-!
# Primitivity in the first nonvanishing positive degree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open Convexity

namespace Split
variable {X : Type u} [TopologicalSpace X] [HSpace X] (s : Split X)

/-- Representative of the unit in degree zero. -/
def U : V (SX X) := s.P one

theorem U_mem : s.U ∈ G (sing X).g 0 := s.retraction.R.g one_mem

theorem mul_U_left (x : V (SX X)) (h : s.P x = x) : s.mul.app (tens s.U x) = x := by
  have hz : (tensor (sing X) (sing X)).d (tens one x) = 0 := by
    rw [d_tens, d_one, s.cycle h]
    simp
  have ht : s.mul.app (tens one x) =
      s.mul.app ((tmap s.retraction.R s.retraction.R).app (tens one x)) :=
    through (μ X) (s.retraction.tensor s.retraction) s.retraction hz
  rw [tmap_tens] at ht
  change s.mul.app (tens one x) = s.mul.app (tens s.U (s.P x)) at ht
  rw [h] at ht
  exact ht.symm.trans (unit_left s x h)

theorem mul_U_right (x : V (SX X)) (h : s.P x = x) : s.mul.app (tens x s.U) = x := by
  have hz : (tensor (sing X) (sing X)).d (tens x one) = 0 := by
    rw [d_tens, s.cycle h, d_one]
    simp
  have ht : s.mul.app (tens x one) =
      s.mul.app ((tmap s.retraction.R s.retraction.R).app (tens x one)) :=
    through (μ X) (s.retraction.tensor s.retraction) s.retraction hz
  rw [tmap_tens] at ht
  change s.mul.app (tens x one) = s.mul.app (tens (s.P x) s.U) at ht
  rw [h] at ht
  exact ht.symm.trans (unit_right s x h)

variable [PathConnectedSpace X]

theorem vertex_eq (i : SX X) (hi : (sing X).g i = 0) : s.P (e i) = s.U := by
  obtain ⟨n, t⟩ := i
  change n = 0 at hi
  subst n
  obtain ⟨γ⟩ := PathConnectedSpace.joined (HSpace.e : X) (t (.single 0))
  have h0 : (pathToSimplex γ).comp (stdFaceMap (0 : Fin 2)) = t := by
    ext x
    have hx : x = .single 0 := Subsingleton.elim x _
    subst x
    simp [stdFaceMap, pathToSimplex, StdSimplex.map_single]
  have h1 : (pathToSimplex γ).comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 HSpace.e := by
    ext x
    have hx : x = .single 0 := Subsingleton.elim x _
    subst x
    simp [stdFaceMap, pathToSimplex, constSimplex, StdSimplex.map_single]
  have hp := s.kills (incl X 1 (Finsupp.single (pathToSimplex γ) 1))
  rw [d_incl, concreteBoundary_single, Fin.sum_univ_two] at hp
  simp only [h0, h1, Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one,
    neg_smul, ← sub_eq_add_neg, map_sub, sub_eq_zero] at hp
  change s.P (incl X 0 (e t)) = s.P (incl X 0 (e (constSimplex 0 HSpace.e))) at hp
  rw [incl_e, incl_e] at hp
  exact hp

omit [HSpace X] [PathConnectedSpace X] in
theorem PP_tens (x y) : s.PP.app (tens x y) = tens (s.P x) (s.P y) :=
  tmap_tens _ _ _ _

omit [HSpace X] [PathConnectedSpace X] in
theorem P_mem {n x} (h : x ∈ G (sing X).g n) : s.P x ∈ G (sing X).g n :=
  s.retraction.R.g h

/-- Only the two end bidegrees can contribute to the diagonal in least positive degree. -/
theorem primitive {m : ℕ} (hm : 0 < m)
    (hl : ∀ n, 0 < n → n < m → ∀ x ∈ G (sing X).g n, s.P x = 0)
    {z} (hz : z ∈ G (sing X).g m) (hp : s.P z = z) :
    s.com.app z = tens z s.U + tens s.U z := by
  let a := aug (sing X).g
  have hsplit (w) (hw : w ∈ G (tensor (sing X) (sing X)).g m) :
      s.PP.app w = tens (capR a (s.PP.app w)) s.U + tens s.U (cap a (s.PP.app w)) := by
    refine glin hw (by simp) (fun _ _ ha hb ↦ ?_) (fun r x hx ↦ ?_) (fun p h ↦ ?_)
    · simp only [map_add, LinearMap.add_apply]
      rw [add_add_add_comm]
      exact congrArg₂ (· + ·) ha hb
    · rw [map_smul, map_smul, map_smul, map_smul, map_smul, LinearMap.smul_apply, ← smul_add]
      exact congrArg (r • ·) hx
    obtain ⟨i, j⟩ := p
    change (sing X).g i + (sing X).g j = m at h
    rw [← tens_e, PP_tens, capR_tens, cap_tens]
    dsimp only [a]
    rw [s.aug_P, s.aug_P, aug_e, aug_e]
    by_cases hi : (sing X).g i = 0
    · have hj : (sing X).g j ≠ 0 := by omega
      rw [ite_eq_right hj, ite_eq_left hi, s.vertex_eq i hi]
      simp
    by_cases hj : (sing X).g j = 0
    · rw [ite_eq_right hi, ite_eq_left hj, s.vertex_eq j hj]
      simp
    rw [ite_eq_right hi, ite_eq_right hj,
      hl ((sing X).g i) (by omega) (by omega) _ (e_mem (sing X).g i)]
    simp
  have hs := hsplit _ ((δ X).g hz)
  change s.com.app z = tens (capR a (s.com.app z)) s.U + tens s.U (cap a (s.com.app z)) at hs
  rw [s.first_com hp, s.second_com hp] at hs
  exact hs

end Split

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.CWHopfCap
section _Consolidated_022

/-!
# The cap product and multiplication by a primitive class

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

namespace Split

variable {X : Type u} [TopologicalSpace X] (s : Split X) {m : ℕ}
  {u : V (SX X) →ₗ[𝕜] 𝕜}

/-- Cap product on representatives using the projected diagonal. -/
def lower (u : V (SX X) →ₗ[𝕜] 𝕜) : Module.End 𝕜 (V (SX X)) :=
  (cap u).comp s.com.app

theorem lower_fixed (u : V (SX X) →ₗ[𝕜] 𝕜) (x) :
    s.P (s.lower u x) = s.lower u x := by
  suffices he : ∀ w, s.P (cap u (s.PP.app w)) = cap u (s.PP.app w) from he ((δ X).app x)
  intro w
  induction w using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis p =>
    obtain ⟨i, j⟩ := p
    rw [← tens_e, s.PP_tens, cap_tens, map_smul, s.idempotent]

theorem lower_mem (hu : ∀ p, p ≠ m → ∀ x ∈ G (sing X).g p, u x = 0)
    {n : ℕ} {x} (hx : x ∈ G (sing X).g n) :
    s.lower u x ∈ G (sing X).g (n - m) ∧ (n < m → s.lower u x = 0) := by
  suffices he : ∀ w ∈ G (tensor (sing X) (sing X)).g n,
      cap u w ∈ G (sing X).g (n - m) ∧ (n < m → cap u w = 0) from he _ (s.com.g hx)
  intro w hw
  refine glin hw (by simp) (fun _ _ ha hb ↦ ?_) (fun r _ ha ↦ ?_) (fun z h ↦ ?_)
  · rw [map_add]
    exact ⟨Submodule.add_mem _ ha.1 hb.1, fun h ↦ by rw [ha.2 h, hb.2 h, add_zero]⟩
  · rw [map_smul]
    exact ⟨Submodule.smul_mem _ _ ha.1, fun h ↦ by rw [ha.2 h, smul_zero]⟩
  obtain ⟨i, j⟩ := z
  change (sing X).g i + (sing X).g j = n at h
  rw [← tens_e, cap_tens]
  by_cases hi : (sing X).g i = m
  · exact ⟨Submodule.smul_mem _ _ (by rw [show n - m = (sing X).g j by omega]; exact e_mem _ _),
      fun _ ↦ by omega⟩
  · rw [hu _ hi _ (e_mem _ i), zero_smul]
    simp

variable [HSpace X] {z : V (SX X)}

/-- Left multiplication by a representative. -/
def raise (z : V (SX X)) : Module.End 𝕜 (V (SX X)) :=
  s.mul.app.comp (tens z)

theorem raise_fixed (z x) : s.P (s.raise z x) = s.raise z x :=
  s.idempotent _

theorem raise_mem (hz : z ∈ G (sing X).g m) {n : ℕ} {x} (hx : x ∈ G (sing X).g n) :
    s.raise z x ∈ G (sing X).g (m + n) := s.mul.g (tens_mem _ _ hz hx)

omit [HSpace X] in
private theorem sign_move {n : ℕ} {x} (hx : x ∈ G (sing X).g n)
    (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0) (y : V (SX X)) :
    (-1 : 𝕜) ^ (m * n) • (u x • y) = (-1 : 𝕜) ^ m • (u x • y) := by
  by_cases h : n = m
  · subst n
    rw [pow_mul]
    rcases Nat.even_or_odd m with hm | hm
    · rw [hm.neg_one_pow, one_pow]
    · rw [hm.neg_one_pow, hm.neg_one_pow]
  · rw [hu n h _ hx, zero_smul, smul_zero, smul_zero]

variable [PathConnectedSpace X]

private theorem eval_raise (hz : z ∈ G (sing X).g m) (hp : s.P z = z)
    (huz : u z = 1) (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0) (i : SX X) :
    u (s.mul.app (tens z (s.P (e i)))) = aug (sing X).g (s.P (e i)) := by
  rw [s.aug_P, aug_e]
  by_cases hi : (sing X).g i = 0
  · rw [ite_eq_left hi, s.vertex_eq i hi, s.mul_U_right z hp, huz]
  · rw [ite_eq_right hi]
    exact hu (m + (sing X).g i) (by omega) _ (s.raise_mem hz (s.P_mem (e_mem _ i)))

private theorem cap_mul (hz : z ∈ G (sing X).g m) (hp : s.P z = z)
    (huz : u z = 1) (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0) (w) :
    cap u ((tmap s.mul s.mul).app ((braid (sing X) (sing X)).app
      (tens (tens z s.U + tens s.U z) (s.PP.app w)))) =
      cap (aug (sing X).g) (s.PP.app w) +
        (-1 : 𝕜) ^ m • s.raise z (cap u (s.PP.app w)) := by
  induction w using lin with
  | zero => simp
  | add _ _ ha hb =>
    generalize tens z s.U + tens s.U z = t at ha hb ⊢
    simp only [map_add, ha, hb, smul_add]
    abel
  | smul r _ ha => simp only [map_smul, ha, smul_add]; rw [smul_comm r]
  | basis p =>
    obtain ⟨i, j⟩ := p
    have hi := s.P_mem (e_mem (sing X).g i)
    rw [← tens_e, s.PP_tens, LinearMap.map_add, LinearMap.add_apply,
      map_add, braid_tens _ _ s.U_mem hi, braid_tens _ _ hz hi, zero_mul, pow_zero, one_smul,
      map_add, map_smul, tmap_tens, tmap_tens, s.mul_U_left _ (s.idempotent _),
      s.mul_U_left _ (s.idempotent _), map_add, map_smul, cap_tens, cap_tens,
      cap_tens, cap_tens, s.eval_raise hz hp huz hu, sign_move hi hu, map_smul]
    rfl

/-- The cap product and left multiplication have graded commutator equal to the
identity on homology. The two terms in the coproduct of the primitive class give
the correction term and the identity respectively. -/
theorem commutator (hm : 0 < m)
    (hl : ∀ n, 0 < n → n < m → ∀ x ∈ G (sing X).g n, s.P x = 0)
    (hz : z ∈ G (sing X).g m) (hp : s.P z = z) (huz : u z = 1)
    (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0)
    (x) (hx : s.P x = x) :
    s.lower u (s.raise z x) = x + (-1 : 𝕜) ^ m • s.raise z (s.lower u x) := by
  change cap u (s.com.app (s.mul.app (tens z x))) = _
  rw [s.compatible hp hx, s.primitive hm hl hz hp]
  exact (s.cap_mul hz hp huz hu ((δ X).app x)).trans
    (congrArg (· + (-1 : 𝕜) ^ m • s.raise z (s.lower u x)) (s.second_com hx))

end Split

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.CWHopf
section _Consolidated_023

/-!
# The Euler characteristic of a compact connected H-space

In the first nonzero positive degree, multiplication by a class and cap product
by a dual class have graded commutator equal to the identity. The alternating
trace of a graded commutator vanishes. This argument needs no associativity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- **Acyclic simply connected spaces are aspherical**, a consequence of the Hurewicz theorem
(`TopologyByExample.hurewiczAcyclic`), stated with instance hypotheses. -/
theorem asphericalSpace_of_acyclic_simplyConnected {X : Type*} [TopologicalSpace X]
    [AcyclicSpace X] [SimplyConnectedSpace X] : AsphericalSpace X :=
  hurewiczAcyclic X ‹_› ‹_›

end TopologyByExample

namespace TopologyByExample.CWComplexes

open Hopf

variable {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    [PreconnectedSpace X] [AdmitsHSpaceStructure X]

omit [CompactSpace X] in
private theorem euler_cast (K : Type) [Field K] {z : ℤ} (hz : HasEulerOver K X z)
    (h : ∃ n, 0 < n ∧ ¬Subsingleton (SingularHomology K X n)) : (z : K) = 0 := by
  let : Coefficients := ⟨K, inferInstance⟩
  obtain ⟨hX⟩ := AdmitsHSpaceStructure.out (X := X)
  let : HSpace X := hX
  have : Nonempty X := ⟨HSpace.e⟩
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  obtain ⟨s⟩ := exists_split X
  have heuler := hz
  obtain ⟨m, hm, hl, z, hz, hp, u, huz, hu⟩ := s.detect h
  refine s.euler ⟨m, hm, s.raise z, s.lower u, fun _ x hx _ ↦ ?_, fun _ x hx _ ↦ ?_,
    s.commutator hm hl hz hp huz hu⟩ heuler
  · exact ⟨s.raise_mem hz hx, s.raise_fixed _ _⟩
  · obtain ⟨hd, hv⟩ := s.lower_mem hu hx
    exact ⟨hd, s.lower_fixed _ _, hv⟩

/-- The rational Euler characteristic vanishes in the presence of positive
rational homology. -/
theorem cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero
    (h : ¬RationallyAcyclicSpace X) : EulerCharacteristicZeroSpace X := by
  obtain ⟨hX⟩ := AdmitsHSpaceStructure.out (X := X)
  let : HSpace X := hX
  have : Nonempty X := ⟨HSpace.e⟩
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  obtain ⟨z, he⟩ := cw_compact_hasEuler_all X
  have hz := he ℚ
  have hzero : (z : ℚ) = 0 := by
    apply euler_cast ℚ hz
    by_contra! hn
    exact h ⟨inferInstance, hn⟩
  have h0 : z = 0 := by exact_mod_cast hzero
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hz.value.and hz.bounded)
  exact ⟨N + 1, fun n hn ↦ (hN n (by omega)).2, hz.finite, (hN N le_rfl).1.trans h0⟩

/-- If rational homology is trivial in positive degrees, then so is homology
over every prime field. This rules out torsion in integral homology. -/
theorem cw_compact_hSpace_rationallyAcyclic_contractible [h : RationallyAcyclicSpace X] :
    ContractibleSpace X := by
  have := cw_compact_finitelyGeneratedHomology (X := X)
  have := cw_rationallyAcyclic_hSpace_simplyConnected (X := X)
  have ha : AcyclicSpace X := by
    apply rationallyAcyclic_acyclic_of_mod_primes
    intro p hp m
    by_contra hn
    obtain ⟨z, he⟩ := cw_compact_hasEuler_all X
    have h1 := (he ℚ).unique HasEulerOver.of_acyclic
    have h0 := euler_cast (ZMod p) (he (ZMod p)) ⟨m + 1, Nat.succ_pos m, hn⟩
    simp [h1] at h0
  have : AsphericalSpace X := asphericalSpace_of_acyclic_simplyConnected
  exact cw_simplyConnected_aspherical_contractible

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem cw_compact_connected_hSpace_not_contractible_eulerZero
    (h : ¬ContractibleSpace X) : EulerCharacteristicZeroSpace X :=
  cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero
    fun _ ↦ h cw_compact_hSpace_rationallyAcyclic_contractible

end TopologyByExample.CWComplexes

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.CWLocalFilling
section _Consolidated_024

/-!
# Local filling of rational cycles

A nullhomotopy factors the original map through a contractible space, namely the
space of paths ending at the final point. This lets us fill cycles in a larger
ball by the same argument as in a rationally acyclic space. In degree zero we
join all vertices to a common point by paths and use the augmentation condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity
open scoped unitInterval

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private abbrev aug (X : Type*) [TopologicalSpace X] : ConcreteChain ℚ X 0 →ₗ[ℚ] ℚ :=
  Finsupp.lsum ℚ (fun _ ↦ (LinearMap.id : ℚ →ₗ[ℚ] ℚ))

private lemma path_boundary (x : X) (s : C(StdSimplex ℝ (Fin 1), X)) (r : ℚ)
    (γ : Path x (s (.single 0))) :
    concreteBoundary ℚ X 0 (Finsupp.single (pathToSimplex γ) r) =
      Finsupp.single s r - Finsupp.single (constSimplex 0 x) r := by
  rw [concreteBoundary_single, Fin.sum_univ_two]
  have h0 : (pathToSimplex γ).comp (stdFaceMap (0 : Fin 2)) = s := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t _
    subst t
    simp [stdFaceMap, pathToSimplex, StdSimplex.map_single]
  have h1 : (pathToSimplex γ).comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 x := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t _
    subst t
    simp [stdFaceMap, pathToSimplex, constSimplex, StdSimplex.map_single]
  simp only [h0, h1, Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul,
    sub_eq_add_neg]

private lemma fill_sub_aug [PathConnectedSpace X] (x : X) (z : ConcreteChain ℚ X 0) :
    z - Finsupp.single (constSimplex 0 x) (aug X z) ∈
      LinearMap.range (concreteBoundary ℚ X 0) := by
  refine Finsupp.induction_linear z (by simp) (fun a b ha hb ↦ ?_) fun s r ↦ ?_
  · rw [map_add, Finsupp.single_add, add_sub_add_comm]
    exact Submodule.add_mem _ ha hb
  · simp only [aug, Finsupp.lsum_single, LinearMap.id_apply]
    obtain ⟨γ⟩ := PathConnectedSpace.joined x (s (.single 0))
    exact ⟨_, path_boundary x s r γ⟩

/-- Every augmented cycle in a rationally acyclic space is a boundary. -/
theorem global_fill [hX : RationallyAcyclicSpace X] (n : ℕ) (z : ConcreteChain ℚ X n)
    (h : IsCycle n z) : ∃ w, concreteBoundary ℚ X n w = z := by
  cases n with
  | zero =>
    have := hX.pathConnected
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    change aug X z = 0 at h
    simpa only [h, Finsupp.single_zero, sub_zero, LinearMap.mem_range] using fill_sub_aug x z
  | succ n =>
    have := hX.vanish (n + 1) (Nat.succ_pos n)
    exact concrete_boundary_exists z h

private lemma aug_map (f : C(X, Y)) (z : ConcreteChain ℚ X 0) :
    aug Y (concreteMapChain ℚ f 0 z) = aug X z := by
  refine Finsupp.induction_linear z (by simp) (fun _ _ ha hb ↦ by
    simp only [map_add, ha, hb]) fun s r ↦ ?_
  simp [aug]

private lemma d_map (f : C(X, Y)) (n : ℕ) (z : ConcreteChain ℚ X (n + 1)) :
    concreteBoundary ℚ Y n (concreteMapChain ℚ f _ z) =
      concreteMapChain ℚ f _ (concreteBoundary ℚ X n z) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ f n) z

private lemma cycle_map (f : C(X, Y)) {n : ℕ} {z : ConcreteChain ℚ X n} (h : IsCycle n z) :
    IsCycle n (concreteMapChain ℚ f n z) := by
  cases n with
  | zero => exact (aug_map f z).trans h
  | succ n =>
    change concreteBoundary ℚ X n z = 0 at h
    exact (d_map f n z).trans (by rw [h, map_zero])

private abbrev incl (U : Set X) : C(U, X) := ⟨Subtype.val, continuous_subtypeVal⟩

private lemma incl_inj (U : Set X) (n : ℕ) :
    Function.Injective (fun s : C(StdSimplex ℝ (Fin (n + 1)), U) ↦ (incl U).comp s) :=
  fun _ _ he ↦ ContinuousMap.ext fun t ↦ Subtype.ext (ContinuousMap.congr_fun he t)

private lemma restrict_cycle (U : Set X) {n : ℕ} (z : ConcreteChain ℚ X n)
    (hc : IsCycle n z) (hs : ∀ s ∈ z.support, ∀ t, s t ∈ U) :
    ∃ w : ConcreteChain ℚ U n, concreteMapChain ℚ (incl U) n w = z ∧ IsCycle n w := by
  have hr : ∃ w, concreteMapChain ℚ (incl U) n w = z := by
    apply (Finsupp.mem_range_mapDomain_iff _ (incl_inj U n) z).mpr
    intro s hn
    by_contra h
    exact hn ⟨⟨fun t ↦ ⟨s t, hs s (Finsupp.mem_support_iff.mpr h) t⟩,
      s.continuous.subtype_mk _⟩, rfl⟩
  obtain ⟨w, rfl⟩ := hr
  refine ⟨w, rfl, ?_⟩
  cases n with
  | zero => exact (aug_map (incl U) w).symm.trans hc
  | succ n =>
    have hi : Function.Injective (concreteMapChain ℚ (incl U) n) :=
      Finsupp.mapDomain_injective (incl_inj U n)
    apply hi
    rw [← d_map, map_zero]
    exact hc

private abbrev endingAt (y : Y) := {p : C(I, Y) // p 1 = y}

private lemma ending_contractible (y : Y) : ContractibleSpace (endingAt y) := by
  let F : C((I × endingAt y) × I, Y) :=
    ⟨fun p ↦ p.1.2.val (max p.1.1 p.2), by fun_prop⟩
  have hF (p : I × endingAt y) : F.curry p 1 = y := by
    change p.2.val (max p.1 1) = y
    rw [max_eq_right unitInterval.le_one']
    exact p.2.property
  refine (contractible_iff_id_nullhomotopic _).mpr
    ⟨⟨ContinuousMap.const I y, rfl⟩, ⟨{
      toFun := fun p ↦ ⟨F.curry p, hF p⟩
      continuous_toFun := F.curry.continuous.subtype_mk _
      map_zero_left := ?_
      map_one_left := ?_ }⟩⟩
  · intro p
    apply Subtype.ext
    apply ContinuousMap.ext
    intro t
    change p.val (max 0 t) = p.val t
    rw [max_eq_right unitInterval.nonneg']
  · intro p
    apply Subtype.ext
    apply ContinuousMap.ext
    intro t
    change p.val (max 1 t) = y
    rw [max_eq_left unitInterval.le_one']
    exact p.property

private lemma fill_map {f : C(X, Y)} (hf : f.Nullhomotopic)
    {n : ℕ} {z : ConcreteChain ℚ X n} (hc : IsCycle n z) :
    ∃ w, concreteBoundary ℚ Y n w = concreteMapChain ℚ f n z := by
  obtain ⟨y, ⟨H⟩⟩ := hf
  let F : C(X × I, Y) := ⟨fun p ↦ H (p.2, p.1), H.continuous.comp continuous_swap⟩
  let a : C(X, endingAt y) := ⟨fun x ↦ ⟨F.curry x, H.map_one_left x⟩,
    F.curry.continuous.subtype_mk _⟩
  let b : C(endingAt y, Y) := ⟨fun p ↦ p.val 0, by fun_prop⟩
  have he : b.comp a = f := ContinuousMap.ext fun x ↦ H.map_zero_left x
  have := ending_contractible y
  have : RationallyAcyclicSpace (endingAt y) := contractible_rationallyAcyclic
  obtain ⟨w, hw⟩ := global_fill _ _ (cycle_map a hc)
  refine ⟨concreteMapChain ℚ b _ w, ?_⟩
  rw [d_map, hw, ← LinearMap.comp_apply, ← concreteMapChain_comp, he]

/-- For each prescribed radius the augmented cycles supported in a sufficiently
small concentric ball bound inside the prescribed ball, uniformly in the centre. -/
theorem local_fill {Z : Type*} [MetricSpace Z] [CompactSpace Z] [CWComplexSpace Z]
    (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (x : Z) (z : ConcreteChain ℚ Z n), IsCycle n z → Near x δ z →
      ∃ w, concreteBoundary ℚ Z n w = z ∧ Near x ε w := by
  classical
  obtain ⟨δ, hδ, hball⟩ := uniform_local_contraction (Z := Z) hε
  refine ⟨δ, hδ, fun x z hc hs ↦ ?_⟩
  obtain ⟨hsub, hh⟩ := hball x
  obtain ⟨u, hu, hcu⟩ := restrict_cycle (Metric.ball x δ) z hc hs
  obtain ⟨w, hw⟩ := fill_map hh hcu
  refine ⟨concreteMapChain ℚ (incl (Metric.ball x ε)) _ w, ?_, ?_⟩
  · rw [d_map, hw, ← LinearMap.comp_apply, ← concreteMapChain_comp]
    exact hu
  · intro s hs t
    simp only [concreteMapChain, Finsupp.lmapDomain_apply] at hs
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
    exact (a t).property

end TopologyByExample.CWComplexes.Lefschetz

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.CWOrderedRegions
section _Consolidated_025

/-!
# CW structures on the closed ray sum and the hyperbolic region

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

open CWManifolds

/-- The closed rays and the interval carry their usual subdivisions. -/
theorem closedRealRaySums_cw : CWComplexSpace ClosedRealRaySums.Space :=
  sum_cwComplexSpace_iff.mpr
    ⟨sum_cwComplexSpace_iff.mpr ⟨ici_cwComplexSpace, unitInterval_cwComplexSpace⟩,
      ici_cwComplexSpace⟩

private noncomputable def puncturedLine : (ℝ ⊕ ℝ) ≃ₜ {x : ℝ | x ≠ 0} where
  toFun := Sum.elim (fun x ↦ ⟨Real.exp x, (Real.exp_pos x).ne'⟩)
    (fun x ↦ ⟨-Real.exp x, neg_ne_zero.mpr (Real.exp_pos x).ne'⟩)
  invFun x := if 0 < x.val then Sum.inl (Real.log x.val) else Sum.inr (Real.log (-x.val))
  left_inv := by
    rintro (x|x)
    · simp [Real.exp_pos]
    simp [not_lt.mpr (neg_nonpos.mpr (Real.exp_pos x).le)]
  right_inv := by
    intro x
    apply Subtype.ext
    dsimp only
    split
    · rename_i hx; exact Real.exp_log hx
    rename_i hx
    have h : 0 < -x.val := neg_pos.mpr (lt_of_le_of_ne (not_lt.mp hx) x.property)
    simp only [Sum.elim_inr, Real.exp_log h, neg_neg]
  continuous_toFun := (Real.continuous_exp.subtype_mk _).sumElim
    (Real.continuous_exp.neg.subtype_mk _)
  continuous_invFun := by
    rw [continuous_iff_continuousAt]
    intro x
    rcases lt_or_gt_of_ne x.property with hx | hx
    · have h := (Real.continuousAt_log (neg_ne_zero.mpr x.property)).comp
        (f := fun y : {x : ℝ | x ≠ 0} ↦ -y.val)
        (continuous_subtypeVal.neg.continuousAt (x := x))
      apply (continuous_inr.continuousAt.comp h).congr
      filter_upwards [continuous_subtypeVal.continuousAt.eventually
        (gt_mem_nhds hx)] with y hy
      exact (ite_eq_right (not_lt.mpr (le_of_lt hy))).symm
    have h := (Real.continuousAt_log x.property).comp
      (continuous_subtypeVal.continuousAt (x := x))
    apply (continuous_inl.continuousAt.comp h).congr
    filter_upwards [continuous_subtypeVal.continuousAt.eventually
      (lt_mem_nhds hx)] with y hy
    exact (ite_eq_left hy).symm

private noncomputable def shiftRay : Ici (0 : ℝ) ≃ₜ Ici (1 : ℝ) where
  toFun x := ⟨x.val + 1, le_add_of_nonneg_left x.property⟩
  invFun x := ⟨x.val - 1, sub_nonneg.mpr x.property⟩
  left_inv _ := Subtype.ext (add_sub_cancel_right _ _)
  right_inv _ := Subtype.ext (sub_add_cancel _ _)
  continuous_toFun := (continuous_subtypeVal.add continuous_const).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.sub continuous_const).subtype_mk _

/-- Straightening the hyperbolas gives two copies of a closed half-plane. -/
theorem hyperbolicRegion_cw : CWComplexSpace HyperbolicRegion := by
  have : CWComplexSpace (ℝ ⊕ ℝ) := sum_cwComplexSpace_iff.mpr
    ⟨realLine_cwComplexSpace, realLine_cwComplexSpace⟩
  have := ici_cwComplexSpace
  have : CWComplexSpace ((ℝ ⊕ ℝ) × Ici (0 : ℝ)) := prod_cwComplex_of_locallyCompact_left
  exact cwComplexSpace_of_homeomorph ((puncturedLine.prodCongr shiftRay).trans
    HyperbolicRegion.productHomeomorph.symm)

end TopologyByExample.CWComplexes

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.CWProductStabilizer
section _Consolidated_026

/-!
# Point stabilizers of homogeneous compact connected CW complexes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
  [h : HomogeneousSpace X] [PreconnectedSpace X] [Nontrivial X]

/-- A compact connected homogeneous CW complex has no cut points. A cut
point would force a compatible linear order. Deleting its minimum preserves
connectedness, which is incompatible with homogeneity in that case. -/
theorem homogeneous_noCut (p : X) : IsPreconnected ({p}ᶜ : Set X) := by
  by_contra hn
  have : LocallyConnectedSpace X := cw_locallyConnected
  have : MetrizableSpace X := cw_compact_metrizable
  have : SeparableSpace X := cw_compact_separable
  have : IsCompletelyMetrizableSpace X :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  obtain ⟨o, ho⟩ :=
    PolishSpaces.connected_locallyConnected_homogeneous_polish_of_cutPoint_linearlyOrderable
      ⟨p, hn⟩
  obtain ⟨m, -, hm⟩ :=
    isCompact_univ.exists_isMinOn (univ_nonempty (α := X)) continuous_id.continuousOn
  have hmin (x : X) : m ≤ x := hm (mem_univ x)
  obtain ⟨g, hg⟩ := h.out m p
  have he : g '' ({m}ᶜ : Set X) = {p}ᶜ := by
    rw [← hg, Set.image_compl_eq g.bijective, image_singleton]
  apply hn
  rw [← he]
  apply IsPreconnected.image _ g g.continuous.continuousOn
  rintro U V hU hV hc ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  let f (t : X) := max (min x y) t
  have hf : Continuous f := continuous_const.max continuous_id
  have hmxy : m < min x y := lt_min ((hmin x).lt_of_ne (Ne.symm hx))
    ((hmin y).lt_of_ne (Ne.symm hy))
  have hs : range f ⊆ ({m}ᶜ : Set X) := by
    rintro _ ⟨t, rfl⟩
    exact (hmxy.trans_le (le_max_left _ t)).ne'
  obtain ⟨w, hw, hv⟩ := isPreconnected_range hf U V hU hV (hs.trans hc)
    ⟨x, ⟨x, max_eq_right (min_le_left _ _)⟩, hxu⟩
    ⟨y, ⟨y, max_eq_right (min_le_right _ _)⟩, hyv⟩
  exact ⟨w, hs hw, hv⟩

/-- On a nontrivial compact connected homogeneous CW complex, a point
stabilizer acts transitively on its complement. -/
theorem finiteStabilizerOrbits_of_homogeneous (p : X) : FiniteStabilizerOrbits p := by
  classical
  have : T2Space X := cw_t2
  have : FiniteDimensionalSpace X := cw_compact_finiteDimensional
  have hs : StronglyLocallyHomogeneousSpace X :=
    cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
  obtain ⟨a, ha⟩ := exists_ne p
  let R (x : X) := ∃ f : X ≃ₜ X, f p = p ∧ f a = x
  have hloc (x : X) (hx : x ≠ p) :
      ∀ᶠ y in 𝓝 x, y ≠ p ∧ (R x ↔ R y) := by
    obtain ⟨U, ho, hu, hsub, ht⟩ := hs.out x {p}ᶜ isClosed_singleton.isOpen_compl hx
    apply Filter.Eventually.mono (ho.mem_nhds hu)
    intro y hy
    have hp : p ∉ U := fun h ↦ hsub h rfl
    obtain ⟨g, hg, hfix⟩ := ht x hu y hy
    refine ⟨hsub hy, ?_, ?_⟩
    · rintro ⟨f, hf, hfa⟩
      exact ⟨f.trans g, by simp [hf, hfix p hp], by simp [hfa, hg]⟩
    · rintro ⟨f, hf, hfa⟩
      exact ⟨f.trans g.symm, by simp [hf, g.symm_apply_eq.mpr (hfix p hp).symm],
        by simp [hfa, g.symm_apply_eq.mpr hg.symm]⟩
  let S : Set X := {x | x ≠ p ∧ R x}
  let T : Set X := {x | x ≠ p ∧ ¬R x}
  have hs : IsOpen S := isOpen_iff_mem_nhds.mpr fun x hx ↦
    (hloc x hx.1).mono fun y hy ↦ ⟨hy.1, hy.2.mp hx.2⟩
  have ht : IsOpen T := isOpen_iff_mem_nhds.mpr fun x hx ↦
    (hloc x hx.1).mono fun y hy ↦ ⟨hy.1, mt hy.2.mpr hx.2⟩
  refine ⟨{p, a}, by simp, fun x ↦ ?_⟩
  by_cases hx : x = p
  · exact ⟨p, by simp, Homeomorph.refl _, rfl, hx.symm⟩
  refine ⟨a, by simp, show R x from ?_⟩
  by_contra hn
  have hc : ({p}ᶜ : Set X) ⊆ S ∪ T :=
    fun z hz ↦ (em (R z)).imp (fun h ↦ ⟨hz, h⟩) fun h ↦ ⟨hz, h⟩
  obtain ⟨z, _, hz, hz'⟩ := homogeneous_noCut p S T hs ht hc
    ⟨a, ha, ha, Homeomorph.refl X, rfl, rfl⟩ ⟨x, hx, hx, hn⟩
  exact hz'.2 hz.2

end TopologyByExample.CWComplexes

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.CWPunctures
section _Consolidated_027

/-!
# Puncturing compact CW-complexes

Each open cell meets only finitely many components of a puncture.
In the cell containing the puncture, cut the coordinate ball along
the coordinate hyperplanes through the removed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Metric Function

namespace TopologyByExample.CWComplexes

open DendriteTheory

variable {X : Type*} [TopologicalSpace X]

private theorem trace_ball (c : X) {n : ℕ} (f : (Fin n → ℝ) → X)
    (hf : ContinuousOn f (ball 0 1)) (hi : InjOn f (ball 0 1)) :
    (componentTrace c (f '' ball 0 1)).Finite := by
  by_cases h : c ∈ f '' ball 0 1
  · obtain ⟨a, ha, rfl⟩ := h
    let A (j : Fin n) : Set (Fin n → ℝ) := ball 0 1 ∩ {x | x j < a j}
    let B (j : Fin n) : Set (Fin n → ℝ) := ball 0 1 ∩ {x | a j < x j}
    have aux {U : Set (Fin n → ℝ)} (hu : U ⊆ ball 0 1) (hc : Convex ℝ U) (hm : a ∉ U) :
        (componentTrace (f a) (f '' U)).Finite := by
      refine (subsingleton_componentTrace _ (hc.isPreconnected.image _ (hf.mono hu)) ?_).finite
      rintro ⟨y, hy, he⟩
      exact hm (hi (hu hy) ha he ▸ hy)
    have hl (j : Fin n) : IsLinearMap ℝ (fun x : Fin n → ℝ ↦ x j) := ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
    have hh (j) : (componentTrace (f a) (f '' A j) ∪ componentTrace (f a) (f '' B j)).Finite :=
      (aux inter_subset_left ((convex_ball _ _).inter (convex_halfSpace_lt (hl j) (a j)))
        (fun h ↦ lt_irrefl (a j) h.2)).union
      (aux inter_subset_left ((convex_ball _ _).inter (convex_halfSpace_gt (hl j) (a j)))
        (fun h ↦ lt_irrefl (a j) h.2))
    apply (finite_iUnion hh).subset
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, he⟩ := hx
    have hne : y ≠ a := fun h ↦ x.property (he.symm.trans (congrArg f h))
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hne
    refine mem_iUnion.mpr ⟨j, ?_⟩
    rcases lt_or_gt_of_ne hj with hlt | hgt
    · exact Or.inl ⟨x, ⟨y, ⟨hy, hlt⟩, he⟩, rfl⟩
    exact Or.inr ⟨x, ⟨y, ⟨hy, hgt⟩, he⟩, rfl⟩
  exact (subsingleton_componentTrace _ ((convex_ball _ _).isPreconnected.image _ hf) h).finite

/-- Removing a single point from a compact CW-complex leaves finitely many components. -/
theorem finite_puncture [CompactSpace X] [h : CWComplexSpace X] (c : X) :
    Finite (ConnectedComponents ({c}ᶜ : Set X)) := by
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  have : Finite (Σ n, cw.cell n) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  have aux (i : Σ n, cw.cell n) :
      (componentTrace c (CWComplex.openCell (C := (univ : Set X)) i.1 i.2)).Finite := by
    apply trace_ball c (cw.map i.1 i.2)
    · exact (cw.continuousOn i.1 i.2).mono ball_subset_closedBall
    rw [← cw.source_eq i.1 i.2]
    exact (cw.map i.1 i.2).injOn
  refine finite_univ_iff.mp ((finite_iUnion aux).subset ?_)
  intro k _
  obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe k
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp
    ((CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm.subset (mem_univ x.val))
  exact mem_iUnion.mpr ⟨⟨n, i⟩, x, hi, rfl⟩

open UniversalDendriteConstruction in
/-- Every retained port has infinitely many complementary components. -/
theorem universalDendrite_not_cw : ¬ CWComplexSpace UniversalDendriteConstruction.Space := by
  intro h
  have := infinite_components_at_port 0 0
  exact this.not_finite (finite_puncture _)

open HomeoGroups in
/-- The circles of the earring give distinct components after removing the origin. -/
theorem hawaiianEarring_not_cw : ¬ CWComplexSpace HawaiianEarring := by
  intro h
  let P := ({HawaiianEarring.origin}ᶜ : Set HawaiianEarring)
  let e : (ℕ × ℝ) ≃ₜ P := circles_embedding.toHomeomorph.trans (Homeomorph.setCongr circles_range)
  have hf : Continuous (fun y : P ↦ (e.symm y).1) := e.symm.continuous.fst
  have hi : Injective (fun n : ℕ ↦ ConnectedComponents.mk (e (n, 0))) := by
    intro i j hij
    have he := hf.image_eq_of_connectedComponent_eq _ _ (ConnectedComponents.coe_eq_coe.mp hij)
    simpa using he
  have := finite_puncture HawaiianEarring.origin
  have : Finite ℕ := Finite.of_injective _ hi
  exact not_finite ℕ

end TopologyByExample.CWComplexes

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.CWRP2Lift
section _Consolidated_028

/-!
# H-space structures on universal covers

A multiplication lifts through the universal covering since the product of two
simply connected spaces is simply connected. Lifting the pointed unit homotopies
then gives a pointed multiplication upstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {E B : Type*} [TopologicalSpace E] [TopologicalSpace B]
  [SimplyConnectedSpace E] [LocallyPathConnectedSpace E] {p : E → B}

private noncomputable def liftUnit (hp : IsCoveringMap p) {e : E} {b : B} (he : p e = b)
    (f : C(E, E)) (g : C(B, B)) (h : g.HomotopyRel (ContinuousMap.id B) {b})
    (hfe : f e = e) (hf : ∀ x, p (f x) = g (p x)) :
    f.HomotopyRel (ContinuousMap.id E) (p ⁻¹' {b}) := by
  let q : C(E, B) := ⟨p, hp.continuous⟩
  let H : (g.comp q).HomotopyRel q (p ⁻¹' {b}) :=
    { toHomotopy := h.toHomotopy.compContinuousMap q
      prop' := by
        intro t x hx
        exact h.eq_fst t hx }
  exact hp.liftHomotopyRel H ⟨e, he, hfe⟩ (funext hf) rfl

private noncomputable def atPoint {f g : C(E, E)} {e : E} {b : B} (he : p e = b)
    (H : f.HomotopyRel g (p ⁻¹' {b})) : f.HomotopyRel g {e} where
  toHomotopy := H.toHomotopy
  prop' t x hx := H.prop t x (show p x = b from (congrArg p (show x = e from hx)).trans he)

/-- A universal covering of an H-space carries a compatible H-space structure. -/
theorem universalCover_hSpace (hp : IsCoveringMap p) (hs : Function.Surjective p)
    [hb : AdmitsHSpaceStructure B] :
    ∃ (h : HSpace B) (k : HSpace E), p k.e = h.e ∧
      ∀ x y, p (k.hmul (x, y)) = h.hmul (p x, p y) := by
  obtain ⟨h⟩ := hb.out
  obtain ⟨e, he⟩ := hs h.e
  have : SimplyConnectedSpace (E × E) :=
    prod_simplyConnected_iff.mpr ⟨inferInstance, inferInstance⟩
  let q : C(E, B) := ⟨p, hp.continuous⟩
  let m : C(E × E, B) := h.hmul.comp (q.prodMap q)
  have hm : p e = m (e, e) := by
    change p e = h.hmul (p e, p e)
    rw [he, h.hmul_e_e]
  obtain ⟨μ, ⟨hμ, hμp⟩, _⟩ := hp.existsUnique_continuousMap_lifts m (e, e) e hm
  have hmul (x y : E) : p (μ (x, y)) = h.hmul (p x, p y) := congrFun hμp (x, y)
  refine ⟨h, {
    hmul := μ
    e := e
    hmul_e_e := hμ
    eHmul := atPoint he (liftUnit hp he _ _ h.eHmul hμ ?_)
    hmulE := atPoint he (liftUnit hp he _ _ h.hmulE hμ ?_) }, he, hmul⟩
  · intro x
    change p (μ (e, x)) = h.hmul (h.e, p x)
    rw [hmul, he]
  · intro x
    change p (μ (x, e)) = h.hmul (p x, h.e)
    rw [hmul, he]

/-- Every deck transformation of a universal covering of an H-space is homotopic
to the identity. The assertion holds for any continuous map over the base. -/
theorem deck_homotopic_id (hp : IsCoveringMap p) (hs : Function.Surjective p)
    [AdmitsHSpaceStructure B] (d : C(E, E)) (hd : ∀ x, p (d x) = p x) :
    d.Homotopic (ContinuousMap.id E) := by
  obtain ⟨h, k, he, hmul⟩ := universalCover_hSpace hp hs
  let L (a : E) := k.hmul.comp ((ContinuousMap.const E a).prodMk (ContinuousMap.id E))
  let R := k.hmul.comp ((ContinuousMap.id E).prodMk (ContinuousMap.const E k.e))
  have hr (x : E) : p (R x) = h.hmul (p x, h.e) := by
    change p (k.hmul (x, k.e)) = _
    rw [hmul, he]
  have HR := liftUnit hp he R _ h.hmulE k.hmul_e_e hr
  have hde : R (d k.e) = d k.e := HR.fst_eq_snd ((hd k.e).trans he)
  have hl : L (d k.e) = d.comp (L k.e) := by
    apply DFunLike.ext'
    apply hp.eq_of_comp_eq (L (d k.e)).continuous (d.comp (L k.e)).continuous _ k.e
    · change R (d k.e) = d (k.hmul (k.e, k.e))
      rw [hde, k.hmul_e_e]
    · funext x
      change p (k.hmul (d k.e, x)) = p (d (k.hmul (k.e, x)))
      rw [hd, hmul, hmul, hd]
  obtain ⟨γ⟩ := PathConnectedSpace.joined (d k.e) k.e
  let H : (L (d k.e)).Homotopy (L k.e) :=
    { toFun := fun z ↦ k.hmul (γ z.1, z.2)
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by rw [γ.source]; rfl
      map_one_left := fun x ↦ by rw [γ.target]; rfl }
  let H' : (L k.e).Homotopy (ContinuousMap.id E) := k.eHmul.toHomotopy
  have H'' : (d.comp (L k.e)).Homotopy d :=
    (ContinuousMap.Homotopy.refl d).comp H'
  exact ⟨(H''.symm.trans (H.cast hl rfl)).trans H'⟩

/-- In particular, an H-space structure on the real projective plane would lift to
the two-sphere. -/
theorem sphere_hSpace_of_realProjectivePlane (h : AdmitsHSpaceStructure RealProjectivePlane) :
    AdmitsHSpaceStructure (EuclSphere 2) := by
  have := CWManifolds.sphere_simplyConnected
  have := CWManifolds.sphere_cwComplexSpace
  have := cw_locallyPathConnected (X := EuclSphere 2)
  obtain ⟨_, k, _⟩ := universalCover_hSpace isCoveringMap_ofSphere
    RealProjectivePlane.surjective_ofSphere
  exact ⟨⟨k⟩⟩

end TopologyByExample.CWComplexes

end

end _Consolidated_028

-- Source: TopologyByExample.Theorems.CWRP2Antipodal
section _Consolidated_029

/-!
# The real projective plane is not an H-space

On the two-sphere the antipodal map cannot be homotopic to the identity.
View the sphere as the unit imaginary quaternions. A homotopy from the
identity to the antipodal map would transport each point to its negative
by a continuous family of quaternionic conjugations. The imaginary parts
of the conjugating quaternions would be a nowhere vanishing tangent field.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.CWComplexes

local notation "S²" => EuclSphere 2
local notation "E₃" => EuclideanSpace ℝ (Fin 3)
local notation "Q" => Quaternion ℝ

private def imag (x : S²) : Q := ⟨0, x.val 0, x.val 1, x.val 2⟩

private lemma continuous_imag : Continuous imag := by
  have h : Continuous (fun x : S² ↦ (WithLp.toLp 2
      ![0, x.val 0, x.val 1, x.val 2] : EuclideanSpace ℝ (Fin 4))) := by
    refine (PiLp.continuous_toLp 2 (fun _ : Fin 4 ↦ ℝ)).comp (continuous_pi fun i ↦ ?_)
    fin_cases i
    · exact continuous_const
    · exact (EuclideanSpace.proj 0).continuous.comp continuous_subtypeVal
    · exact (EuclideanSpace.proj 1).continuous.comp continuous_subtypeVal
    · exact (EuclideanSpace.proj 2).continuous.comp continuous_subtypeVal
  exact Quaternion.linearIsometryEquivTuple.symm.continuous.comp h

private lemma imag_sq (x : S²) : imag x * imag x = -1 := by
  have hn : ‖(x : E₃)‖ ^ 2 = 1 := by rw [norm_eq_of_mem_sphere x, one_pow]
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three] at hn
  simp only [Real.norm_eq_abs, sq_abs] at hn
  apply Quaternion.ext <;> simp [imag] <;> nlinarith

private def step (x y : S²) : Q := 1 - imag y * imag x

private lemma step_mul (x y : S²) : step x y * imag x = imag y * step x y := by
  unfold step
  rw [sub_mul, mul_sub, one_mul, mul_one, mul_assoc, imag_sq, ← mul_assoc, imag_sq]
  simp [add_comm]

private lemma step_ne (x : S²) : step x x ≠ 0 := by
  rw [step, imag_sq]
  intro h
  have := congrArg (fun q : Q ↦ q.re) h
  change (1 : ℝ) - -1 = 0 at this
  norm_num at this

/-- Along a homotopy, local conjugations between close points of the sphere
combine to give a continuous family of conjugations between its endpoints. -/
private lemma transport (F : C(I × S², S²)) :
    ∃ q : C(S², Q), ∀ x, q x ≠ 0 ∧ q x * imag (F (0, x)) = imag (F (1, x)) * q x := by
  let P : Set I := {t | ∃ q : C(S², Q), ∀ x, q x ≠ 0 ∧
    q x * imag (F (0, x)) = imag (F (t, x)) * q x}
  have move (s t : I) (hst : ∀ x, step (F (s, x)) (F (t, x)) ≠ 0) (hs : s ∈ P) :
      t ∈ P := by
    obtain ⟨q, hq⟩ := hs
    let r : C(S², Q) :=
      ⟨fun x ↦ step (F (s, x)) (F (t, x)),
        continuous_const.sub ((continuous_imag.comp
          (F.continuous.comp (continuous_const.prodMk continuous_id))).mul
          (continuous_imag.comp (F.continuous.comp (continuous_const.prodMk continuous_id))))⟩
    refine ⟨r * q, fun x ↦ ⟨mul_ne_zero (hst x) (hq x).1, ?_⟩⟩
    change step _ _ * q x * _ = _ * (step _ _ * q x)
    rw [mul_assoc, (hq x).2, ← mul_assoc, step_mul, mul_assoc]
  have nearby (s : I) : ∀ᶠ t in 𝓝 s, s ∈ P ↔ t ∈ P := by
    let O : Set (I × S²) := {z | step (F (s, z.2)) (F z) ≠ 0 ∧
      step (F z) (F (s, z.2)) ≠ 0}
    have h₁ := continuous_imag.comp F.continuous
    have h₂ : Continuous (fun z : I × S² ↦ imag (F (s, z.2))) :=
      h₁.comp ((continuous_const (y := s)).prodMk continuous_snd)
    have ho : IsOpen O :=
      (isOpen_ne_fun (continuous_const.sub (h₁.mul h₂)) continuous_const).inter
        (isOpen_ne_fun (continuous_const.sub (h₂.mul h₁)) continuous_const)
    have hsub : {s} ×ˢ (univ : Set S²) ⊆ O := by
      rintro ⟨a, x⟩ ⟨ha, _⟩
      change a = s at ha
      subst a
      exact ⟨step_ne _, step_ne _⟩
    obtain ⟨U, V, hU, _, hs, hV, hUV⟩ :=
      generalized_tube_lemma isCompact_singleton isCompact_univ ho hsub
    filter_upwards [hU.mem_nhds (hs rfl)] with t ht
    have h (x : S²) : (t, x) ∈ O := hUV (mk_mem_prod ht (hV (mem_univ x)))
    exact ⟨move s t (fun x ↦ (h x).1), move t s (fun x ↦ (h x).2)⟩
  have hp : IsClopen P := by
    constructor
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      exact fun s hs ↦ (nearby s).mono fun _ h ↦ mt h.mpr hs
    · rw [isOpen_iff_mem_nhds]
      exact fun s hs ↦ (nearby s).mono fun _ h ↦ h.mp hs
  have h0 : (0 : I) ∈ P := ⟨1, by intro x; simp⟩
  exact (show (1 : I) ∈ P by rw [hp.eq_univ ⟨0, h0⟩]; trivial)

private def vec (q : Q) : E₃ := WithLp.toLp 2 ![q.imI, q.imJ, q.imK]

private lemma continuous_vec : Continuous vec := by
  refine (PiLp.continuous_toLp 2 (fun _ : Fin 3 ↦ ℝ)).comp (continuous_pi fun i ↦ ?_)
  fin_cases i
  · exact Quaternion.continuous_imI
  · exact Quaternion.continuous_imJ
  · exact Quaternion.continuous_imK

private lemma vec_tangent (x : S²) (q : Q) (h : q * imag x = -imag x * q) :
    inner ℝ (vec q) (x : E₃) = 0 := by
  have h₀ := congrArg (fun q : Q ↦ q.re) h
  rw [EuclideanSpace.inner_eq_star_dotProduct, star_trivial, dotProduct, Fin.sum_univ_three]
  change x.val 0 * q.imI + x.val 1 * q.imJ + x.val 2 * q.imK = 0
  simp [imag] at h₀
  nlinarith

private lemma vec_ne (x : S²) (q : Q) (hq : q ≠ 0) (h : q * imag x = -imag x * q) :
    vec q ≠ 0 := by
  intro he
  have hi : q.imI = 0 := congrArg (fun y : E₃ ↦ y 0) he
  have hj : q.imJ = 0 := congrArg (fun y : E₃ ↦ y 1) he
  have hk : q.imK = 0 := congrArg (fun y : E₃ ↦ y 2) he
  have hc : q * imag x = imag x * q := by
    apply Quaternion.ext <;> simp [hi, hj, hk, mul_comm]
  rw [neg_mul, ← hc] at h
  have hz : q * imag x = 0 := by
    have hsum := eq_neg_iff_add_eq_zero.mp h
    rw [← two_mul] at hsum
    apply (mul_eq_zero.mp hsum).resolve_left
    intro h₂
    rw [← one_add_one_eq_two] at h₂
    have := congrArg (fun z : Q ↦ z.re) h₂
    change (1 : ℝ) + 1 = 0 at this
    norm_num at this
  have hh := congrArg (fun y : Q ↦ y * imag x) hz
  simp only [mul_assoc, imag_sq, mul_neg, mul_one, zero_mul, neg_eq_zero] at hh
  exact hq hh

/-- The antipodal map of the two-sphere is not homotopic to the identity. -/
theorem sphere_not_homotopic_antipodal (d : C(S², S²))
    (hd : ∀ x, (d x).val = -x.val) : ¬d.Homotopic (ContinuousMap.id S²) := by
  rintro ⟨H⟩
  obtain ⟨q, hq⟩ := transport H.symm.toContinuousMap
  have hac (x : S²) : q x * imag x = -imag x * q x := by
    have h := (hq x).2
    change q x * imag (H.symm (0, x)) = imag (H.symm (1, x)) * q x at h
    rw [H.symm.apply_zero, H.symm.apply_one] at h
    have hneg : imag (d x) = -imag x := by
      apply Quaternion.ext <;> simp [imag, hd x]
    rw [hneg] at h
    exact h
  obtain ⟨x, hx⟩ := PolishSpaces.hairy_ball_sphere2 _ (continuous_vec.comp q.continuous)
    (fun y ↦ vec_tangent y (q y) (hac y))
  exact vec_ne x (q x) (hq x).1 (hac x) hx

/-- The real projective plane has no H-space structure, as the antipodal deck
transformation of its universal covering is not homotopic to the identity. -/
theorem realProjectivePlane_not_hSpace : ¬AdmitsHSpaceStructure RealProjectivePlane := by
  intro h
  have := CWManifolds.sphere_simplyConnected
  have := CWManifolds.sphere_cwComplexSpace
  have := cw_locallyPathConnected (X := S²)
  have hn (x : S²) : -x.val ∈ sphere (0 : E₃) 1 := by
    rw [mem_sphere_zero_iff_norm, norm_neg, norm_eq_of_mem_sphere x]
  let d : C(S², S²) := ⟨fun x ↦ ⟨-x.val, hn x⟩, continuous_subtypeVal.neg.subtype_mk hn⟩
  apply sphere_not_homotopic_antipodal d (fun _ ↦ rfl)
  exact deck_homotopic_id isCoveringMap_ofSphere RealProjectivePlane.surjective_ofSphere d
    (fun x ↦ (RealProjectivePlane.ofSphere_eq_iff _ _).mpr (Or.inr rfl))

end TopologyByExample.CWComplexes

end

end _Consolidated_029

-- Source: TopologyByExample.Theorems.CWRadial
section _Consolidated_030

/-!
# A CW structure on the radial interval topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

open CWManifolds RadialInterval Metric

private theorem vertex (cw : CWComplex (univ : Set ℝ)) : Nonempty (cw.cell 0) := by
  obtain ⟨n,i,_⟩ := mem_iUnion₂.mp (cw.union'.symm.subset (mem_univ 0))
  suffices ∀ n, cw.cell n → Nonempty (cw.cell 0) from this n i
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro j
    by_cases hm : m = 0
    · subst m; exact ⟨j⟩
    obtain ⟨_,x,hx,rfl⟩ := CWComplex.nonempty_cellFrontier (C := (univ : Set ℝ)) hm j
    obtain ⟨J,hJ⟩ := cw.mapsTo' m j
    have he := hJ hx
    simp only [mem_iUnion,exists_prop] at he
    obtain ⟨k,hk,a,_⟩ := he
    exact ih k hk a

private noncomputable def line (b : ℝ) (d : Slope) : ℝ → Wedge :=
  fun x ↦ Collapse.mk zeroSet (x - b,d)

private theorem cont_line (b : ℝ) (d : Slope) : Continuous (line b d) :=
  Collapse.continuous_mk.comp ((continuous_id.sub continuous_const).prodMk continuous_const)

private noncomputable def coord (b : ℝ) : Wedge → ℝ :=
  Quotient.lift (fun p : ℝ × Slope ↦ p.1 + b) fun p q h ↦ by
    rcases h with rfl | ⟨hp,hq⟩
    · rfl
    · rw [mem_zeroSet] at hp hq
      rw [hp,hq]

private theorem cont_coord (b : ℝ) : Continuous (coord b) :=
  Collapse.isQuotientMap_mk.continuous_iff.2 (continuous_fst.add continuous_const)

private theorem coord_line (b : ℝ) (d : Slope) (x : ℝ) : coord b (line b d x) = x :=
  sub_add_cancel x b

private theorem closed_lines {S : Set Wedge} (b : ℝ)
    (h : ∀ d, IsClosed (line b d ⁻¹' S)) : IsClosed S := by
  rw [← Collapse.isQuotientMap_mk.isClosed_preimage, ← isOpen_compl_iff]
  have he : (Collapse.mk zeroSet ⁻¹' S)ᶜ =
      ⋃ d, ((fun t : ℝ ↦ t + b) ⁻¹' (line b d ⁻¹' S)ᶜ) ×ˢ {d} := by
    ext ⟨t,d⟩
    simp [line]
  rw [he]
  exact isOpen_iUnion fun d ↦ ((h d).isOpen_compl.preimage
    (continuous_id.add continuous_const)).prod (isOpen_discrete _)

private theorem wedge_cw : CWComplexSpace Wedge := by
  classical
  have := wedge_props.1
  have := wedge_props.2.1
  obtain ⟨cw⟩ := realLine_cwComplexSpace.cw
  obtain ⟨a⟩ := vertex cw
  let b := cw.map 0 a 0
  have hzero (n) (i : cw.cell n) (h : b ∈ cw.map n i '' ball 0 1) : n = 0 := by
    by_contra hn
    exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ ⟨n,i⟩) (mem_univ ⟨0,a⟩)
      (fun he ↦ hn (congrArg Sigma.fst he))) h ⟨0,mem_ball_self one_pos,rfl⟩
  let I (n) := {p : Slope × cw.cell n // b ∈ cw.map n p.2 '' ball 0 1 → p.1 = .vertical}
  let idx (n) (d : Slope) (i : cw.cell n) : I n :=
    ⟨(if b ∈ cw.map n i '' ball 0 1 then .vertical else d,i), fun h ↦ ite_eq_left h⟩
  let F (n) (p : I n) : PartialEquiv (Fin n → ℝ) Wedge := {
    toFun := line b p.val.1 ∘ cw.map n p.val.2
    invFun := (cw.map n p.val.2).symm ∘ coord b
    source := (cw.map n p.val.2).source
    target := line b p.val.1 '' (cw.map n p.val.2).target
    map_source' := fun x hx ↦ ⟨_,(cw.map n p.val.2).map_source hx,rfl⟩
    map_target' := by
      rintro _ ⟨x,hx,rfl⟩
      rw [Function.comp_apply, coord_line]
      exact (cw.map n p.val.2).map_target hx
    left_inv' := by
      intro x hx
      simp only [Function.comp_apply, coord_line,(cw.map n p.val.2).left_inv hx]
    right_inv' := by
      rintro _ ⟨x,hx,rfl⟩
      simp only [Function.comp_apply,coord_line,(cw.map n p.val.2).right_inv hx]
  }
  have hF (n) (d : Slope) (i : cw.cell n) (x) :
      F n (idx n d i) x = line b d (cw.map n i x) := by
    change line b (if b ∈ cw.map n i '' ball 0 1 then Slope.vertical else d)
      (cw.map n i x) = _
    split_ifs with h
    · obtain rfl := hzero n i h
      obtain ⟨y,_,hy⟩ := h
      rw [Subsingleton.elim x y,hy]
      exact Collapse.mk_eq_mk_of_mem (sub_self b) (sub_self b)
    · rfl
  refine ⟨inferInstance,⟨⟨I,F,fun n p ↦ cw.source_eq n p.val.2,
    fun n p ↦ (cont_line b p.val.1).comp_continuousOn (cw.continuousOn n p.val.2),
    ?_,?_,?_,?_,?_⟩⟩⟩
  · intro n p
    refine (cw.continuousOn_symm n p.val.2).comp (cont_coord b).continuousOn ?_
    rintro _ ⟨x,hx,rfl⟩
    rwa [coord_line]
  · rintro ⟨n,⟨⟨d,i⟩,hi⟩⟩ _ ⟨m,⟨⟨e,j⟩,hj⟩⟩ _ hn
    apply disjoint_left.mpr
    rintro _ ⟨x,hx,rfl⟩ ⟨y,hy,he⟩
    change line b e (cw.map m j y) = line b d (cw.map n i x) at he
    have eq := congrArg (coord b) he
    rw [coord_line,coord_line] at eq
    have hij : (⟨n,i⟩ : Σ k, cw.cell k) = ⟨m,j⟩ := by
      by_contra hh
      exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ ⟨n,i⟩) (mem_univ ⟨m,j⟩)
        hh) ⟨x,hx,rfl⟩ ⟨y,hy,eq⟩
    cases hij
    have hed : e = d := by
      rcases Collapse.mk_eq_mk_iff.mp he with h|⟨_,h⟩
      · exact congrArg Prod.snd h
      have hv : b ∈ cw.map n i '' ball 0 1 := ⟨x,hx,sub_eq_zero.mp h⟩
      exact (hj hv).trans (hi hv).symm
    subst e
    exact hn rfl
  · intro n p
    obtain ⟨J,hJ⟩ := cw.mapsTo' n p.val.2
    refine ⟨fun m ↦ (J m).image (idx m p.val.1), fun x hx ↦ ?_⟩
    have he := hJ hx
    simp only [mem_iUnion,exists_prop] at he ⊢
    obtain ⟨m,hm,j,hj,y,hy,he⟩ := he
    exact ⟨m,hm,idx m p.val.1 j,Finset.mem_image.mpr ⟨j,hj,rfl⟩,y,hy,
      (hF m p.val.1 j y).trans (congrArg (line b p.val.1) he)⟩
  · intro S _ hs
    refine closed_lines b fun d ↦ cw.closed' _ (subset_univ _) fun n i ↦ ?_
    have hh : F n (idx n d i) '' closedBall 0 1 =
        line b d '' (cw.map n i '' closedBall 0 1) := by
      rw [image_image,show (F n (idx n d i) : _ → _) =
        (fun x ↦ line b d (cw.map n i x)) from funext (hF n d i)]
    have ht := (hs n (idx n d i)).preimage (cont_line b d)
    rwa [preimage_inter,hh,preimage_image_eq _ (Function.LeftInverse.injective
      (show Function.LeftInverse (coord b) (line b d) from coord_line b d))] at ht
  · apply eq_univ_of_forall
    intro p
    obtain ⟨⟨x,d⟩,rfl⟩ := Collapse.surjective_mk p
    obtain ⟨n,i,y,hy,he⟩ := mem_iUnion₂.mp (cw.union'.symm.subset (mem_univ (x + b)))
    refine mem_iUnion₂.mpr ⟨n,idx n d i,y,hy,?_⟩
    rw [hF,he,line,add_sub_cancel_right]

/-- The radial interval topology is a CW-complex with the common origin as a vertex. -/
theorem radialInterval_cw : CWComplexSpace RadialInterval :=
  (Homeomorph.cwComplexSpace_iff homeomorphWedge).mpr wedge_cw

end TopologyByExample.CWComplexes

end

end _Consolidated_030

-- Source: TopologyByExample.Theorems.CWRealization
section _Consolidated_031

/-!
# Controlled realization of tuples

Successively fill the boundaries of tuples, choosing local fillings whenever
all vertices are close. In each degree one uniform radius suffices for all
choices of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X : Type*} [MetricSpace X] {A : Type} {d : ℕ}

private abbrev Maps (A : Type) (X : Type*) [MetricSpace X] :=
  ∀ n, K A (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n

private def Compatible (b : A → X) (α : Maps A X) (d : ℕ) :=
  (∀ w, α 0 (Finsupp.single w 1) = Finsupp.single (ContinuousMap.const _ (b (w 0))) 1) ∧
    ∀ n < d, ∀ c, concreteBoundary ℚ X n (α (n + 1) c) = α n (del (n + 1) c)

private def Small (b : A → X) (α : Maps A X) (d : ℕ) (δ ε : ℝ) :=
  ∀ n ≤ d, ∀ w x, (∀ i, dist (b (w i)) x < δ) → Near x ε (α n (Finsupp.single w 1))

private theorem cycle_faces {b : A → X} {α : Maps A X} (h : Compatible b α d)
    (w : Fin (d + 2) → A) : IsCycle d (α d (del (d + 1) (Finsupp.single w 1))) := by
  cases d with
  | zero =>
    rw [IsCycle, del_single, Fin.sum_univ_two]
    simp only [map_add, map_smul, h.1, Finsupp.lsum_single, LinearMap.id_apply]
    simp
  | succ n =>
    rw [IsCycle, h.2 n (by omega), del_del, map_zero]

private theorem near_faces {b : A → X} {α : Maps A X} {δ ε : ℝ}
    (h : Small b α d δ ε) (w : Fin (d + 2) → A) (x : X) (hw : ∀ i, dist (b (w i)) x < δ) :
    Near x ε (α d (del (d + 1) (Finsupp.single w 1))) := by
  let S : Set (Simplex X d) := {s | ∀ t, dist (s t) x < ε}
  apply (Finsupp.mem_supported ℚ _ (s := S)).mp
  rw [del_single, map_sum]
  refine Submodule.sum_mem _ fun i _ ↦ ?_
  rw [map_smul]
  exact Submodule.smul_mem _ _ ((Finsupp.mem_supported ℚ _).mpr
    (fun _ hs ↦ h d le_rfl (w ∘ i.succAbove) x (fun j ↦ hw _) _ hs))

private theorem compatible_update {b : A → X} {α : Maps A X} (h : Compatible b α d)
    (g : (Fin (d + 2) → A) → ConcreteChain ℚ X (d + 1))
    (hg : ∀ w, concreteBoundary ℚ X d (g w) = α d (del (d + 1) (Finsupp.single w 1))) :
    Compatible b (Function.update α (d + 1) (extend g)) (d + 1) := by
  constructor
  · simpa only [Function.update_of_ne (Nat.zero_ne_add_one d)] using h.1
  intro n hn c
  rw [Function.update_of_ne hn.ne]
  by_cases he : n = d
  · subst n
    rw [Function.update_self]
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | single w r =>
      rw [extend_single, map_smul, hg, ← map_smul, ← map_smul, Finsupp.smul_single,
        smul_eq_mul, mul_one]
  rw [Function.update_of_ne (show n + 1 ≠ d + 1 by omega)]
  exact h.2 n (by omega) c


private theorem build_maps
    (localFill : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
      ∀ (x : X) (z : ConcreteChain ℚ X n), IsCycle n z → Near x δ z →
        ∃ w, concreteBoundary ℚ X n w = z ∧ Near x ε w)
    (globalFill : ∀ n : ℕ, ∀ z : ConcreteChain ℚ X n, IsCycle n z →
      ∃ w, concreteBoundary ℚ X n w = z) (d : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (A : Type) (b : A → X),
      ∃ α : Maps A X, Compatible b α d ∧ Small b α d δ ε := by
  classical
  induction d generalizing ε with
  | zero =>
    refine ⟨ε, hε, fun A b ↦ ?_⟩
    let α : Maps A X := fun n ↦
      extend fun w ↦ Finsupp.single (ContinuousMap.const _ (b (w 0))) 1
    refine ⟨α, ⟨fun w ↦ by simp [α], fun n hn ↦ by omega⟩, ?_⟩
    intro n _ w x hw
    simp only [α, extend_single, one_smul]
    intro s hs t
    simp only [Finsupp.support_single _ one_ne_zero, Finset.mem_singleton] at hs
    subst s
    exact hw 0
  | succ d ih =>
    obtain ⟨η, hη, fill⟩ := localFill d (ε / 2) (by positivity)
    obtain ⟨δ, hδ, prev⟩ := ih (ε := min η ε) (by positivity)
    refine ⟨min δ (ε / 4), by positivity, fun A b ↦ ?_⟩
    obtain ⟨α, ha, hs⟩ := prev A b
    have step (w : Fin (d + 2) → A) :
        ∃ c, concreteBoundary ℚ X d c = α d (del (d + 1) (Finsupp.single w 1)) ∧
          ∀ x, (∀ i, dist (b (w i)) x < min δ (ε / 4)) → Near x ε c := by
      by_cases h : ∃ y, ∀ i, dist (b (w i)) y < min δ (ε / 4)
      · obtain ⟨y, hy⟩ := h
        have hy' := near_faces hs w y fun i ↦ (lt_min_iff.mp (hy i)).1
        obtain ⟨c, hc, hc'⟩ := fill y _ (cycle_faces ha w)
          fun s h t ↦ (lt_min_iff.mp (hy' s h t)).1
        refine ⟨c, hc, fun x hx s h t ↦ ?_⟩
        have h1 := (lt_min_iff.mp (hy 0)).2
        rw [dist_comm] at h1
        linarith [dist_triangle (s t) y x, dist_triangle y (b (w 0)) x,
          (lt_min_iff.mp (hx 0)).2, hc' s h t]
      obtain ⟨c, hc⟩ := globalFill _ _ (cycle_faces ha w)
      exact ⟨c, hc, fun x hx ↦ (h ⟨x, hx⟩).elim⟩
    choose g hg hnear using step
    refine ⟨_, compatible_update ha g hg, ?_⟩
    intro n hn w x hx
    rcases hn.eq_or_lt with rfl | hlt
    · rw [Function.update_self, extend_single, one_smul]
      exact hnear w x hx
    rw [Function.update_of_ne hlt.ne]
    exact fun s h t ↦ (lt_min_iff.mp
      (hs n (by omega) w x (fun i ↦ (lt_min_iff.mp (hx i)).1) s h t)).2

/-- Realize all tuples through a fixed degree by a chain map with uniform local control. -/
theorem realization [CompactSpace X] [CWComplexSpace X] [RationallyAcyclicSpace X]
    (d : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (A : Type) (b : A → X),
      ∃ α : ∀ n, K A (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n,
      (∀ w, α 0 (Finsupp.single w 1) = Finsupp.single (ContinuousMap.const _ (b (w 0))) 1) ∧
      (∀ n < d, ∀ c, concreteBoundary ℚ X n (α (n + 1) c) = α n (del (n + 1) c)) ∧
      ∀ n ≤ d, ∀ w x, (∀ i, dist (b (w i)) x < δ) → Near x ε (α n (Finsupp.single w 1)) := by
  obtain ⟨δ, hδ, h⟩ := build_maps (X := X) (fun n _ he ↦ local_fill n he) global_fill d hε
  refine ⟨δ, hδ, fun A b ↦ ?_⟩
  obtain ⟨α, ⟨h₀, hc⟩, hs⟩ := h A b
  exact ⟨α, h₀, hc, hs⟩

end TopologyByExample.CWComplexes.Lefschetz

end

end _Consolidated_031

-- Source: TopologyByExample.Theorems.CWLefschetz
section _Consolidated_032

/-!
# The Lefschetz fixed point theorem for rationally acyclic compact CW complexes

A fixed-point-free map would move each point a uniformly positive distance.
Use a finite cover of bounded order and transfer the map to chains of tuples
of labels. In high enough degree the transfer vanishes. A trace calculation
therefore forces a nonzero diagonal entry in lower degree. Its labels come
from a small simplex in the image of the realization of the same tuple.
Local control of that realization contradicts the displacement bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.CWComplexes

namespace Lefschetz

variable {X : Type*} [MetricSpace X] {m : ℕ}

/-- Realize a tuple by a chain, apply the self-map, subdivide and read off labels.
The map in the augmentation degree is the identity. -/
private def transfer (α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n)
    (f : C(X, X)) (k : ℕ) (v : X → Fin m) : ∀ n, K (Fin m) n →ₗ[ℚ] K (Fin m) n
  | 0 => LinearMap.id
  | n + 1 => (label v n).comp (((sdSingular ℚ X n) ^ k).comp
      ((concreteMapChain ℚ f n).comp (α n)))

private theorem transfer_chain {d : ℕ} {b : Fin m → X}
    {α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n}
    (hα : ∀ w, α 0 (Finsupp.single w 1) = Finsupp.single (ContinuousMap.const _ (b (w 0))) 1)
    (hchain : ∀ n < d + 1, ∀ c, concreteBoundary ℚ X n (α (n + 1) c) = α n (del (n + 1) c))
    (f : C(X, X)) (k : ℕ) (v : X → Fin m) :
    ∀ n ≤ d + 1, ∀ c, del n (transfer α f k v (n + 1) c) = transfer α f k v n (del n c) := by
  rintro (_ | n) hn c
  · induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
    | single w r =>
      have he : Finsupp.single w r = r • Finsupp.single w (1 : ℚ) := by
        simp
      rw [he, map_smul, map_smul, map_smul, map_smul]
      congr 1
      simp only [transfer, LinearMap.comp_apply, hα, concreteMapChain_single, sdSingular_zero,
        LinearMap.id_apply]
      change del 0 (label v 0 (((1 : Module.End ℚ (ConcreteChain ℚ X 0)) ^ k) _)) = _
      rw [one_pow, one_apply_eq_self, label_zero, del_single, Fin.sum_univ_one]
      simp only [Fin.val_zero, pow_zero, one_smul]
      congr 1
      exact Subsingleton.elim _ _
  · simp only [transfer, LinearMap.comp_apply, del_label]
    rw [← LinearMap.comp_apply (concreteBoundary ℚ X n), concreteBoundary_comp_sdSingular_pow,
      LinearMap.comp_apply, ← LinearMap.comp_apply (concreteBoundary ℚ X n),
      concreteBoundary_comp_mapChain, LinearMap.comp_apply, hchain n hn]

private theorem uniform_subdivision (α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n)
    (f : C(X, X)) (d : ℕ) {r : ℝ} (hr : 0 < r) :
    ∃ k : ℕ, ∀ n ≤ d + 1, ∀ w,
      ∀ t ∈ (((sdSingular ℚ X n) ^ k)
        (concreteMapChain ℚ f n (α n (Finsupp.single w 1)))).support,
      (∀ x y, dist (t x) (t y) < r) ∧
        ∃ s ∈ (α n (Finsupp.single w 1)).support, Set.range t ⊆ Set.range (f.comp s) := by
  classical
  choose N hN using fun n w ↦
    subdivision_small (concreteMapChain ℚ f n (α n (Finsupp.single w 1))) hr
  let k := (Finset.range (d + 2)).sup fun n ↦ Finset.univ.sup (N n)
  refine ⟨k, fun n hn w t ht ↦ ?_⟩
  have hle : N n w ≤ k :=
    (Finset.le_sup (f := N n) (Finset.mem_univ w)).trans
      (Finset.le_sup (f := fun i ↦ Finset.univ.sup (N i))
        (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)))
  obtain ⟨hd, s, hs, hts⟩ := hN n w k hle t ht
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
  exact ⟨hd, u, hu, hts⟩

/-- In the relevant degrees an output tuple has at most `d + 1` labels, and their
centres are close to the image of a single point in the realization of the input. -/
private theorem transfer_support (α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n)
    (f : C(X, X)) (v : X → Fin m) {b : Fin m → X} {d : ℕ} {δ r : ℝ}
    (hr : 0 < r)
    (hcov : ∀ n : ℕ, ∀ w : Fin (n + 1) → Fin m, StrictMono w → ∀ y : X,
      (∀ i, ∃ z, dist z y < r ∧ v z = w i) → n ≤ d ∧ ∀ i, dist (b (w i)) y < δ) :
    ∃ k : ℕ, ∀ n ≤ d + 1, ∀ w,
      ∀ u ∈ (transfer α f k v (n + 1) (Finsupp.single w 1)).support,
        n ≤ d ∧ ∃ s ∈ (α n (Finsupp.single w 1)).support, ∃ t,
          ∀ i, dist (b (u i)) (f (s t)) < δ := by
  classical
  obtain ⟨k, hk⟩ := uniform_subdivision α f d hr
  refine ⟨k, fun n hn w ↦ ?_⟩
  let S : Set (Fin (n + 1) → Fin m) := {u | n ≤ d ∧
    ∃ s ∈ (α n (Finsupp.single w 1)).support, ∃ t, ∀ i, dist (b (u i)) (f (s t)) < δ}
  suffices h : transfer α f k v (n + 1) (Finsupp.single w 1) ∈ Finsupp.supported ℚ ℚ S from
    fun _ hu ↦ (Finsupp.mem_supported ℚ _).mp h hu
  rw [transfer, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply]
  refine lift_support _ _ fun t ht ↦ (Finsupp.mem_supported ℚ _).mpr ?_
  intro u hu
  obtain ⟨hmono, hlabels⟩ := label_support v t hu
  obtain ⟨hd, s, hs, hts⟩ := hk n hn w t ht
  obtain ⟨p, hp⟩ := hts ⟨.single 0, rfl⟩
  have hall : ∀ i, ∃ z, dist z (t (.single 0)) < r ∧ v z = u i := by
    intro i
    obtain ⟨x, hx⟩ := hlabels i
    exact ⟨t x, hd x _, hx⟩
  obtain ⟨hnd, hclose⟩ := hcov n u hmono _ hall
  refine ⟨hnd, s, hs, p, fun i ↦ ?_⟩
  change dist (b (u i)) ((f.comp s) p) < δ
  rw [hp]
  exact hclose i

private theorem fixed [CompactSpace X] [CWComplexSpace X] [RationallyAcyclicSpace X] :
    FixedPointProperty X := by
  classical
  refine ⟨fun g hg ↦ ?_⟩
  let f : C(X, X) := ⟨g, hg⟩
  by_contra! hf
  obtain ⟨ε, hε, hmove, d, hc⟩ := label_cover f hf
  obtain ⟨δ, hδ, halpha⟩ := realization (X := X) (d + 1) hε
  obtain ⟨m, b, v, r, hr, hcov⟩ := hc δ hδ
  obtain ⟨α, hα, hchain, hnear⟩ := halpha (Fin m) b
  obtain ⟨k, hk⟩ := transfer_support α f v hr hcov
  have htop : ∀ c, transfer α f k v (d + 2) c = 0 := by
    intro c
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, hx, hy, zero_add]
    | single w r =>
      have he : Finsupp.single w r = r • Finsupp.single w (1 : ℚ) := by simp
      rw [he, map_smul]
      suffices hz : transfer α f k v (d + 2) (Finsupp.single w 1) = 0 by rw [hz, smul_zero]
      ext u
      rw [Finsupp.zero_apply]
      by_contra hu
      exact Nat.not_succ_le_self _ (hk _ le_rfl w u (Finsupp.mem_support_iff.mpr hu)).1
  have : PathConnectedSpace X := RationallyAcyclicSpace.pathConnected
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨n, hn, w, hw⟩ := diagonal (v x) d (transfer α f k v) (fun _ ↦ rfl)
    (transfer_chain hα hchain f k v) htop
  have hnd : n ≤ d + 1 := by omega
  obtain ⟨_, s, hs, t, hclose⟩ := hk n hnd w w (Finsupp.mem_support_iff.mpr hw)
  exact (hmove (s t)).not_gt (hnear n hnd w _ hclose s hs t)

end Lefschetz

/-- Every continuous self-map of a rationally acyclic compact CW complex has a fixed point. -/
theorem cw_compact_rationallyAcyclic_fixedPointProperty {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [CWComplexSpace X] [RationallyAcyclicSpace X] : FixedPointProperty X := by
  have := cw_compact_metrizable (X := X)
  let := TopologicalSpace.metrizableSpaceMetric X
  exact Lefschetz.fixed

end TopologyByExample.CWComplexes

end

end _Consolidated_032
