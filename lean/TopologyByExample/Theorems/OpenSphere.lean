/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWCircleBase
import all TopologyByExample.Theorems.SparseTwin029
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Geometry.Manifold.Instances.Sphere

/-!
# Open spheres obstruct asphericity

An open sphere in a T₁ space injects its top homology into the homology of
the ambient space. Indeed, the sphere and the complement of one of its
points form an open cover with contractible intersection. In dimension at
least two this rules out asphericity, since the inclusion would otherwise
be nullhomotopic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample

open CWManifolds CWComplexes.WeakContraction

/-- Maps from a sphere of dimension at least two to an aspherical space are nullhomotopic. -/
theorem AsphericalSpace.sphere_null {X : Type*} [TopologicalSpace X] (h : AsphericalSpace X)
    {n : ℕ} (hn : 2 ≤ n) (f : C(EuclSphere n, X)) :
    ∃ x, f.Homotopic (ContinuousMap.const _ x) := by
  let p := euclSphereSouthPole n
  let q : C(Disk n, EuclSphere n) := ⟨fun v ↦ euclSphereCellMap n v.val,
    (continuousOn_euclSphereCellMap n).domRestrict⟩
  have hq (v : Disk n) (hv : v ∈ rim n) : q v = p :=
    euclSphereCellMap_eq_southPole_of_mem_sphere hv
  have hi (v : Disk n) (hv : v ∉ rim n) : v.val ∈ ball (0 : Fin n → ℝ) 1 :=
    lt_of_le_of_ne (mem_closedBall.mp v.property) hv
  have hs : Function.Surjective q := by
    intro x
    by_cases hx : x = p
    · have hb : (fun _ : Fin n ↦ (0 : I)) ∈ Cube.boundary (Fin n) :=
        ⟨⟨0, by omega⟩, Or.inl rfl⟩
      exact ⟨_, (hq _ (box_boundary hb)).trans hx.symm⟩
    exact ⟨⟨_, ball_subset_closedBall ((euclSphereCellPartialEquiv n).map_target hx)⟩,
      (euclSphereCellPartialEquiv n).right_inv hx⟩
  obtain ⟨K, hk₀, hk₁, hkr⟩ := disk_null (f p) (h.out (f p) n hn) (f.comp q)
    (fun v hv ↦ congrArg f (hq v hv))
  have hK (v w : Disk n) (he : q v = q w) (t : I) : K (v, t) = K (w, t) := by
    by_cases hv : q v = p
    · have hr (u : Disk n) (hu : q u = p) : u ∈ rim n := by
        by_contra hu'
        exact (euclSphereCellPartialEquiv n).map_source (hi u hu') hu
      exact (hkr v (hr v hv) t).trans (hkr w (hr w (he.symm.trans hv)) t).symm
    have hv' := hi v (fun h ↦ hv (hq v h))
    have hw' := hi w (fun h ↦ hv (he.trans (hq w h)))
    obtain rfl : v = w := Subtype.ext ((euclSphereCellPartialEquiv n).injOn hv' hw' he)
    rfl
  let Q (z : Disk n × I) := (z.2, q z.1)
  have hQ : Continuous Q := continuous_snd.prodMk (q.continuous.comp continuous_fst)
  have hquot : IsQuotientMap Q := hQ.isClosedMap.isQuotientMap hQ fun ⟨t, x⟩ ↦
    ⟨((hs x).choose, t), Prod.ext rfl (hs x).choose_spec⟩
  let H (z : I × EuclSphere n) := K ((hs z.2).choose, z.1)
  have hH : Continuous H := by
    rw [hquot.continuous_iff]
    have he : H ∘ Q = K := funext fun ⟨v, t⟩ ↦ hK _ v (hs (q v)).choose_spec t
    rw [he]
    exact K.continuous
  refine ⟨f p, ⟨{ toContinuousMap := ⟨H, hH⟩
                  map_zero_left := fun x ↦ ?_
                  map_one_left := fun x ↦ hk₁ _ }⟩⟩
  exact (hk₀ _).trans (congrArg f (hs x).choose_spec)

private theorem sphere_punctured_contractible {X : Type} [TopologicalSpace X] {n : ℕ}
    {f : EuclSphere n → X} (hf : IsEmbedding f) (p : EuclSphere n) :
    ContractibleSpace (↥(range f ∩ {f p}ᶜ : Set X)) := by
  let S := ({p}ᶜ : Set (EuclSphere n))
  have : ContractibleSpace S :=
    ((stereographic (norm_eq_of_mem_sphere p)).toHomeomorphSourceTarget.trans
      (Homeomorph.Set.univ _)).contractibleSpace
  have he : range (f ∘ (Subtype.val : S → EuclSphere n)) = range f ∩ {f p}ᶜ := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact ⟨⟨y.val, rfl⟩, fun h ↦ y.property (hf.injective h)⟩
    rintro ⟨⟨y, rfl⟩, hy⟩
    exact ⟨⟨y, fun h ↦ hy (congrArg f h)⟩, rfl⟩
  rw [← he]
  exact (hf.comp (IsEmbedding.subtypeVal (p := fun y ↦ y ∈ S))).toHomeomorph.symm.contractibleSpace

/-- The top homology of an open sphere survives in any T₁ ambient space. -/
theorem singularHomologyMap_injective_of_open_sphere {X : Type} [TopologicalSpace X]
    [T1Space X] {n : ℕ} (hn : 1 ≤ n) (f : C(EuclSphere n, X)) (hf : IsOpenEmbedding f) :
    Function.Injective (singularHomologyMap ℤ f n) := by
  let p := euclSphereSouthPole n
  let U := range f
  let V := ({f p}ᶜ : Set X)
  have hu : IsOpen U := hf.isOpen_range
  have hv : IsOpen V := isOpen_compl_singleton
  have hc : U ∪ V = univ := eq_univ_of_forall fun x ↦ by
    by_cases hx : x = f p
    · exact .inl ⟨p, hx.symm⟩
    exact .inr hx
  have : ContractibleSpace (↥(U ∩ V)) := sphere_punctured_contractible hf.isEmbedding p
  have : Subsingleton (SingularHomology ℤ (↥(U ∩ V)) n) :=
    contractible_singularHomology_subsingleton ℤ hn
  have hmv : Function.Injective (mayerVietorisOut ℤ U V n) := by
    apply (injective_iff_map_eq_zero _).mpr
    intro y hy
    obtain ⟨z, rfl⟩ := (mayerVietoris_exact_mid ℤ hu hv hc n y).mp hy
    rw [Subsingleton.elim z 0, map_zero]
  let e : EuclSphere n ≃ₜ U := hf.isEmbedding.toHomeomorph
  let E := homotopyEquivSingularHomologyEquiv ℤ e.toHomotopyEquiv n
  have he (a : SingularHomology ℤ (EuclSphere n) n) :
      mayerVietorisOut ℤ U V n (E a, 0) = singularHomologyMap ℤ f n a := by
    rw [mayerVietorisOut_apply, map_zero, add_zero]
    have hcomp : f = (mvInclUToX U).comp e.toContinuousMap := by ext; rfl
    rw [hcomp, singularHomologyMap_comp]
    rfl
  intro a b hab
  have heq := hmv ((he a).trans (hab.trans (he b).symm))
  exact E.injective (congrArg Prod.fst heq)

/-- A T₁ space containing an open sphere of dimension at least two is not aspherical. -/
theorem not_aspherical_of_open_sphere {X : Type} [TopologicalSpace X] [T1Space X]
    {n : ℕ} (hn : 2 ≤ n) {f : EuclSphere n → X} (hf : IsOpenEmbedding f) :
    ¬AsphericalSpace X := by
  intro h
  let g : C(EuclSphere n, X) := ⟨f, hf.continuous⟩
  have hi := singularHomologyMap_injective_of_open_sphere (by omega) g hf
  obtain ⟨x, hx⟩ := h.sphere_null hn g
  let a : C(EuclSphere n, Unit) := ContinuousMap.const _ ()
  let b : C(Unit, X) := ContinuousMap.const _ x
  have hc : g.Homotopic (b.comp a) := hx
  rw [singularHomologyMap_congr_homotopic ℤ hc, singularHomologyMap_comp] at hi
  have : Subsingleton (SingularHomology ℤ Unit n) :=
    contractible_singularHomology_subsingleton ℤ (by omega)
  have : Subsingleton (SingularHomology ℤ (EuclSphere n) n) := by
    refine ⟨fun v w ↦ hi ?_⟩
    exact congrArg (singularHomologyMap ℤ b n)
      (Subsingleton.elim (singularHomologyMap ℤ a n v) (singularHomologyMap ℤ a n w))
  have : Subsingleton ℤ :=
    (singularHomologyEuclSphereTopEquiv ℤ n (by omega)).symm.toEquiv.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℤ) 1)

end TopologyByExample
