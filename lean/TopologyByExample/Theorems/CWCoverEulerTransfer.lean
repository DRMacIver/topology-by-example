/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCoverEuler
import TopologyByExample.Spaces.CWManifoldLandmarks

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
