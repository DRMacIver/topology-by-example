/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart04
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Spaces.CWComplexes.Bundle01
public import TopologyByExample.Spaces.CWManifoldLandmarks
import all TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle02
import all TopologyByExample.Theorems.AlgebraicTopology.Bundle02
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle04
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle21
public import TopologyByExample.Theorems.General.Bundle27
import all TopologyByExample.Theorems.General.Bundle27
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.General.Bundle32`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.EulerComponents
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.FixedPointPseudocircle
section _Consolidated_002

/-!
# Closed points and a fixed-point example with Euler characteristic zero

A missing common specialization along a chain gives a fixed-point-free self-map.
Adjoining isolated points over a single point of the pseudocircle forces fixed
points without altering singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function CategoryTheory

namespace TopologyByExample

namespace FixedPointProperty

variable {X : Type*} [TopologicalSpace X] [FixedPointProperty X]

/-- With the fixed-point property every chain of singleton closures has nonempty
intersection. -/
theorem chain (S : Set (Set X)) (hs : ∀ A ∈ S, ∃ x : X, closure {x} = A)
    (hc : IsChain (· ⊆ ·) S) : (⋂₀ S).Nonempty := by
  classical
  by_contra he
  choose p hp using fun A : S ↦ hs A.val A.property
  let bad (x : X) := {A : S | x ∉ A.val}
  have hn (x : X) : (bad x).Nonempty := by
    by_contra h
    exact he ⟨x, mem_sInter.mpr fun A ha ↦ by_contra fun h' ↦ h ⟨⟨A, ha⟩, h'⟩⟩
  have wf : WellFounded (WellOrderingRel : S → S → Prop) := WellOrderingRel.isWellOrder.wf
  let i (x : X) := wf.min (bad x) (hn x)
  have miss (x : X) : x ∉ (i x).val := wf.min_mem (bad x) (hn x)
  have hf : Continuous (fun x ↦ p (i x)) := by
    refine continuous_def.mpr fun V hv ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    have hcl : IsClosed (i x).val := (hp (i x)) ▸ isClosed_closure
    refine ⟨(i x).valᶜ, ?_, hcl.isOpen_compl, miss x⟩
    intro y hy
    change p (i y) ∈ V
    rcases trichotomous_of WellOrderingRel (i y) (i x) with h | h | h
    · have hx' : x ∈ (i y).val := by
        by_contra hn'
        exact wf.not_lt_min (bad x) (x := i y) hn' h
      have hi : (i x).val ⊆ (i y).val :=
        (hc.total (i x).property (i y).property).resolve_right fun h' ↦ miss x (h' hx')
      have hh : p (i y) ⤳ p (i x) := specializes_iff_mem_closure.mpr (by
        rw [hp]
        exact hi (by rw [← hp]; exact subset_closure rfl))
      exact hh.mem_open hv hx
    · rw [h]
      exact hx
    exact (wf.not_lt_min (bad y) (x := i x) hy h).elim
  obtain ⟨x, hx⟩ := out _ hf
  apply miss x
  rw [← hp, show p (i x) = x from hx]
  exact subset_closure rfl

/-- Each point of a space with the fixed-point property specializes to a closed point. -/
theorem closed_specialization (x : X) : ∃ y : X, x ⤳ y ∧ IsClosed ({y} : Set X) := by
  have := fixedPointProperty_t0Space (X := X)
  let S := range (fun x : X ↦ closure {x})
  have lower (c : Set (Set X)) (hc : c ⊆ S) (ht : IsChain (· ⊆ ·) c) (_ : c.Nonempty) :
      ∃ F ∈ S, ∀ A ∈ c, F ⊆ A := by
    obtain ⟨y, hy⟩ := chain c (fun _ h ↦ hc h) ht
    refine ⟨_, mem_range_self y, fun A ha ↦ ?_⟩
    obtain ⟨z, rfl⟩ := hc ha
    exact closure_minimal (singleton_subset_iff.mpr (mem_sInter.mp hy _ ha)) isClosed_closure
  obtain ⟨M, hM, ⟨y, rfl⟩, hmin⟩ := zorn_superset_nonempty S lower _ (mem_range_self x)
  refine ⟨y, specializes_iff_mem_closure.mpr (hM (subset_closure rfl)), ?_⟩
  apply isClosed_of_closure_subset
  intro z hz
  have hz' : closure {z} ⊆ closure {y} :=
    closure_minimal (singleton_subset_iff.mpr hz) isClosed_closure
  have hy : z ⤳ y := specializes_iff_mem_closure.mpr
    (hmin (mem_range_self z) hz' (subset_closure rfl))
  exact (hy.antisymm (specializes_iff_mem_closure.mpr hz)).eq

/-- Spaces with the fixed-point property have a closed point. -/
theorem hasClosedPoint : HasClosedPoint X := by
  obtain ⟨x, _⟩ := out (id : X → X) continuous_id
  obtain ⟨y, _, hy⟩ := closed_specialization x
  exact ⟨y, hy⟩

end FixedPointProperty

namespace FixedPointPseudocircle

open Pseudocircle CocountableCopies

/-- The pseudocircle and just the point above its first closed point in each side copy. -/
def carrier : Set (CocountableCopies Pseudocircle) :=
  range centre ∪ range fun i : ℝ ↦ side i a₀

/-- The subspace with a cocountable family of isolated points over one vertex. -/
abbrev Space := ↥carrier

/-- The central inclusion. -/
def base : C(Pseudocircle, Space) :=
  ⟨fun x ↦ ⟨centre x, Or.inl (mem_range_self x)⟩, includeX.continuous.subtype_mk _⟩

/-- An isolated point. -/
def tip (i : ℝ) : Space := ⟨side i a₀, Or.inr (mem_range_self i)⟩

instance : Nontrivial Space := ⟨base a₀, tip 0, by
  intro he
  cases (show centre a₀ = side 0 a₀ from congrArg Subtype.val he)⟩

private theorem cases_space (x : Space) : (∃ a, x = base a) ∨ ∃ i, x = tip i := by
  rcases x.property with ⟨a, ha⟩ | ⟨i, hi⟩
  · exact Or.inl ⟨a, Subtype.ext ha.symm⟩
  exact Or.inr ⟨i, Subtype.ext hi.symm⟩


private theorem read_mono {x y : Space} (h : x ⤳ y) : read y.val ≤ read x.val := by
  let S : Set (CocountableCopies Pseudocircle) := {x.val, y.val}
  have : Finite S := Set.toFinite S
  have hr : ContinuousOn read S :=
    continuousOn_iff_continuous_domRestrict.mpr (read_cont continuous_subtypeVal)
  have hs : read x.val ⤳ read y.val := (h.map continuous_subtypeVal).map_of_continuousOn
    hr (by simp [S]) (by simp [S])
  exact hs.mem_open (Pseudocircle.isOpen_iff.mpr (IsUpperSet.Ici _)) self_mem_Ici

private theorem tip_to_base (i : ℝ) : tip i ⤳ base a₀ :=
  IsInducing.subtypeVal.specializes_iff.mp (jump (side i a₀))

private theorem tip_unique {x : Space} {i : ℝ} (h : x ⤳ tip i) : x = tip i := by
  obtain ⟨z, hz⟩ := (h.map continuous_subtypeVal).mem_open (side_open i) (mem_range_self a₀)
  rcases cases_space x with ⟨a, rfl⟩ | ⟨j, rfl⟩
  · cases (show side i z = centre a from hz)
  have h' := (side.inj (show side i z = side j a₀ from hz)).1
  rw [h']

private theorem descending {f : Space → Space} (hf : Continuous f) {a : Pseudocircle}
    (h : base a ⤳ f (base a)) : ∃ x, f x = x := by
  rcases cases_space (f (base a)) with ⟨b, hb⟩ | ⟨i, hi⟩
  · rw [hb] at h
    rcases le_def.mp (show b ≤ a from read_mono h) with rfl | ⟨hlo, _⟩
    · exact ⟨base b, hb⟩
    have hh := h.map hf
    rw [hb] at hh
    rcases cases_space (f (base b)) with ⟨c, hc⟩ | ⟨j, hj⟩
    · rw [hc] at hh
      have he := (le_def.mp (show c ≤ b from read_mono hh)).resolve_right fun h' ↦ h'.2 hlo
      exact ⟨base b, hc.trans (congrArg base he)⟩
    rw [hj] at hh
    exact ⟨base b, hj.trans (tip_unique hh).symm⟩
  rw [hi] at h
  exact ⟨base a, hi.trans (tip_unique h).symm⟩

private theorem cocountable {U : Set Space} (h : IsOpen U) (a : Pseudocircle)
    (ha : base a ∈ U) : {i | tip i ∉ U}.Countable := by
  obtain ⟨V, hv, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp h
  apply (hv.2.2.2 a ha).mono
  intro i hi
  exact ⟨a₀, hi⟩

/-- Every continuous self-map of the enlarged pseudocircle has a fixed point. -/
theorem fixedPoint : FixedPointProperty Space := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra hn
  rcases cases_space (f (base a₀)) with ⟨b, he⟩ | ⟨j, he⟩
  · have central (i : ℝ) : ∃ a, f (tip i) = base a := by
      rcases cases_space (f (tip i)) with h | ⟨j, hj⟩
      · exact h
      have hs := (tip_to_base i).map hf
      rw [he, hj] at hs
      have h0 := (le_def.mp (show b ≤ a₀ from read_mono hs)).resolve_right fun h ↦ h.2 trivial
      exact (hn ⟨base a₀, he.trans (congrArg base h0)⟩).elim
    have few (a : Pseudocircle) : {i | f (tip i) = base a}.Countable := by
      have h : ¬base a ⤳ f (base a) := fun h ↦ hn (descending hf h)
      rw [specializes_iff_forall_open] at h
      push Not at h
      obtain ⟨V, hv, hx, hy⟩ := h
      apply (cocountable (hv.preimage hf) a hx).mono
      intro i hi h'
      exact hy ((show f (tip i) = base a from hi) ▸ (show f (tip i) ∈ V from h'))
    exact not_countable_univ ((countable_iUnion few).mono fun i _ ↦ mem_iUnion.mpr (central i))
  have h := (tip_to_base j).map hf
  rw [he] at h
  exact hn ⟨tip j, tip_unique h⟩



/-- The central inclusion preserves singular homology in every degree. -/
theorem homology (R : Type) [CommRing R] (n : ℕ) :
    Bijective (singularHomologyMap R base n) := by
  let j : C(Space, CocountableCopies Pseudocircle) := ⟨Subtype.val, continuous_subtypeVal⟩
  constructor
  · intro x y h
    have he := congrArg (singularHomologyMap R j n) h
    rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
      ← singularHomologyMap_comp] at he
    exact (CocountableCopies.homology R n).injective he
  intro x
  obtain ⟨S, hs, y, hy⟩ := separable_support R n x
  let i : C(S, Space) := ⟨Subtype.val, continuous_subtypeVal⟩
  let r : C(S, Pseudocircle) := ⟨read ∘ j ∘ i, read_cont (j.continuous.comp i.continuous)⟩
  have hh : i.Homotopic (base.comp r) :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      IsInducing.subtypeVal.specializes_iff.mp (jump (j (i z)))
  refine ⟨singularHomologyMap R r n y, ?_⟩
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
    ← singularHomologyMap_congr_homotopic R hh]
  exact hy

/-- The enlarged space has Euler characteristic zero. -/
theorem eulerZero : EulerCharacteristicZeroSpace Space := by
  let e (n : ℕ) : SingularHomology ℚ Pseudocircle n ≃ₗ[ℚ] SingularHomology ℚ Space n :=
    LinearEquiv.ofBijective (singularHomologyMap ℚ base n).hom (homology ℚ n)
  obtain ⟨N, hvan, hfin, hsum⟩ := Pseudocircle.eulerZero
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (e n).symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (e n)
  convert hsum using 2 with n _
  rw [(e n).finrank_eq]

end FixedPointPseudocircle

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.PointStar
section _Consolidated_003

/-!
# A star of spaces attached to an isolated point

Each branch retracts from the star, and finitely many branches suffice
to support each singular homology class. The real projective plane gives
an example with the fixed-point property, vanishing positive rational
homology and infinitely generated first integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory Function Convexity
open scoped unitInterval

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every singular homology class is the image of a class on a compact subspace. -/
theorem compact_support_singularHomology (R : Type) [CommRing R] (n : ℕ)
    (x : SingularHomology R X n) :
    ∃ S : Set X, IsCompact S ∧ ∃ y : SingularHomology R S n,
      singularHomologyMap R ⟨Subtype.val, continuous_subtypeVal⟩ n y = x := by
  classical
  let K := concreteSingularChainComplex R X
  let e := singularHomologyIsoConcrete R X n
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective (K.homologyπ n)).mp inferInstance (e.hom x)
  let c : ConcreteChain R X n := K.iCycles n z
  let S := ⋃ s ∈ c.support, range s
  let i : C(S, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hm : ∀ s ∈ c.support, ∀ t, s t ∈ S := fun s hs t ↦
    mem_iUnion₂.mpr ⟨s, hs, mem_range_self t⟩
  let lift (s : {s // s ∈ c.support}) : C(StdSimplex ℝ (Fin (n + 1)), S) :=
    ⟨fun t ↦ ⟨s.val t, hm _ s.property t⟩, s.val.continuous.subtype_mk (hm _ s.property)⟩
  have hs : IsCompact S :=
    c.support.finite_toSet.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
  let L := concreteSingularChainComplex R S
  let φ : L ⟶ K := concreteSingularChainMap R i
  let d : ConcreteChain R S n :=
    ∑ s ∈ c.support.attach, Finsupp.single (lift s) (c s.val)
  have hd : (φ.f n) d = c := by
    change concreteMapChain R i n d = c
    simp only [d, map_sum, concreteMapChain_single]
    have he : ∀ s, i.comp (lift s) = s.val := fun s ↦ ContinuousMap.ext fun _ ↦ rfl
    simp_rw [he]
    rw [Finset.sum_attach c.support (fun s ↦ Finsupp.single s (c s))]
    exact Finsupp.sum_single c
  have hd₀ : (L.sc n).g d = 0 := by
    let q := (ComplexShape.down ℕ).next n
    have hi : Injective (φ.f q) := Finsupp.mapDomain_injective fun s t h ↦
      ContinuousMap.ext fun u ↦ Subtype.ext (ContinuousMap.congr_fun h u)
    apply hi
    rw [map_zero]
    change (L.d n q ≫ φ.f q) d = 0
    rw [← φ.comm, ConcreteCategory.comp_apply, hd]
    change (K.iCycles n ≫ K.d n q) z = 0
    rw [HomologicalComplex.iCycles_d]
    rfl
  let t := (L.sc n).moduleCatCyclesIso.inv ⟨d, hd₀⟩
  have ht : L.iCycles n t = d := by
    change (L.sc n).iCycles t = _
    unfold t
    rw [← ConcreteCategory.comp_apply, ShortComplex.moduleCatCyclesIso_inv_iCycles]
    rfl
  have he : HomologicalComplex.cyclesMap φ n t = z := by
    apply (ModuleCat.mono_iff_injective (K.iCycles n)).mp inferInstance
    rw [← ConcreteCategory.comp_apply, HomologicalComplex.cyclesMap_i,
      ConcreteCategory.comp_apply, ht]
    exact hd
  let g := singularHomologyIsoConcrete R S n
  refine ⟨S, hs, g.inv (L.homologyπ n t), ?_⟩
  apply (ModuleCat.mono_iff_injective e.hom).mp inferInstance
  rw [← hz, ← ConcreteCategory.comp_apply, singularHomologyMap,
    singularHomologyIsoConcrete_naturality, ConcreteCategory.comp_apply]
  change HomologicalComplex.homologyMap φ n (g.hom (g.inv (L.homologyπ n t))) = _
  rw [← ConcreteCategory.comp_apply g.inv, Iso.inv_hom_id, ModuleCat.id_apply,
    ← ConcreteCategory.comp_apply, HomologicalComplex.homologyπ_naturality,
    ConcreteCategory.comp_apply, he]

/-- A central point with branches indexed by pairs of natural numbers and marked points. -/
inductive PointStar (X : Type*)
  | hub
  | branch (i : ℕ × X) (x : X)

namespace PointStar

instance : Nonempty (PointStar X) := ⟨hub⟩

instance [Nonempty X] : Nontrivial (PointStar X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨hub, branch (0, x) x, by simp⟩

instance : TopologicalSpace (PointStar X) where
  IsOpen U := (∀ i, IsOpen (branch i ⁻¹' U)) ∧ (∀ i, branch i i.2 ∈ U → hub ∈ U)
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := ⟨fun i ↦ (hu.1 i).inter (hv.1 i),
    fun i h ↦ ⟨hu.2 i h.1, hv.2 i h.2⟩⟩
  isOpen_sUnion _ hs := by
    constructor
    · intro i
      rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs u hu).1 i
    · rintro i ⟨u, hu, hi⟩
      exact ⟨u, hu, (hs u hu).2 i hi⟩

/-- Apply a homeomorphism to each point and each marked point. -/
def map (e : X ≃ₜ Y) : PointStar X → PointStar Y
  | hub => hub
  | branch i x => branch (i.1, e i.2) (e x)

/-- Continuity of the map on stars. -/
theorem continuous_map (e : X ≃ₜ Y) : Continuous (map e) :=
  continuous_def.mpr fun _ h ↦ ⟨fun i ↦ (h.1 (i.1, e i.2)).preimage e.continuous,
    fun i ↦ h.2 (i.1, e i.2)⟩

/-- The construction is invariant under homeomorphisms. -/
def congr (e : X ≃ₜ Y) : PointStar X ≃ₜ PointStar Y where
  toFun := map e
  invFun := map e.symm
  left_inv := by rintro (_ | ⟨⟨i,p⟩, x⟩) <;> simp [map]
  right_inv := by rintro (_ | ⟨⟨i,p⟩, x⟩) <;> simp [map]
  continuous_toFun := continuous_map _
  continuous_invFun := continuous_map _

/-- Branch inclusion. -/
def inc (i : ℕ × X) : C(X, PointStar X) :=
  ⟨branch i, continuous_def.mpr fun _ h ↦ h.1 i⟩

/-- Each marked point is a specialisation of the hub. -/
theorem jump (i : ℕ × X) : hub ⤳ branch i i.2 :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2 i

open Classical in
/-- Projection onto a branch. -/
def project (i : ℕ × X) : PointStar X → X
  | hub => i.2
  | branch j x => if j = i then x else i.2

omit [TopologicalSpace X] in
/-- Projecting an included point recovers it. -/
@[simp] theorem project_self (i : ℕ × X) (x : X) : project i (branch i x) = x := by
  simp [project]

/-- Projection onto a branch, bundled as a continuous map. -/
def retract (i : ℕ × X) : C(PointStar X, X) := by
  refine ⟨project i, continuous_def.mpr fun U hu ↦ ⟨fun j ↦ ?_, fun j hj ↦ ?_⟩⟩
  · change IsOpen ((project i ∘ branch j) ⁻¹' U)
    apply hu.preimage
    by_cases h : j = i
    · subst j
      simp only [comp_def, project_self]
      exact continuous_id
    simp only [comp_def, project, h, ite_false]
    exact continuous_const
  · change project i (branch j j.2) ∈ U at hj
    change i.2 ∈ U
    by_cases h : j = i
    · subst j
      simpa using hj
    simpa [project, h] using hj

/-- Every branch is a retract. -/
theorem leftInverse (i : ℕ × X) : LeftInverse (retract i) (inc i) := project_self i

/-- The star of a path connected space is path connected. -/
theorem pathConnected [h : PathPreconnectedSpace X] : PathConnectedSpace (PointStar X) := by
  classical
  have hmain : ∀ z : PointStar X, Joined hub z := by
    rintro (_ | ⟨i, x⟩)
    · exact .refl _
    let p : Path hub (branch i i.2) := {
      toFun := ({1} : Set I).piecewise (fun _ ↦ branch i i.2) (fun _ ↦ hub)
      continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
        continuous_const continuous_const fun _ ↦ jump i
      source' := by simp
      target' := by simp }
    exact Joined.trans ⟨p⟩ ((h.joined _ _).map (inc i).continuous)
  exact ⟨inferInstance, fun x y ↦ (hmain x).symm.trans (hmain y)⟩

private theorem branch_closed [T1Space X] (i : ℕ × X) (x : X) :
    IsClosed ({branch i x} : Set (PointStar X)) := by
  refine isOpen_compl_iff.mp ⟨fun j ↦ ?_, fun _ _ ↦ by simp⟩
  by_cases he : j = i
  · subst j
    convert (isClosed_singleton (x := x)).isOpen_compl using 1
    ext
    simp
  convert isOpen_univ using 1
  ext
  simp [he]

/-- The fixed-point property passes to the star of a T₁ space. -/
theorem fixedPoint [T1Space X] [h : FixedPointProperty X] :
    FixedPointProperty (PointStar X) := by
  refine ⟨fun f hf ↦ ?_⟩
  cases he : f hub with
  | hub => exact ⟨hub, he⟩
  | branch i x =>
    have hi : f (branch i i.2) = branch i x := by
      have hs := (jump i).map hf
      rw [he] at hs
      exact hs.mem_closed (branch_closed i x) rfl
    obtain ⟨y, hy⟩ := h.out _ ((retract i).continuous.comp (hf.comp (inc i).continuous))
    change project i (f (branch i y)) = y at hy
    refine ⟨branch i y, ?_⟩
    by_cases h : y = i.2
    · subst y
      rw [hi, project_self] at hy
      rw [hi, hy]
    cases he' : f (branch i y) with
    | hub =>
      rw [he'] at hy
      exact (h hy.symm).elim
    | branch j z =>
      rw [he'] at hy
      by_cases hej : j = i
      · subst j
        rw [project_self] at hy
        rw [hy]
      simp [project, hej, Ne.symm h] at hy


/-- The open spoke consisting of one branch and the hub. -/
def spoke (i : ℕ × X) : Set (PointStar X) := insert hub (range (branch i))

omit [TopologicalSpace X] in
private theorem mem_spoke (i j : ℕ × X) (x : X) : branch i x ∈ spoke j ↔ i = j := by
  simp [spoke, eq_comm]

private theorem open_spoke (i : ℕ × X) : IsOpen (spoke i) := by
  refine ⟨fun j ↦ ?_, fun _ _ ↦ mem_insert _ _⟩
  by_cases he : j = i
  · convert isOpen_univ using 1
    ext
    simp [mem_spoke, he]
  convert isOpen_empty using 1
  ext
  simp [mem_spoke, he]

private theorem single_vanish (R : Type) [CommRing R] (n : ℕ)
    (h : Subsingleton (SingularHomology R X n)) (i : ℕ × X) :
    Subsingleton (SingularHomology R (spoke i) n) := by
  let c : C(X, spoke i) :=
    ⟨fun x ↦ ⟨branch i x, (mem_spoke i i x).mpr rfl⟩, (inc i).continuous.subtype_mk _⟩
  let r : C(spoke i, X) := (retract i).comp ⟨Subtype.val, continuous_subtypeVal⟩
  have hh : (ContinuousMap.id (spoke i)).Homotopic (c.comp r) := by
    apply SpecializationContractions.homotopic_of_specializes
    intro z
    rw [subtype_specializes_iff]
    change z.val ⤳ branch i (project i z.val)
    rcases z with ⟨z, rfl | ⟨x, rfl⟩⟩
    · exact jump i
    simpa only [project_self] using (specializes_rfl (x := branch i x))
  have hl : LeftInverse (singularHomologyMap R c n).hom (singularHomologyMap R r n).hom := by
    intro x
    change (singularHomologyMap R r n ≫ singularHomologyMap R c n) x = x
    rw [← singularHomologyMap_comp, ← singularHomologyMap_congr_homotopic R hh,
      singularHomologyMap_id, ModuleCat.id_apply]
  exact hl.injective.subsingleton

/-- Homology vanishes on a union of two open sets if it vanishes on each
set in that degree and the intersection consists of a single point. -/
theorem union_vanish (R : Type) [CommRing R] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (huv : U ∪ V = univ)
    [Subsingleton (U ∩ V : Set X)] [Nonempty (U ∩ V : Set X)] (n : ℕ)
    (hU : Subsingleton (SingularHomology R U (n + 1)))
    (hV : Subsingleton (SingularHomology R V (n + 1))) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  let f := mayerVietorisBoundary R hu hv huv n
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  have hd : f x = 0 := by
    let r := ContinuousMap.const U (Classical.arbitrary (U ∩ V : Set X))
    have hi := CWComplexes.split_linear R (mvInclUVToU U V) r
      (fun _ ↦ Subsingleton.elim _ _) n
    apply hi.injective
    rw [map_zero]
    have hg : mayerVietorisIn R U V n (f x) = 0 :=
      (mayerVietoris_exact_left R hu hv huv n _).mpr ⟨x, rfl⟩
    exact congrArg Prod.fst hg
  obtain ⟨y, rfl⟩ := (mayerVietoris_exact_right R hu hv huv n x).mp hd
  rw [show y = 0 from Subsingleton.elim _ _, map_zero]


private def region (F : Finset (ℕ × X)) : Set (PointStar X) :=
  insert hub (⋃ i ∈ F, spoke i)

omit [TopologicalSpace X] in
private theorem mem_region (F : Finset (ℕ × X)) (i : ℕ × X) (x : X) :
    branch i x ∈ region F ↔ i ∈ F := by
  simp [region, mem_spoke]

private theorem open_region (F : Finset (ℕ × X)) : IsOpen (region F) := by
  have h : IsOpen ({hub} : Set (PointStar X)) := by
    refine ⟨fun i ↦ ?_, fun _ _ ↦ rfl⟩
    convert isOpen_empty using 1
    ext
    simp
  exact h.union (isOpen_biUnion fun i _ ↦ open_spoke i)

private theorem finite_vanish (R : Type) [CommRing R] (n : ℕ)
    (h : Subsingleton (SingularHomology R X (n + 1))) (F : Finset (ℕ × X)) :
    Subsingleton (SingularHomology R (region F) (n + 1)) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    rw [show region (∅ : Finset (ℕ × X)) = {hub} by simp [region]]
    exact CWComplexes.contractible_singularHomology_subsingleton R (by omega)
  | @insert i F hi ih =>
    have he : region (insert i F) = spoke i ∪ region F := by
      ext z
      cases z with
      | hub => simp [spoke, region]
      | branch j y => simp [mem_region, mem_spoke]
    rw [he]
    let r : (spoke i ∪ region F : Set (PointStar X)) → PointStar X := Subtype.val
    have hr : IsEmbedding r := IsEmbedding.subtypeVal
    have hu := hr.homeomorphOfSubsetRange (s := spoke i)
      (by rw [show range r = spoke i ∪ region F from Subtype.range_val]; exact subset_union_left)
    have hv := hr.homeomorphOfSubsetRange (s := region F)
      (by rw [show range r = spoke i ∪ region F from Subtype.range_val]; exact subset_union_right)
    have hl : Subsingleton (SingularHomology R (spoke i) (n + 1)) := single_vanish R _ h i
    let S := r ⁻¹' spoke i ∩ r ⁻¹' region F
    have hs : Nonempty S := ⟨⟨⟨hub, Or.inl (mem_insert _ _)⟩, mem_insert _ _, mem_insert _ _⟩⟩
    have hz (z : S) : z.val.val = hub := by
      have h₁ : z.val.val ∈ spoke i := z.property.1
      have h₂ : z.val.val ∈ region F := z.property.2
      generalize z.val.val = y at *
      cases y with
      | hub => rfl
      | branch j x =>
        obtain rfl := (mem_spoke _ _ _).mp h₁
        exact (hi ((mem_region _ _ _).mp h₂)).elim
    have ht : Subsingleton S := ⟨fun x y ↦
      Subtype.ext (Subtype.ext ((hz x).trans (hz y).symm))⟩
    exact union_vanish R ((open_spoke i).preimage hr.continuous)
      ((open_region F).preimage hr.continuous)
      (by rw [← preimage_union]; exact eq_univ_of_forall fun z ↦ z.property) n
      (Homeomorph.singularHomologyEquiv R hu (n + 1)).toEquiv.subsingleton
      (Homeomorph.singularHomologyEquiv R hv (n + 1)).toEquiv.subsingleton

private theorem compact_region [Nonempty X] (K : Set (PointStar X)) (hk : IsCompact K) :
    ∃ F : Finset (ℕ × X), K ⊆ region F := by
  have hc : K ⊆ ⋃ i, spoke i := by
    rintro (_ | ⟨i, x⟩) _
    · exact mem_iUnion.mpr ⟨(0, Classical.arbitrary X), mem_insert _ _⟩
    exact mem_iUnion.mpr ⟨i, (mem_spoke _ _ _).mpr rfl⟩
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ open_spoke hc
  exact ⟨F, fun z hz ↦ Or.inr (hF hz)⟩

/-- Vanishing in a positive degree passes from a nonempty space to its star. -/
theorem vanish [Nonempty X] (R : Type) [CommRing R] (n : ℕ)
    (h : Subsingleton (SingularHomology R X (n + 1))) :
    Subsingleton (SingularHomology R (PointStar X) (n + 1)) := by
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  obtain ⟨S, hs, y, rfl⟩ := compact_support_singularHomology R _ x
  obtain ⟨F, hF⟩ := compact_region S hs
  let a : C(S, region F) := ⟨inclusion hF, continuous_inclusion hF⟩
  let b : C(region F, PointStar X) := ⟨Subtype.val, continuous_subtypeVal⟩
  change singularHomologyMap R (b.comp a) (n + 1) y = 0
  rw [singularHomologyMap_comp, ConcreteCategory.comp_apply,
    (finite_vanish R n h F).elim (singularHomologyMap R a (n + 1) y) 0, map_zero]

/-- Rational acyclicity passes to the star. -/
theorem rational [h : RationallyAcyclicSpace X] : RationallyAcyclicSpace (PointStar X) := by
  have := h.pathConnected
  refine ⟨pathConnected, fun n hn ↦ ?_⟩
  cases n with
  | zero => omega
  | succ n => exact vanish ℚ n (h.vanish _ hn)

/-- Integral acyclicity passes to the star. -/
theorem acyclic [h : AcyclicSpace X] : AcyclicSpace (PointStar X) := by
  have := h.pathConnected
  refine ⟨pathConnected, fun n hn ↦ ?_⟩
  cases n with
  | zero => omega
  | succ n => exact vanish ℤ n (h.vanish _ hn)


private theorem projection_zero (R : Type) [CommRing R] (n : ℕ) {F : Finset (ℕ × X)}
    {K : Set (PointStar X)} (hk : K ⊆ region F) {i : ℕ × X} (hi : i ∉ F)
    (y : SingularHomology R K (n + 1)) :
    singularHomologyMap R (retract i) (n + 1)
      (singularHomologyMap R ⟨Subtype.val, continuous_subtypeVal⟩ (n + 1) y) = 0 := by
  let a : C(K, ({i.2} : Set X)) := ContinuousMap.const _ ⟨i.2, rfl⟩
  let b : C(({i.2} : Set X), X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let c : C(K, PointStar X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have he : (retract i).comp c = b.comp a := by
    ext z
    change project i z.val = i.2
    have hz := hk z.property
    cases hz' : z.val with
    | hub => rfl
    | branch j x =>
      rw [hz'] at hz
      have hji : j ≠ i := fun h ↦ hi (h ▸ (mem_region F j x).mp hz)
      simp [project, hji]
  have ht : Subsingleton (SingularHomology R ({i.2} : Set X) (n + 1)) :=
    CWComplexes.contractible_singularHomology_subsingleton R (by omega)
  change singularHomologyMap R (retract i) _ (singularHomologyMap R c _ y) = 0
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, he,
    singularHomologyMap_comp, ConcreteCategory.comp_apply,
    ht.elim (singularHomologyMap R a (n + 1) y) 0, map_zero]

/-- Finitely generated homology of the star in a positive degree forces
vanishing in that degree for the original nonempty space. -/
theorem trivial_of_finite [Nonempty X] (R : Type) [CommRing R] (n : ℕ)
    (h : Module.Finite R (SingularHomology R (PointStar X) (n + 1))) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  classical
  obtain ⟨S, hs⟩ := h.fg_top
  choose K hk hl using fun x : SingularHomology R (PointStar X) (n + 1) ↦
    compact_support_singularHomology R _ x
  obtain ⟨F, hF⟩ := compact_region (⋃ x ∈ S, K x)
    (S.finite_toSet.isCompact_biUnion fun x _ ↦ hk x)
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  let g := (singularHomologyMap R (retract i) (n + 1)).hom
  have hh : (⊤ : Submodule R (SingularHomology R (PointStar X) (n + 1))) ≤ LinearMap.ker g := by
    rw [← hs]
    apply Submodule.span_le.mpr
    intro x hx
    obtain ⟨y, hy⟩ := hl x
    change g x = 0
    rw [← hy]
    have hK : K x ⊆ region F := fun t ht ↦ hF (mem_iUnion₂.mpr ⟨x, hx, ht⟩)
    exact projection_zero R n hK hi y
  have hi' : Surjective g := (CWComplexes.split_linear R _ _ (leftInverse i) (n + 1)).surjective
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  obtain ⟨y, rfl⟩ := hi' x
  exact LinearMap.mem_ker.mp (hh (show y ∈ ⊤ from trivial))

/-- Finite generation of total homology forces trivial first homology downstairs. -/
theorem trivial_of_fg [Nonempty X] (h : FinitelyGeneratedHomologySpace (PointStar X)) :
    TrivialFirstHomologySpace X := ⟨trivial_of_finite ℤ 0 (h.fg 1)⟩

/-- Finite generation of fundamental groups forces trivial first homology downstairs. -/
theorem trivial_of_fg_pi1 [Nonempty X] [PathPreconnectedSpace X]
    (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) : TrivialFirstHomologySpace X := by
  have := pathConnected (X := X)
  have := h.out hub
  exact ⟨trivial_of_finite ℤ 0 (moduleFinite_firstHomology_of_fg_pi1 (hub : PointStar X))⟩


/-- Trivial first homology passes to the star. -/
theorem trivialFirst [Nonempty X] [h : TrivialFirstHomologySpace X] :
    TrivialFirstHomologySpace (PointStar X) := ⟨vanish ℤ 0 h.out⟩

/-- On a path connected input, the star has bounded, finitely generated
integral homology precisely for acyclic inputs. -/
theorem fg_iff [Nonempty X] [PathPreconnectedSpace X] :
    FinitelyGeneratedHomologySpace (PointStar X) ↔ AcyclicSpace X := by
  refine ⟨fun h ↦ ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩, fun h ↦ ?_⟩
  · cases n with
    | zero => omega
    | succ n => exact trivial_of_finite ℤ n (h.fg _)
  · have := acyclic (X := X)
    exact CWComplexes.acyclic_finitelyGeneratedHomology

open CWComplexes in
/-- A rationally acyclic space has Euler characteristic one, cancelling
the Euler characteristic of a figure-eight in the sum. -/
theorem figureEight_sum {Z : Type} [TopologicalSpace Z] [h : RationallyAcyclicSpace Z] :
    EulerCharacteristicZeroSpace (Z ⊕ FigureEight) := by
  have := h.pathConnected
  have hf : ∀ n, Module.Finite ℚ (SingularHomology ℚ Z n) := by
    rintro (_ | n)
    · exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
    have := h.vanish (n + 1) (by omega)
    exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  have hg : ∀ n, Module.Finite ℚ (SingularHomology ℚ FigureEight n) := by
    rintro (_ | (_ | n))
    · exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
    · apply Module.finite_of_finrank_pos
      rw [Bouquet.finrank_singularHomology_rat_one_figureEight]
      decide
    have : Subsingleton (SingularHomology ℚ FigureEight (n + 2)) :=
      Bouquet.singularHomology_ge_two_subsingleton ℚ (by omega)
    exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  refine ⟨2, fun n hn ↦ (sub_sum_iff ℚ n).mpr
    ⟨h.vanish n (by omega), Bouquet.singularHomology_ge_two_subsingleton ℚ hn⟩,
    fun n ↦ (fg_sum_iff ℚ n).mpr ⟨hf n, hg n⟩, ?_⟩
  change chi (Z ⊕ FigureEight) 2 = 0
  rw [chi_sum 2 hf hg]
  unfold chi
  have := h.vanish 1 le_rfl
  have h1 : Module.finrank ℚ (SingularHomology ℚ Z 1) = 0 := Module.finrank_zero_of_subsingleton
  rw [Finset.sum_range_succ _ 1, Finset.sum_range_one, Finset.sum_range_succ _ 1,
    Finset.sum_range_one, (pathConnectedSingularHomologyZeroEquiv ℚ (X := Z)).finrank_eq,
    (pathConnectedSingularHomologyZeroEquiv ℚ (X := FigureEight)).finrank_eq,
    Bouquet.finrank_singularHomology_rat_one_figureEight,
    h1]
  norm_num

/-- The projective plane star plus a figure-eight has zero Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace (PointStar RealProjectivePlane ⊕ FigureEight) := by
  have := CWManifolds.realProjectivePlane_rationallyAcyclic
  have := rational (X := RealProjectivePlane)
  exact figureEight_sum

end PointStar

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ThreeColourHomotopy
section _Consolidated_004

/-!
# Arbitrarily small essential loops in the three-colour graph

Maps from locally path connected spaces see the incidence topology away from
the common limit. A projection at each vertex then detects a circuit in the
pseudocircle. The circuits give distinct characters with values in a finite
group and witness failure of semilocal simple connectedness at the common limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample

namespace ThreeColourGraph

open Space

private def strip (i : ℕ) : Set Space :=
  {x | match x with
    | limit => False
    | vertex k => k % 3 = i
    | edge _ _ => True}

private theorem strip_open (i : ℕ) : IsOpen (strip i) := by
  refine op.mpr ⟨fun _ b ↦ Eventually.of_forall fun _ ↦ trivial, fun j h ↦ ?_,
    fun _ _ _ ↦ trivial⟩
  rcases h with h | ⟨n, hn⟩
  · exact False.elim h
  change (3 * n + j.val) % 3 = i at hn
  exact Eventually.of_forall fun m ↦ (show (3 * m + j.val) % 3 = i from by omega)

private def label (i : ℕ) : Space → ℕ
  | limit => 0
  | vertex k => k
  | edge k b => if k % 3 = i then k else target k b

private theorem label_cont (i : ℕ) :
    ContinuousOn (CofiniteTopology.of ∘ label i) (strip i) := by
  rw [continuousOn_open_iff (strip_open i)]
  intro U hu
  refine op.mpr ⟨?_, ?_, ?_⟩
  · rintro ⟨x, -, hx⟩ b
    have hf := (CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).preimage
      CofiniteTopology.of.injective.injOn
    obtain ⟨N, hN⟩ := hf.bddAbove
    filter_upwards [eventually_gt_atTop N] with k hk
    refine ⟨trivial, ?_⟩
    by_contra hn
    have h := hN (a := label i (edge k b)) hn
    simp only [label, target] at h
    split at h <;> omega
  · rintro j (hl | ⟨n, hn, hx⟩)
    · exact False.elim hl.1
    have hf := (CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).preimage
      CofiniteTopology.of.injective.injOn
    obtain ⟨N, hN⟩ := hf.bddAbove
    filter_upwards [eventually_gt_atTop N] with m hm
    change (3 * n + j.val) % 3 = i at hn
    refine ⟨(show (3 * m + j.val) % 3 = i from by omega), ?_⟩
    by_contra hn
    have := hN (a := 3 * m + j.val) hn
    omega
  · rintro k b (⟨hk, hx⟩ | ⟨hk, hx⟩)
    · change k % 3 = i at hk
      exact ⟨trivial, by simpa [label, hk] using hx⟩
    change target k b % 3 = i at hk
    have h : k % 3 ≠ i := by unfold target at hk; omega
    exact ⟨trivial, by simpa [label, h] using hx⟩

private theorem edges_open : IsOpen (range (fun p : ℕ × Bool ↦ edge p.1 p.2)) := by
  refine op.mpr ⟨?_, ?_, ?_⟩ <;> simp

private theorem edges_cont :
    ContinuousOn (CofiniteTopology.of : Space → CofiniteTopology Space)
      (range (fun p : ℕ × Bool ↦ edge p.1 p.2)) := by
  rw [continuousOn_open_iff edges_open]
  intro U hu
  refine op.mpr ⟨?_, by simp, by simp⟩
  rintro ⟨x, -, hx⟩ b
  have hf := (CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).preimage
    (CofiniteTopology.of.injective.comp (show Injective (fun k ↦ edge k b) from
      fun _ _ h ↦ (edge.inj h).1)).injOn
  obtain ⟨N, hN⟩ := hf.bddAbove
  filter_upwards [eventually_gt_atTop N] with k hk
  exact ⟨⟨(k, b), rfl⟩, by_contra fun h ↦ hk.not_ge (hN (a := k) h)⟩

variable {Z : Type*} [TopologicalSpace Z] [LocallyPathConnectedSpace Z]

private theorem constant_local {Y : Type*} [TopologicalSpace Y]
    [TotallyPathDisconnectedSpace Y] {f : Z → Space} (hf : Continuous f)
    {z : Z} {S : Set Space} (ho : IsOpen S) (hz : f z ∈ S) {g : Space → Y}
    (hg : ContinuousOn g S) : ∀ᶠ w in 𝓝 z, g (f w) = g (f z) := by
  let W := f ⁻¹' S
  have hw : IsOpen W := ho.preimage hf
  filter_upwards [(hw.pathComponentIn z).mem_nhds (mem_pathComponentIn_self (show z ∈ W from hz))]
    with w h
  have hj : JoinedIn W z w := h
  exact (TotallyPathDisconnectedSpace.eq_of_joined _ _
    (hj.map (hg.comp hf.continuousOn fun _ h ↦ h)).joined).symm

/-- Away from the common limit, maps from locally path connected spaces
locally take values in the incidence star of the image point. -/
theorem local_star {f : Z → Space} (hf : Continuous f)
    {z : Z} (hz : f z ≠ limit) : ∀ᶠ w in 𝓝 z, f z ∈ down (f w) := by
  cases he : f z with
  | limit => exact (hz he).elim
  | edge k b =>
    have h := constant_local hf edges_open ⟨(k, b), he.symm⟩ edges_cont
    filter_upwards [h] with w hw
    rw [CofiniteTopology.of.injective hw, he]
    simp [down]
  | vertex k =>
    have hz' : f z ∈ strip (k % 3) := by rw [he]; rfl
    have h := constant_local hf (strip_open _) hz' (label_cont _)
    filter_upwards [h, hf.continuousAt.preimage_mem_nhds ((strip_open _).mem_nhds hz')] with w hw hm
    have hh := CofiniteTopology.of.injective hw
    simp only [he, label] at hh
    change f w ∈ strip (k % 3) at hm
    cases e : f w with
    | limit => exact False.elim (by rw [e] at hm; exact hm)
    | vertex l =>
      rw [e] at hh
      simp [down, show l = k from hh]
    | edge l b =>
      rw [e] at hh
      change (if l % 3 = k % 3 then l else target l b) = k at hh
      split at hh <;> simp [down, hh, eq_comm]

open Pseudocircle

/-- A pseudocircle projection centred at vertex k. Its two incoming
edges and the edge of length one use the first upper point. -/
def view (k : ℕ) : Space → Pseudocircle
  | limit => a₀
  | vertex j => if j = k then a₁ else a₀
  | edge j b =>
    if j = k then (if b then b₁ else b₀)
    else if target j b = k then b₀ else a₀

private theorem view_mono (k : ℕ) {x y : Space} (h : x ∈ down y) :
    view k x ≤ view k y := by
  cases y with
  | limit => exact le_of_eq (congrArg (view k) (show x = limit from h))
  | vertex j => exact le_of_eq (congrArg (view k) (show x = vertex j from h))
  | edge j b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at h
    rcases h with rfl | rfl | rfl
    · exact le_rfl
    all_goals
      simp only [view]
      split_ifs <;> first | exact le_rfl | decide

private theorem view_limit (k : ℕ) {U : Set Pseudocircle} (hu : a₀ ∈ U) :
    view k ⁻¹' U ∈ 𝓝 limit := by
  let F := ⋃ m ∈ Iic k, {vertex m, edge m false, edge m true}
  let D := ⋃ x ∈ F, down x
  have hf : F.Finite := (finite_Iic k).biUnion fun m _ ↦ by simp
  have ho : IsClosed D := hf.isClosed_biUnion fun _ _ ↦ closed _
  have hz : limit ∉ D := by simp [D, F, down]
  filter_upwards [ho.isOpen_compl.mem_nhds hz] with x hx
  apply show view k x = a₀ → x ∈ view k ⁻¹' U from fun h ↦ by simpa [h] using hu
  cases x with
  | limit => rfl
  | vertex j =>
    have hj : j ≠ k := by
      rintro rfl
      exact hx (mem_iUnion₂.mpr ⟨vertex j, by simp [F], by simp [down]⟩)
    simp [view, hj]
  | edge j b =>
    have hj : k < j := by
      by_contra! h
      exact hx (mem_iUnion₂.mpr ⟨edge j b, by cases b <;> simp [F, h], by simp [down]⟩)
    simp [view, hj.ne', show target j b ≠ k from by unfold target; omega]

/-- Pseudocircle projections are continuous after every map from a locally
path connected domain. -/
theorem view_cont (k : ℕ) {f : Z → Space} (hf : Continuous f) :
    Continuous (view k ∘ f) := by
  rw [continuous_iff_continuousAt]
  intro z
  rw [ContinuousAt, tendsto_def]
  intro U hu
  obtain ⟨V, hv, ho, hz⟩ := mem_nhds_iff.mp hu
  by_cases he : f z = limit
  · change view k (f z) ∈ V at hz
    rw [he] at hz
    have h := view_limit k (hv hz)
    rw [← he] at h
    exact hf.continuousAt.preimage_mem_nhds h
  filter_upwards [local_star hf he] with w hw
  exact hv (Pseudocircle.isOpen_iff.mp ho (view_mono k hw) hz)

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

private abbrev Q {Y : Type*} [TopologicalSpace Y] (x y : Y) := Path.Homotopic.Quotient x y

private def imagePath (k : ℕ) {x y : Space} (p : Path x y) :
    Path (view k x) (view k y) where
  toFun := view k ∘ p
  continuous_toFun := view_cont k p.continuous
  source' := by simp
  target' := by simp

private def imageClass (k : ℕ) {x y : Space} (p : Q x y) :
    Q (view k x) (view k y) := by
  refine Quotient.lift (fun q ↦ Path.Homotopic.Quotient.mk (imagePath k q)) ?_ p
  rintro q r ⟨H⟩
  apply Path.Homotopic.Quotient.eq.mpr
  exact ⟨{
    toFun := view k ∘ H
    continuous_toFun := view_cont k H.continuous
    map_zero_left := fun t ↦ congrArg (view k) (H.apply_zero t)
    map_one_left := fun t ↦ congrArg (view k) (H.apply_one t)
    prop' := fun s t ht ↦ congrArg (view k) (H.prop' s t ht)
  }⟩

open Path.Homotopic.Quotient

private theorem image_trans (k : ℕ) {x y z : Space} (p : Q x y) (q : Q y z) :
    imageClass k (p.trans q) = (imageClass k p).trans (imageClass k q) := by
  induction p using Path.Homotopic.Quotient.ind
  induction q using Path.Homotopic.Quotient.ind
  rename_i p q
  apply congrArg Path.Homotopic.Quotient.mk
  ext t
  change view k ((p.trans q) t) = ((imagePath k p).trans (imagePath k q)) t
  rw [Path.trans_apply, Path.trans_apply]
  split <;> rfl

private theorem image_symm (k : ℕ) {x y : Space} (p : Q x y) :
    imageClass k p.symm = (imageClass k p).symm := by
  induction p using Path.Homotopic.Quotient.ind
  rfl

private def imageGroup (k : ℕ) :
    FundamentalGroup Space limit →* FundamentalGroup Pseudocircle a₀ where
  toFun g := FundamentalGroup.fromPath (imageClass k g.toPath)
  map_one' := rfl
  map_mul' _ _ := congrArg FundamentalGroup.fromPath (image_trans k _ _)

private def jump {x y : Space} (h : x ∈ down y) : Path x y :=
  ((ThreeColourGraph.spec.mpr h).joinedIn (F := ({x, y} : Set Space))
    (by simp) (by simp)).symm.somePath

private theorem jump_mem {x y : Space} (h : x ∈ down y) {U : Set Space} (hx : x ∈ U)
    (hy : y ∈ U) (t : I) : jump h t ∈ U := by
  have hm := ((ThreeColourGraph.spec.mpr h).joinedIn (F := ({x, y} : Set Space))
    (by simp) (by simp)).symm.somePath_mem t
  exact (show ({x, y} : Set Space) ⊆ U from insert_subset hx (singleton_subset_iff.mpr hy)) hm

open AlexandrovLoops

private theorem image_jump (k : ℕ) {x y : Space} (h : x ∈ down y) :
    imageClass k (Path.Homotopic.Quotient.mk (jump h)) =
      step (Pseudocircle.spec (view_mono k h)) := by
  refine AlexandrovLoops.unique _ (imagePath k (jump h)) ?_
  intro t
  apply Pseudocircle.spec
  exact view_mono k (jump_mem h (U := {z | x ∈ down z})
    (by cases x <;> simp [down]) h t)

private def circuit : Q a₀ a₀ :=
  (((step (Pseudocircle.spec (show a₀ ≤ b₀ by decide))).trans
    (step (Pseudocircle.spec (show a₁ ≤ b₀ by decide))).symm).trans
      (step (Pseudocircle.spec (show a₁ ≤ b₁ by decide)))).trans
        (step (Pseudocircle.spec (show a₀ ≤ b₁ by decide))).symm

private theorem generator : Subgroup.zpowers (FundamentalGroup.fromPath circuit) = ⊤ := by
  let s (y : Pseudocircle) (_ : Nonempty (Q a₀ y)) := Pseudocircle.tree y
  apply AlexandrovLoops.generate s
  intro y z hy h
  have hz : y ≤ z := h.mem_open (Pseudocircle.isOpen_iff.mpr (IsUpperSet.Ici y)) self_mem_Ici
  rcases Pseudocircle.le_def.mp hz with rfl | hlow
  · unfold AlexandrovLoops.edge
    rw [AlexandrovLoops.step_self, trans_refl, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  cases y <;> cases z <;> simp [Pseudocircle.IsLow] at hlow
  · change FundamentalGroup.fromPath
      (((Path.Homotopic.Quotient.refl a₀).trans (step h)).trans (step h).symm) ∈ _
    rw [refl_trans, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  · change FundamentalGroup.fromPath
      (((Path.Homotopic.Quotient.refl a₀).trans (step h)).trans (step h).symm) ∈ _
    rw [refl_trans, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  · let q := step (Pseudocircle.spec (show a₀ ≤ b₀ by decide))
    change FundamentalGroup.fromPath (((q.trans (step h).symm).trans (step h)).trans q.symm) ∈ _
    rw [trans_assoc q, symm_trans, trans_refl, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  exact Subgroup.mem_zpowers _

private abbrev C₂ := Multiplicative (ZMod 2)

private theorem character : ∃ χ : FundamentalGroup Pseudocircle a₀ →* C₂,
    χ (FundamentalGroup.fromPath circuit) ≠ 1 := by
  let e := (Pseudocircle.fundamentalGroup a₀).some
  let χ := (AddMonoidHom.toMultiplicative (Int.castAddHom (ZMod 2))).comp e.toMonoidHom
  refine ⟨χ, fun h ↦ ?_⟩
  have hker : ⊤ ≤ χ.ker := generator ▸ (Subgroup.zpowers_le.mpr h)
  have he := hker (Subgroup.mem_top (e.symm (Multiplicative.ofAdd 1)))
  change χ (e.symm (Multiplicative.ofAdd 1)) = 1 at he
  simp [χ] at he

private theorem finite_characters {G : Type} [Group G] (h : Group.FG G) :
    Finite (G →* C₂) := by
  obtain ⟨A, hA, φ, hs⟩ := Group.fg_iff_exists_freeGroup_hom_surjective_finite.mp h
  refine Finite.of_injective (fun χ : G →* C₂ ↦ fun a ↦ χ (φ (FreeGroup.of a))) ?_
  intro χ ψ hχ
  have he : χ.comp φ = ψ.comp φ := FreeGroup.ext_hom _ _ (congrFun hχ)
  ext g
  obtain ⟨a, rfl⟩ := hs g
  exact DFunLike.congr_fun he a

private def leg (k m : ℕ) (b : Bool) (h : target k b = m) : Path (vertex k) (vertex m) :=
  (jump (show vertex k ∈ down (edge k b) by simp [down])).trans
    (jump (show vertex m ∈ down (edge k b) by simp [down, h])).symm

private def square (k : ℕ) : Path (vertex (k + 1)) (vertex (k + 1)) :=
  (((leg k (k + 1) false rfl).symm.trans (leg k (k + 4) true rfl)).trans
    (leg (k + 4) (k + 5) false rfl)).trans (leg (k + 1) (k + 5) true rfl).symm

private def tour {a b c d e f g i : Pseudocircle} (ha : b ⤳ a) (hb : b ⤳ c)
    (hc : d ⤳ c) (hd : d ⤳ e) (he : f ⤳ e) (hf : f ⤳ g) (hg : i ⤳ g) (hi : i ⤳ a) :
    Q a a :=
  (step ha).trans ((step hb).symm.trans ((step hc).trans ((step hd).symm.trans
    ((step he).trans ((step hf).symm.trans ((step hg).trans (step hi).symm))))))

private theorem tour_main {a b c d e f g i : Pseudocircle} (ha : b ⤳ a) (hb : b ⤳ c)
    (hc : d ⤳ c) (hd : d ⤳ e) (he : f ⤳ e) (hf : f ⤳ g) (hg : i ⤳ g) (hi : i ⤳ a)
    (ea : a = a₀) (eb : b = b₀) (ec : c = a₁) (ed : d = b₁) (ee : e = a₀)
    (ef : f = a₀) (eg : g = a₀) (ei : i = a₀) :
    tour ha hb hc hd he hf hg hi = circuit.cast ea ea := by
  subst a b c d e f g i
  simp [tour, circuit, AlexandrovLoops.step_self]

private theorem tour_zero {a b c d e f g i : Pseudocircle} (ha : b ⤳ a) (hb : b ⤳ c)
    (hc : d ⤳ c) (hd : d ⤳ e) (he : f ⤳ e) (hf : f ⤳ g) (hg : i ⤳ g) (hi : i ⤳ a)
    (ea : a = a₀) (eb : b = a₀) (ec : c = a₀) (ed : d = a₀) (ee : e = a₀)
    (ef : f = a₀) (eg : g = a₀) (ei : i = a₀) :
    tour ha hb hc hd he hf hg hi = Path.Homotopic.Quotient.refl a := by
  subst a b c d e f g i
  simp [tour, AlexandrovLoops.step_self]

private theorem square_image (k : ℕ) :
    imageClass k (Path.Homotopic.Quotient.mk (square k)) =
      circuit.cast (by simp [view]) (by simp [view]) := by
  simp only [square, leg, Path.trans_symm, Path.symm_symm, mk_trans, mk_symm, trans_assoc,
    image_trans, image_jump, image_symm]
  apply tour_main <;> simp [view, target] <;> omega

private theorem other_image (k j : ℕ) (h : k ≠ j) (h₁ : k ≠ j + 1)
    (h₄ : k ≠ j + 4) (h₅ : k ≠ j + 5) :
    imageClass k (Path.Homotopic.Quotient.mk (square j)) =
      Path.Homotopic.Quotient.refl (view k (vertex (j + 1))) := by
  simp only [square, leg, Path.trans_symm, Path.symm_symm, mk_trans, mk_symm, trans_assoc,
    image_trans, image_jump, image_symm]
  apply tour_zero <;>
    simp only [view, Bool.false_eq_true, ↓reduceIte, target, Bool.toNat_false, mul_zero,
      add_zero, ite_eq_right_iff, reduceCtorEq, imp_false, Bool.toNat_true, mul_one] <;>
    (try split_ifs) <;> first | rfl | omega

private def walk (k : ℕ) (x : ℝ) : Space :=
  if x = (⌊x⌋₊ : ℝ) then vertex (k + ⌊x⌋₊) else edge (k + ⌊x⌋₊) false

private theorem walk_cont (k : ℕ) : ContinuousOn (walk k) (Ici 0) := by
  intro x hx
  change 0 ≤ x at hx
  rw [ContinuousWithinAt, tendsto_def]
  intro U hu
  obtain ⟨V, hv, ho, hx'⟩ := mem_nhds_iff.mp hu
  let n := ⌊x⌋₊
  have hlow : (n : ℝ) ≤ x := Nat.floor_le hx
  have hhigh : x < (n : ℝ) + 1 := Nat.lt_floor_add_one _
  by_cases he : x = (n : ℝ)
  · have hm : vertex (k + n) ∈ V := by
      change walk k x ∈ V at hx'
      rw [walk, ite_eq_left he] at hx'
      exact hx'
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (Ioo_mem_nhds (show (n : ℝ) - 1 < x by linarith) hhigh)] with y hy hy'
    apply hv
    have hl : (⌊y⌋₊ : ℝ) ≤ y := Nat.floor_le hy
    have hh := Nat.lt_floor_add_one y
    have ha : ⌊y⌋₊ ≤ n := by
      have hh' : (⌊y⌋₊ : ℝ) < (n : ℝ) + 1 := hl.trans_lt hy'.2
      exact Nat.le_of_lt_succ (by exact_mod_cast hh')
    have hb : n ≤ ⌊y⌋₊ + 1 := by
      have hh' : (n : ℝ) < (⌊y⌋₊ : ℝ) + 1 + 1 := by linarith [hy'.1]
      exact Nat.le_of_lt_succ (by exact_mod_cast hh')
    unfold walk
    split
    next h =>
      have h1 : n < ⌊y⌋₊ + 1 := by
        have : (n : ℝ) < (⌊y⌋₊ : ℝ) + 1 := by linarith [hy'.1]
        exact_mod_cast this
      rwa [show ⌊y⌋₊ = n from by omega]
    apply (op.mp ho).2.2
    rcases Nat.eq_or_lt_of_le ha with h | h
    · exact .inl (h.symm ▸ hm)
    right
    rwa [show target (k + ⌊y⌋₊) false = k + n from by simp [target]; omega]
  have ht := lt_of_le_of_ne hlow (Ne.symm he)
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    (Ioo_mem_nhds ht hhigh)] with y hy hy'
  have hf : ⌊y⌋₊ = n := (Nat.floor_eq_iff hy).mpr ⟨hy'.1.le, hy'.2⟩
  apply hv
  change walk k x ∈ V at hx'
  rw [walk, ite_eq_right he] at hx'
  rw [walk, hf, ite_eq_right hy'.1.ne']
  exact hx'

private def arrival (k : ℕ) (t : I) : Space :=
  if t = 0 then limit else walk k ((t.val)⁻¹ - 1)

private theorem tail {U : Set Space} (ho : IsOpen U) (hu : limit ∈ U) :
    ∃ N, ∀ k ≥ N, vertex k ∈ U ∧ ∀ b, edge k b ∈ U := by
  obtain ⟨m₀,h₀⟩ := eventually_atTop.mp ((op.mp ho).2.1 0 (.inl hu))
  obtain ⟨m₁,h₁⟩ := eventually_atTop.mp ((op.mp ho).2.1 1 (.inl hu))
  obtain ⟨m₂,h₂⟩ := eventually_atTop.mp ((op.mp ho).2.1 2 (.inl hu))
  refine ⟨3 * (m₀ + m₁ + m₂), fun k hk ↦ ?_⟩
  have h : vertex k ∈ U := by
    rcases (show k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 by omega) with h|h|h
    · convert h₀ (k / 3) (by omega) using 2
      change k = 3 * (k / 3) + 0
      omega
    · convert h₁ (k / 3) (by omega) using 2
      change k = 3 * (k / 3) + 1
      omega
    convert h₂ (k / 3) (by omega) using 2
    change k = 3 * (k / 3) + 2
    omega
  exact ⟨h, fun b ↦ (op.mp ho).2.2 k b (.inl h)⟩

private theorem arrival_cont (k : ℕ) : Continuous (arrival k) := by
  rw [continuous_iff_continuousAt]
  intro t
  have hp (s : I) (hs : s ≠ 0) : 0 < s.val := by
    exact lt_of_le_of_ne s.property.1 (Ne.symm (fun he ↦ hs (Subtype.ext he)))
  by_cases ht : t = 0
  · subst t
    rw [ContinuousAt, tendsto_def]
    intro U hu
    obtain ⟨V, hv, ho, h⟩ := mem_nhds_iff.mp hu
    obtain ⟨N, hn⟩ := tail ho (by simpa [arrival] using h)
    have he : ∀ᶠ s : I in 𝓝 0, s.val < ((N : ℝ) + 1)⁻¹ :=
      continuous_subtypeVal.continuousAt.eventually
        (gt_mem_nhds (show ((0 : I) : ℝ) < ((N : ℝ) + 1)⁻¹ by
          simp only [Icc.coe_zero, inv_pos]; positivity))
    filter_upwards [he] with s hs
    apply hv
    rw [arrival]
    split
    · simpa [arrival] using h
    next hs' =>
      have h1 : (N : ℝ) + 1 < s.val⁻¹ :=
        (lt_inv_comm₀ (hp s hs') (by positivity)).mp hs
      have h2 : N ≤ ⌊s.val⁻¹ - 1⌋₊ := Nat.le_floor (by linarith)
      have hh := hn (k + ⌊s.val⁻¹ - 1⌋₊) (by omega)
      unfold walk
      split
      · exact hh.1
      exact hh.2 _
  have he : ∀ᶠ s in 𝓝 t, s ≠ 0 := isOpen_ne.mem_nhds ht
  have hm (s : I) (hs : s ≠ 0) : s.val⁻¹ - 1 ∈ Ici (0 : ℝ) :=
    sub_nonneg.mpr (one_le_inv₀ (hp s hs) |>.mpr s.property.2)
  have hc : ContinuousAt (fun s : I ↦ s.val⁻¹ - 1) t :=
    (continuous_subtypeVal.continuousAt.inv₀ (hp t ht).ne').sub continuousAt_const
  have hct : ContinuousAt (walk k ∘ fun s : I ↦ s.val⁻¹ - 1) t :=
    Tendsto.comp (walk_cont k _ (hm t ht)) (tendsto_nhdsWithin_iff.mpr ⟨hc, he.mono hm⟩)
  refine hct.congr_of_eventuallyEq ?_
  exact he.mono fun s hs ↦ by simp [arrival, hs]

private def approach (k : ℕ) : Path limit (vertex k) where
  toFun := arrival k
  continuous_toFun := arrival_cont k
  source' := by simp [arrival]
  target' := by simp [arrival, walk]

private def loop (k : ℕ) : Path limit limit :=
  ((approach (k + 1)).trans (square k)).trans (approach (k + 1)).symm

private theorem main_value (χ : FundamentalGroup Pseudocircle a₀ →* C₂)
    {a : Pseudocircle} (h : a = a₀) (r : Q a₀ a) :
    χ (FundamentalGroup.fromPath ((r.trans (circuit.cast h h)).trans r.symm)) =
      χ (FundamentalGroup.fromPath circuit) := by
  subst a
  let g := FundamentalGroup.fromPath r
  change χ (g⁻¹ * (FundamentalGroup.fromPath circuit * g)) = _
  rw [map_mul, map_mul, map_inv]
  simp [mul_comm]

private def elem (k : ℕ) : FundamentalGroup Space limit :=
  FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (loop k))

private theorem loop_value (χ : FundamentalGroup Pseudocircle a₀ →* C₂)
    (k : ℕ) : χ (imageGroup k (elem k)) = χ (FundamentalGroup.fromPath circuit) := by
  change χ (FundamentalGroup.fromPath (imageClass k (Path.Homotopic.Quotient.mk (loop k)))) = _
  rw [loop, mk_trans, mk_trans, mk_symm, image_trans, image_trans, image_symm, square_image]
  exact main_value χ _ _

private theorem other_value (k j : ℕ) (h : k ≠ j) (h₁ : k ≠ j + 1) (h₄ : k ≠ j + 4)
    (h₅ : k ≠ j + 5) : imageGroup k (elem j) = 1 := by
  change FundamentalGroup.fromPath (imageClass k (Path.Homotopic.Quotient.mk (loop j))) = _
  rw [loop, mk_trans, mk_trans, mk_symm, image_trans, image_trans, image_symm,
    other_image k j h h₁ h₄ h₅, trans_refl, trans_symm]
  rfl

/-- The graph has infinitely many distinct characters on the fundamental
group at the common limit with values in a cyclic group of order two. -/
theorem characters : Infinite (FundamentalGroup Space limit →* Multiplicative (ZMod 2)) := by
  obtain ⟨χ, hχ⟩ := character
  apply Infinite.of_injective (fun n : ℕ ↦ χ.comp (imageGroup (6 * n)))
  intro n m h
  by_contra he
  have hv := DFunLike.congr_fun h (elem (6 * n))
  simp only [MonoidHom.comp_apply, loop_value,
    other_value (6 * m) (6 * n) (by omega) (by omega) (by omega) (by omega), map_one] at hv
  exact hχ hv

/-- The fundamental group at the common limit is not finitely generated. -/
theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have := characters
  have := finite_characters (h.out limit)
  exact _root_.not_finite (FundamentalGroup Space limit →* C₂)

private theorem jump_subset {x y : Space} {h : x ∈ down y} {U : Set Space} (hx : x ∈ U)
    (hy : y ∈ U) : range (jump h) ⊆ U :=
  range_subset_iff.mpr (jump_mem h hx hy)

private theorem leg_subset {N k m : ℕ} {b : Bool} {h : target k b = m} {U : Set Space}
    (ht : ∀ n ≥ N, vertex n ∈ U ∧ ∀ b, edge n b ∈ U) (hk : N ≤ k) (hm : N ≤ m) :
    range (leg k m b h) ⊆ U := by
  rw [leg, Path.trans_range, Path.symm_range]
  exact union_subset (jump_subset (ht k hk).1 ((ht k hk).2 b))
    (jump_subset (ht m hm).1 ((ht k hk).2 b))

private theorem loop_small {U : Set Space} (hu : U ∈ 𝓝 limit) :
    ∃ k, ∀ t, loop k t ∈ U := by
  obtain ⟨V, hv, ho, hw⟩ := mem_nhds_iff.mp hu
  obtain ⟨k, hk⟩ := tail ho hw
  have ha : range (approach (k + 1)) ⊆ V := by
    apply range_subset_iff.mpr
    intro t
    change arrival (k + 1) t ∈ V
    rw [arrival]
    split
    · exact hw
    unfold walk
    split
    · exact (hk _ (by omega)).1
    exact (hk _ (by omega)).2 _
  have hs : range (square k) ⊆ V := by
    simp only [square, Path.trans_range, Path.symm_range, union_subset_iff]
    exact ⟨⟨⟨leg_subset hk le_rfl (by omega), leg_subset hk le_rfl (by omega)⟩,
      leg_subset hk (by omega) (by omega)⟩, leg_subset hk (by omega) (by omega)⟩
  refine ⟨k, range_subset_iff.mp (Subset.trans ?_ hv)⟩
  rw [loop, Path.trans_range, Path.trans_range, Path.symm_range]
  exact union_subset (union_subset ha hs) ha

/-- Every neighbourhood of the common limit contains an essential based loop. -/
theorem not_semiSimple : ¬ LocalHomotopy.SemiSimple Space := by
  intro h
  obtain ⟨U, hu, hc⟩ := h limit
  obtain ⟨k, hk⟩ := loop_small hu
  have he : elem k = 1 := congrArg FundamentalGroup.fromPath
    (Path.Homotopic.Quotient.eq.mpr (hc (loop k) hk))
  obtain ⟨χ, hχ⟩ := character
  exact hχ ((loop_value χ k).symm.trans (by rw [he, map_one, map_one]))

end ThreeColourGraph

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.TwoPoleExtension
section _Consolidated_005

/-!
# The two-pole extension

Two open extensions of a space glued along the original space form a
cover by two contractible open sets. The Mayer–Vietoris sequence shifts
positive homology up by one degree. Applied twice to the cofinite naturals
this gives a simply connected space with infinitely generated second homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The union of two open extensions with their original subspaces identified. -/
inductive TwoPoleExtension (X : Type*)
  /-- An original point. -/
  | base (x : X)
  /-- One of the two new points. -/
  | pole (b : Bool)

namespace TwoPoleExtension

variable {X Y : Type*}

instance : Nonempty (TwoPoleExtension X) := ⟨pole true⟩

instance : Nontrivial (TwoPoleExtension X) := ⟨pole true, pole false, by simp⟩

instance [Countable X] : Countable (TwoPoleExtension X) := by
  apply Function.Surjective.countable (f := Sum.elim base pole)
  rintro (x | b)
  · exact ⟨.inl x, rfl⟩
  exact ⟨.inr b, rfl⟩

instance [Infinite X] : Infinite (TwoPoleExtension X) :=
  Infinite.of_injective base (fun _ _ h ↦ base.inj h)

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (TwoPoleExtension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ b, pole b ∈ U → ∀ x, base x ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hu hv :=
    ⟨hu.1.inter hv.1, fun b hb x ↦ ⟨hu.2 b hb.1 x, hv.2 b hb.2 x⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs _ hU).1
    rintro b ⟨U, hU, hb⟩ x
    exact ⟨U, hU, (hs _ hU).2 b hb x⟩

/-- The original space embeds as an open subspace. -/
theorem openEmbedding : IsOpenEmbedding (base : X → TwoPoleExtension X) := by
  have hi : Function.Injective (base : X → TwoPoleExtension X) := fun _ _ h ↦ base.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi
    fun U hU ↦ ⟨?_, by simp⟩
  rwa [preimage_image_eq _ hi]

private def extend (f : X → Y) : TwoPoleExtension X → TwoPoleExtension Y
  | base x => base (f x)
  | pole b => pole b

private theorem continuous_extend (f : C(X, Y)) : Continuous (extend f) :=
  continuous_def.mpr fun _ hu ↦
    ⟨hu.1.preimage f.continuous, fun b hb x ↦ hu.2 b hb (f x)⟩

/-- A homeomorphism extends by matching the two poles. -/
def congr (e : X ≃ₜ Y) : TwoPoleExtension X ≃ₜ TwoPoleExtension Y where
  toFun := extend e
  invFun := extend e.symm
  left_inv := by rintro (x | b) <;> simp [extend]
  right_inv := by rintro (y | b) <;> simp [extend]
  continuous_toFun := continuous_extend e.toContinuousMap
  continuous_invFun := continuous_extend e.symm.toContinuousMap

private def patch (X : Type*) (b : Bool) : Set (TwoPoleExtension X) := {pole (!b)}ᶜ

private theorem open_patch (b : Bool) : IsOpen (patch X b) := by
  refine ⟨?_, by simp [patch]⟩
  have he : base ⁻¹' patch X b = univ := by ext; simp [patch]
  rw [he]
  exact isOpen_univ

omit [TopologicalSpace X] in
private theorem cover : patch X false ∪ patch X true = univ := by
  ext x
  cases x with
  | pole b => cases b <;> simp [patch]
  | base => simp [patch]

omit [TopologicalSpace X] in
private theorem overlap : patch X false ∩ patch X true = range base := by
  ext x
  cases x with
  | pole b => cases b <;> simp [patch]
  | base => simp [patch]

private theorem contractible_patch (b : Bool) : ContractibleSpace (patch X b) := by
  let p : patch X b := ⟨pole b, by cases b <;> simp [patch]⟩
  refine SpecializationContractions.contractible_of_extremum p (.inl fun x ↦ ?_)
  apply (subtype_specializes_iff _ _).mpr
  rcases x with ⟨x | c, hx⟩
  · exact specializes_iff_forall_open.mpr fun U hU hp ↦ hU.2 b hp x
  have : c = b := by cases c <;> cases b <;> simp_all [patch]
  subst c
  exact specializes_rfl

/-- The two poles can be joined through any point of the nonempty original space. -/
theorem pathConnected [Nonempty X] : PathPreconnectedSpace (TwoPoleExtension X) := by
  have hp (b) : IsPathConnected (patch X b) := by
    have := contractible_patch (X := X) b
    exact isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  have hn : (patch X false ∩ patch X true).Nonempty := by
    rw [overlap]
    exact range_nonempty _
  have : PathConnectedSpace (TwoPoleExtension X) :=
    pathConnectedSpace_iff_univ.mpr ((cover (X := X)) ▸ (hp false).union (hp true) hn)
  exact inferInstance

/-- A path connected nonempty original space gives a simply connected extension. -/
theorem simplyConnected [Nonempty X] [PathPreconnectedSpace X] :
    SimplyConnectedSpace (TwoPoleExtension X) := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have : PathConnectedSpace (patch X false ∩ patch X true : Set _) := by
    rw [overlap]
    exact isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_range openEmbedding.continuous)
  have := contractible_patch (X := X) false
  have := contractible_patch (X := X) true
  have : SimplyConnectedSpace (patch X false) := SimplyConnectedSpace.ofContractible _
  have : SimplyConnectedSpace (patch X true) := SimplyConnectedSpace.ofContractible _
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_patch false) (open_patch true) cover

/-- Mayer–Vietoris shifts all positive singular homology up one degree. -/
theorem shifted (R : Type) [CommRing R] (X : Type*) [TopologicalSpace X]
    (n : ℕ) (hn : 1 ≤ n) :
    Nonempty (SingularHomology R (TwoPoleExtension X) (n + 1) ≃ₗ[R] SingularHomology R X n) := by
  have := contractible_patch (X := X) false
  have := contractible_patch (X := X) true
  let e := mayerVietorisIsoOfContractibleCover R (open_patch (X := X) false) (open_patch true)
    cover hn
  have he : Nonempty ((patch X false ∩ patch X true : Set _) ≃ₜ X) := by
    rw [overlap]
    exact ⟨openEmbedding.isEmbedding.toHomeomorph.symm⟩
  exact ⟨e.trans (homotopyEquivSingularHomologyEquiv R he.some.toHomotopyEquiv n)⟩

/-- Every open cover admits a subcover of at most two members, one per pole. -/
theorem pair_subcover {ι : Type*} (U : ι → Set (TwoPoleExtension X))
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ i j, U i ∪ U j = univ := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (pole true) : pole true ∈ ⋃ i, U i)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (pole false) : pole false ∈ ⋃ i, U i)
  refine ⟨i, j, eq_univ_of_forall ?_⟩
  rintro (x | _ | _)
  · exact Or.inl ((ho i).2 true hi x)
  · exact Or.inr hj
  exact Or.inl hi

/-- The two poles force compactness, irrespective of the original space. -/
theorem compact : CompactSpace (TwoPoleExtension X) := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨i, j, h⟩ := pair_subcover U ho (eq_univ_of_univ_subset hc)
  exact ⟨{i, j}, by simp [h]⟩

/-- The covering dimension is always at most one. -/
theorem dimension : DimAtMostOneSpace (TwoPoleExtension X) := by
  classical
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨i, j, h⟩ := pair_subcover U ho hc
  let V (k : Fin m) := if k = i ∨ k = j then U k else ∅
  refine ⟨V, fun k ↦ ?_, fun k ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold V
    split <;> [exact ho k; exact isOpen_empty]
  · unfold V
    split <;> simp
  · rcases (h.symm ▸ mem_univ x : x ∈ U i ∪ U j) with hi | hj
    · exact mem_iUnion.mpr ⟨i, by simpa [V] using hi⟩
    exact mem_iUnion.mpr ⟨j, by simpa [V] using hj⟩
  have hs : {k | x ∈ V k} ⊆ {i, j} := by
    intro k hk
    by_contra hn
    exact (show x ∉ V k from by simp [V, show ¬(k = i ∨ k = j) from hn]) hk
  apply (ncard_le_ncard hs).trans
  by_cases he : i = j
  · simp [he]
  rw [ncard_pair he]

/-- Torsion in integral homology persists when the poles are adjoined. -/
theorem torsionFree (h : TorsionFreeHomologySpace (TwoPoleExtension X)) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquivFinsupp ℤ X
    apply e.injective
    have hm : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) hm
  | succ n =>
    let e := (shifted ℤ X (n + 1) (by omega)).some.symm
    apply e.injective
    rw [map_zero]
    exact h.out _ _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- Adding another pair of poles to the cofinite suspension gives infinitely
generated second homology. -/
theorem not_moduleFinite :
    ¬Module.Finite ℤ (SingularHomology ℤ (TwoPoleExtension CofiniteSuspension.Space) 2) := by
  intro h
  exact CofiniteSuspension.not_moduleFinite
    (Module.Finite.equiv (shifted ℤ CofiniteSuspension.Space 1 le_rfl).some)

/-- The extension of the cofinite suspension has infinitely generated homology. -/
theorem not_fg :
    ¬FinitelyGeneratedHomologySpace (TwoPoleExtension CofiniteSuspension.Space) :=
  fun h ↦ not_moduleFinite (h.fg 2)

end TopologyByExample.TwoPoleExtension

end

end _Consolidated_005
