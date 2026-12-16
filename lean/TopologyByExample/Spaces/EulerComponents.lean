/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteSigns
import all TopologyByExample.Spaces.CofiniteSigns
public import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.FiniteCovers
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Operators.ConsolidatedPart04

/-!
# Euler characteristic and the openness of components

Finite-dimensional rational homology in degree zero implies that all
connected components are open. A countably infinite product example of
Euler characteristic zero has a path component which is not open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Convexity CategoryTheory

universe u

namespace TopologyByExample.EulerComponents

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous bijection whose inverse is continuous on all singular simplices
induces homology isomorphisms in every degree. -/
theorem homology_iso (R : Type) [CommRing R] (i : C(X, Y)) (r : Y → X)
    (hi : Function.LeftInverse r i) (hi' : Function.RightInverse r i)
    (hr : ∀ (n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), Y)), Continuous (r ∘ s)) (n : ℕ) :
    Nonempty (SingularHomology R X n ≃ₗ[R] SingularHomology R Y n) := by
  let g := ComponentInclusion.retraction R r hr
  have hg : g ≫ concreteSingularChainMap R i = 𝟙 _ := by
    apply HomologicalComplex.Hom.ext
    funext k
    rw [HomologicalComplex.comp_f, HomologicalComplex.id_f]
    apply ModuleCat.hom_ext
    change (concreteMapChain R i k).comp (ComponentInclusion.push R r hr k) = LinearMap.id
    apply Finsupp.lhom_ext'
    intro s
    apply LinearMap.ext
    intro t
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, ComponentInclusion.push,
      Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteMapChain_single,
      LinearMap.id_apply]
    exact congrArg (fun z ↦ Finsupp.single z t) (ContinuousMap.ext (fun x ↦ hi' (s x)))
  let e : concreteSingularChainComplex R X ≅ concreteSingularChainComplex R Y :=
    ⟨concreteSingularChainMap R i, g, ComponentInclusion.splits R r hr i hi, hg⟩
  exact ⟨(singularHomologyIsoConcrete R X n ≪≫ HomologicalComplex.homologyMapIso e n ≪≫
    (singularHomologyIsoConcrete R Y n).symm).toLinearEquiv⟩

/-- Finite-dimensionality of the zeroth rational homology gives finitely
many path components. -/
theorem finite_components [h : EulerCharacteristicZeroSpace X] : Finite (ZerothHomotopy X) := by
  obtain ⟨_, _, hf, _⟩ := h
  have := hf 0
  exact (Module.finite_finsupp_self_iff.mp
    (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℚ X))).resolve_left (not_subsingleton ℚ)

/-- Euler characteristic zero forces openness of all connected components. -/
theorem openComponents [EulerCharacteristicZeroSpace X] : LocalHomotopy.OpenComponents X := by
  have := finite_components (X := X)
  have : Finite (ConnectedComponents X) :=
    Finite.of_surjective _ ZerothHomotopy.toConnectedComponents_surjective
  exact LocalHomotopy.components_iff.mpr fun x ↦
    (SatH.isClopen_connectedComponent_of_finite x).isOpen

section Products

variable {A : Type*} {B : Type*} [TopologicalSpace A] [TopologicalSpace B]

private theorem paths_of_product [Nonempty A] (h : LocalHomotopy.OpenPathComponents (A × B)) :
    LocalHomotopy.OpenPathComponents B := by
  let x := Classical.choice (inferInstance : Nonempty A)
  let f : C(B, A × B) := ⟨fun y ↦ (x, y), continuous_const.prodMk continuous_id⟩
  refine LocalHomotopy.paths_iff.mpr fun y ↦ ?_
  have he : pathComponent y = f ⁻¹' pathComponent (f y) :=
    Set.ext fun _ ↦ ⟨fun h ↦ Joined.map h f.continuous, fun h ↦ Joined.map h continuous_snd⟩
  rw [he]
  exact (LocalHomotopy.paths_iff.mp h (f y)).preimage f.continuous

/-- A nonempty product has open path components exactly when both factors do. -/
theorem paths_product_iff [Nonempty A] [Nonempty B] :
    LocalHomotopy.OpenPathComponents (A × B) ↔
      LocalHomotopy.OpenPathComponents A ∧ LocalHomotopy.OpenPathComponents B := by
  constructor
  · intro h
    have hs := (LocalHomotopy.OpenPathComponents.congr (Homeomorph.prodComm A B)).mp h
    exact ⟨paths_of_product hs, paths_of_product h⟩
  rintro ⟨ha, hb⟩
  apply LocalHomotopy.paths_iff.mpr
  rintro ⟨a, b⟩
  rw [pathComponent_prod]
  exact (LocalHomotopy.paths_iff.mp ha a).prod (LocalHomotopy.paths_iff.mp hb b)

end Products

open CofinitePoint

private def join (Y : Type u) [TopologicalSpace Y] (X : Type u) [TopologicalSpace X] :
    C(((X × Y) ⊕ X), X × CofinitePoint Y) :=
  ⟨Sum.elim (fun p ↦ (p.1, base p.2)) (fun x ↦ (x, point)),
    continuous_sum_dom.mpr ⟨continuous_fst.prodMk (openEmbedding.continuous.comp continuous_snd),
      continuous_id.prodMk continuous_const⟩⟩

private def separate (Y : Type u) (X : Type u) : X × CofinitePoint Y → ((X × Y) ⊕ X)
  | (x, base y) => Sum.inl (x, y)
  | (x, point) => Sum.inr x

private theorem continuous_separate (hp : pathComponent (point : CofinitePoint Y) = {point})
    {Z : Type*} [TopologicalSpace Z] [PathConnectedSpace Z] (s : C(Z, X × CofinitePoint Y)) :
    Continuous (separate Y X ∘ s) := by
  by_cases h : ∃ z, (s z).2 = point
  · obtain ⟨z, hz⟩ := h
    have he : separate Y X ∘ s = fun t ↦ Sum.inr (s t).1 := by
      funext t
      have ht : (s t).2 ∈ pathComponent (s z).2 :=
        (PathConnectedSpace.joined z t).map (continuous_snd.comp s.continuous)
      rw [hz, hp] at ht
      change (s t).2 = point at ht
      change separate Y X ((s t).1, (s t).2) = _
      rw [ht]
      rfl
    rw [he]
    exact continuous_inr.comp (continuous_fst.comp s.continuous)
  push Not at h
  have hh (t : Z) : ∃ y, base y = (s t).2 := by
    cases he : (s t).2 with
    | point => exact (h t he).elim
    | base y => exact ⟨y, rfl⟩
  choose f hf using hh
  have hc : Continuous f := openEmbedding.isEmbedding.isInducing.continuous_iff.mpr
    ((show base ∘ f = fun t ↦ (s t).2 from funext hf).symm ▸ continuous_snd.comp s.continuous)
  have he : separate Y X ∘ s = fun t ↦ Sum.inl ((s t).1, f t) := by
    funext t
    change separate Y X ((s t).1, (s t).2) = _
    rw [← hf t]
    rfl
  rw [he]
  exact continuous_inl.comp ((continuous_fst.comp s.continuous).prodMk hc)

/-- Multiplication by a cofinite-point extension with two contractible path
components preserves Euler characteristic zero when the base is contractible. -/
theorem product_zero [ContractibleSpace Y] [EulerCharacteristicZeroSpace X]
    (hp : pathComponent (point : CofinitePoint Y) = {point}) :
    EulerCharacteristicZeroSpace (X × CofinitePoint Y) := by
  have h0 : EulerCharacteristicZeroSpace ((X × Y) ⊕ X) :=
    CWComplexes.sum_eulerZero
      (CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right.mpr inferInstance)
      inferInstance
  have e (n : ℕ) : Nonempty (SingularHomology ℚ ((X × Y) ⊕ X) n ≃ₗ[ℚ]
      SingularHomology ℚ (X × CofinitePoint Y) n) := by
    apply homology_iso ℚ (join Y X) (separate Y X) _ _ (fun _ ↦ continuous_separate hp)
    · rintro (⟨x, y⟩ | x) <;> rfl
    rintro ⟨x, _ | y⟩ <;> rfl
  obtain ⟨N, hvan, hfin, hsum⟩ := h0
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (e n).some.symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (e n).some
  convert hsum using 2 with n _
  rw [(e n).some.finrank_eq]

section Point

variable [T1Space X]

private def punctured (X : Type u) : Set (CofinitePoint (OpenExtension X)) :=
  {base OpenExtension.point}ᶜ

private theorem omit_points (s : Set (CofinitePoint (OpenExtension X))) (hs : s.Finite)
    (hq : base OpenExtension.point ∈ s) : IsOpen sᶜ := by
  refine ⟨⟨?_, fun h ↦ (h hq).elim⟩,
    fun _ ↦ by simpa using hs⟩
  have hi : Function.Injective (base ∘ (OpenExtension.some : X → OpenExtension X)) :=
    openEmbedding.injective.comp OpenExtension.some_injective
  exact (hs.preimage hi.injOn).isClosed.isOpen_compl

private theorem t1_punctured : T1Space (punctured X) := by
  constructor
  intro x
  let F : Set (CofinitePoint (OpenExtension X)) := {base OpenExtension.point, x.val}
  have hc : IsClosed F := isOpen_compl_iff.mp (omit_points F (by unfold F; simp) (by simp [F]))
  have he : ({x} : Set (punctured X)) = Subtype.val ⁻¹' F := by
    ext y
    have hn : y.val ≠ base OpenExtension.point := y.property
    simp [F, hn, Subtype.ext_iff]
  rw [he]
  exact hc.preimage continuous_subtypeVal

variable [Countable X]

/-- In the cofinite-point extension of the open extension of a countable T₁
space the final point is a path component. -/
theorem singleton_component :
    pathComponent (point : CofinitePoint (OpenExtension X)) = {point} := by
  have := t1_punctured (X := X)
  have : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hq : IsOpen (punctured X) := omit_points _ (finite_singleton _) rfl
  have hc : IsClosed ({point} : Set (CofinitePoint (OpenExtension X))) := by
    apply isOpen_compl_iff.mp
    refine ⟨?_, by simp⟩
    have he : base ⁻¹' ({point}ᶜ : Set (CofinitePoint (OpenExtension X))) = univ := by
      ext
      simp
    rw [he]
    exact isOpen_univ
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr (mem_pathComponent_self _))
  rintro y ⟨γ⟩
  let S := γ ⁻¹' {point}
  have ho : IsOpen S := by
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    have he : γ t = point := ht
    have hn : γ t ∈ punctured X := by simp [he, punctured]
    obtain ⟨U, ⟨hu, htu, hp⟩, hh⟩ := (isOpen_isPathConnected_basis t).mem_iff.mp
      ((hq.preimage γ.continuous).mem_nhds hn)
    have := isPathConnected_iff_pathConnectedSpace.mp hp
    let f : C(U, punctured X) := ⟨fun z ↦ ⟨γ z, hh z.property⟩,
      (γ.continuous.comp continuous_subtypeVal).subtype_mk _⟩
    refine Filter.mem_of_superset (hu.mem_nhds htu) fun z hz ↦ ?_
    have equ := TotallyPathDisconnectedSpace.eq_of_joined _ _
      ((PathConnectedSpace.joined (⟨z, hz⟩ : U) ⟨t, htu⟩).map f.continuous)
    exact (congrArg Subtype.val equ).trans he
  have hall := (show IsClopen S from ⟨hc.preimage γ.continuous, ho⟩).eq_univ
    ⟨0, show γ 0 = point from γ.source⟩
  have : γ 1 = point := (hall.symm ▸ mem_univ 1 : (1 : unitInterval) ∈ S)
  exact γ.target.symm.trans this

/-- The singleton path component at the final point is not open if the
initial space is infinite. -/
theorem not_open_paths [Infinite X] :
    ¬LocalHomotopy.OpenPathComponents (CofinitePoint (OpenExtension X)) := by
  intro h
  have ho := LocalHomotopy.paths_iff.mp h point
  rw [singleton_component] at ho
  have hi : Function.Injective (base ∘ (OpenExtension.some : X → OpenExtension X)) :=
    openEmbedding.injective.comp OpenExtension.some_injective
  have hf := (ho.2 rfl).preimage hi.injOn
  exact infinite_univ (α := X) (hf.subset (by intro x _; exact nofun))

end Point

/-- The product with the pseudocircle has zero Euler characteristic. -/
theorem eulerZero : EulerCharacteristicZeroSpace
    (Pseudocircle × CofinitePoint (OpenExtension (CofiniteTopology ℕ))) := by
  have := Pseudocircle.eulerZero
  have := GapTransfers.contractibleSpace_openExtension (X := CofiniteTopology ℕ)
  exact product_zero singleton_component

/-- There are countably infinitely many points in this product. -/
theorem countablyInfinite :
    Cardinal.mk (Pseudocircle × CofinitePoint (OpenExtension (CofiniteTopology ℕ))) =
      Cardinal.aleph0 := by
  have hi : Function.Injective
      (base ∘ (OpenExtension.some : CofiniteTopology ℕ → OpenExtension (CofiniteTopology ℕ))) :=
    openEmbedding.injective.comp OpenExtension.some_injective
  have := Infinite.of_injective _ hi
  exact Cardinal.mk_eq_aleph0 _

end TopologyByExample.EulerComponents
