/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeanoRecognitionLocal
public import TopologyByExample.Theorems.SparseTwin017
import all TopologyByExample.Theorems.PeanoRecognitionFundamental
import TopologyByExample.Theorems.PeanoRecognitionPinch
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Spaces.Circle
import Mathlib.RingTheory.Noetherian.Basic

/-!
# Detecting circles with first homology

At a point consider the winding functionals induced by maps to the circle
constant on some neighbourhood of that point. Finite generation of first
homology over a Noetherian ring gives finitely many such tests spanning all
of them. A circle in their common region of constancy would escape detection.
But in dimension at most one we can concentrate a degree-one map off a
neighbourhood of the point and extend it to the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function CategoryTheory Filter

namespace TopologyByExample.PolishSpaces

universe u

variable {X : Type u} [TopologicalSpace X]
variable {R : Type} [CommRing R]

private theorem common_region [IsNoetherianRing R] {M : Type u} [AddCommGroup M]
    [Module R M] [Module.Finite R M] (x : X) (φ : C(X, Circle) → M →ₗ[R] R) :
    ∃ U ∈ 𝓝 x, ∀ v : M, (∀ r : C(X, Circle), (∀ y ∈ U, r y = 1) → φ r v = 0) →
      ∀ r : C(X, Circle), (∀ᶠ y in 𝓝 x, r y = 1) → φ r v = 0 := by
  let S := φ '' {r : C(X, Circle) | ∀ᶠ y in 𝓝 x, r y = 1}
  obtain ⟨t, ht, he⟩ := (Submodule.fg_span_iff_fg_span_finset_subset S).mp
    (isNoetherian_def.mp (inferInstance : IsNoetherian R (M →ₗ[R] R)) _)
  choose r hr heq using fun i : t ↦ show i.val ∈ S from ht i.property
  have hu : ∀ᶠ y in 𝓝 x, ∀ i : t, r i y = 1 := eventually_all.mpr hr
  refine ⟨_, hu, fun v hv f hf ↦ ?_⟩
  let k : (M →ₗ[R] R) →ₗ[R] R := ⟨⟨fun l ↦ l v, fun _ _ ↦ rfl⟩, fun _ _ ↦ rfl⟩
  have h : Submodule.span R S ≤ LinearMap.ker k := by
    rw [he, Submodule.span_le]
    intro w hw
    rw [← show φ (r ⟨w, hw⟩) = w from heq ⟨w, hw⟩]
    exact hv _ fun y hy ↦ hy ⟨w, hw⟩
  exact h (Submodule.subset_span (show φ f ∈ S from ⟨f, hf, rfl⟩))

private noncomputable def wound (R : Type) [CommRing R] :
    SingularHomology R (ULift.{u} Circle) 1 ≃ₗ[R] R :=
  (Homeomorph.singularHomologyEquiv R Homeomorph.ulift 1).trans
    (singularHomologyCircleEquiv R).2.1

private noncomputable def winding (R : Type) [CommRing R] (r : C(X, Circle)) :
    SingularHomology R X 1 →ₗ[R] R :=
  (wound R).toLinearMap.comp (singularHomologyMap R
    (Homeomorph.ulift.symm.toContinuousMap.comp r) 1).hom

private noncomputable def cycleClass (R : Type) [CommRing R] (e : C(Circle, X)) :
    SingularHomology R X 1 :=
  singularHomologyMap R (e.comp Homeomorph.ulift.toContinuousMap) 1 ((wound R).symm 1)

private theorem pairing (R : Type) [CommRing R] (e : C(Circle, X)) (r : C(X, Circle)) :
    winding R r (cycleClass R e) =
      wound.{u} R (singularHomologyMap R (Homeomorph.ulift.symm.toContinuousMap.comp
        ((r.comp e).comp Homeomorph.ulift.toContinuousMap)) 1 ((wound R).symm 1)) := by
  let b : ULift.{u} Circle ≃ₜ Circle := Homeomorph.ulift
  change wound R ((singularHomologyMap R (e.comp b.toContinuousMap) 1 ≫
    singularHomologyMap R (b.symm.toContinuousMap.comp r) 1) ((wound R).symm 1)) = _
  rw [← singularHomologyMap_comp]
  rfl

private theorem reads_one (R : Type) [CommRing R] {e : C(Circle, X)} {r : C(X, Circle)}
    (h : (r.comp e).Homotopic (ContinuousMap.id Circle)) :
    winding R r (cycleClass R e) = 1 := by
  let b : ULift.{u} Circle ≃ₜ Circle := Homeomorph.ulift
  have hh : (b.symm.toContinuousMap.comp ((r.comp e).comp b.toContinuousMap)).Homotopic
      (ContinuousMap.id _) := (ContinuousMap.Homotopic.refl b.symm.toContinuousMap).comp
        (h.comp (ContinuousMap.Homotopic.refl b.toContinuousMap))
  rw [pairing, singularHomologyMap_congr_homotopic R hh, singularHomologyMap_id,
    ModuleCat.id_apply, LinearEquiv.apply_symm_apply]

private theorem reads_zero (R : Type) [CommRing R] {e : C(Circle, X)} {r : C(X, Circle)}
    (h : ∀ z, r (e z) = 1) : winding R r (cycleClass R e) = 0 := by
  let b : ULift.{u} Circle ≃ₜ Circle := Homeomorph.ulift
  let p : C(ULift.{u} Circle, PUnit.{u + 1}) := ContinuousMap.const _ PUnit.unit
  let q : C(PUnit.{u + 1}, ULift.{u} Circle) := ContinuousMap.const _ (b.symm 1)
  have : Subsingleton (SingularHomology R PUnit.{u + 1} 1) :=
    totallyDisconnected_singularHomology_subsingleton R le_rfl
  have hp : singularHomologyMap R p 1 ((wound R).symm 1) = 0 := Subsingleton.elim _ _
  have heq : b.symm.toContinuousMap.comp ((r.comp e).comp b.toContinuousMap) = q.comp p :=
    ContinuousMap.ext fun z ↦ congrArg b.symm (h (b z))
  rw [pairing, heq, singularHomologyMap_comp, ConcreteCategory.comp_apply, hp, map_zero, map_zero]

variable [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]

/-- Vanishing of first homology over one nonzero ring precludes every embedded circle. -/
theorem no_circle_of_vanishing (R : Type) [CommRing R] [Nontrivial R]
    (h : Subsingleton (SingularHomology R X 1)) : NoSimpleClosedCurve X := by
  intro e he
  obtain ⟨r, hr⟩ := circle_extension (e.continuous.isClosedEmbedding he) (ContinuousMap.id Circle)
  have hh : (r.comp e).Homotopic (ContinuousMap.id Circle) := by
    rw [show r.comp e = ContinuousMap.id Circle from ContinuousMap.ext hr]
  have ha := reads_one R hh
  rw [h.elim (cycleClass R e) 0, map_zero] at ha
  exact zero_ne_one ha

/-- In covering dimension at most one, finite generation of first homology over a
nonzero Noetherian coefficient ring excludes arbitrarily small embedded circles. -/
theorem locally_no_circle_of_finite_first_homology (R : Type) [CommRing R] [Nontrivial R]
    [IsNoetherianRing R] (h : Module.Finite R (SingularHomology R X 1)) (x : X) :
    ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U := by
  obtain ⟨U, hu, hU⟩ := common_region x (winding R)
  refine ⟨U, hu, fun f hf ↦ ?_⟩
  let e := (ContinuousMap.subtypeVal U).comp f
  have he : Injective e := Subtype.val_injective.comp hf
  obtain ⟨z, hz⟩ : ∃ z, e z ≠ x := by
    by_contra! hn
    exact Circle.neg_ne_self 1 (he ((hn _).trans (hn _).symm))
  obtain ⟨V, W, hv, hw, hzv, hxw, hd⟩ := t2_separation hz
  obtain ⟨p, hp, hpp⟩ := pinch (e ⁻¹' V) (hv.preimage e.continuous) ⟨z, hzv⟩
  obtain ⟨r, hr, hr'⟩ := supported_degree (e.continuous.isClosedEmbedding he) hv p hpp
  have hone : winding R r (cycleClass R e) = 1 :=
    reads_one R (by rw [show r.comp e = p from ContinuousMap.ext hr]; exact hp)
  have hzero : winding R r (cycleClass R e) = 0 := by
    refine hU _ (fun s hs ↦ reads_zero R fun t ↦ hs _ (f t).property) r ?_
    exact (hw.eventually_mem hxw).mono fun y hy ↦ hr' y (fun hy' ↦ disjoint_left.mp hd hy' hy)
  exact one_ne_zero (hone.symm.trans hzero)

end TopologyByExample.PolishSpaces
