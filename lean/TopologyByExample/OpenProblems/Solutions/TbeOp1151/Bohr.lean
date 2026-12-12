/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Group.Shrink
public import Mathlib.Logic.Small.Basic
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Instances.Shrink
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Existence of the Bohr compactification in the original universe

For Wu's question about Bohr compactifications, the compact groups and the domain
must all belong to the same universe. The diagonal map into the product of all
compact Hausdorff targets initially gives a larger group. Its image closure embeds
as a set into the filters on the domain, so it has a copy in the required universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set Filter Topology

/-- A point of the target is determined by the pullback of its neighborhood filter.
Density makes the pullback nontrivial, and its image has a unique limit. -/
private lemma small_of_dense {H : Type} {X : Type*} [TopologicalSpace X] [T2Space X]
    {f : H → X} (hf : DenseRange f) : Small.{0} X := by
  apply small_of_injective (f := fun x ↦ comap f (𝓝 x))
  intro x y he
  change comap f (𝓝 x) = comap f (𝓝 y) at he
  have : (comap f (𝓝 x)).NeBot := by
    rw [← map_neBot_iff f, map_comap]
    exact hf.nhdsWithin_neBot x
  exact tendsto_nhds_unique (f := f) (l := comap f (𝓝 x)) tendsto_comap
    (by rw [he]; exact tendsto_comap)

/-- Restrict a homomorphism to its image closure and take a copy in the domain universe.
The map back into the original target lets us retain all the coordinate projections. -/
private lemma small_image_closure {H : Type} [Group H] [TopologicalSpace H]
    {A : Type*} [Group A] [TopologicalSpace A] [IsTopologicalGroup A] [T2Space A]
    [CompactSpace A] (d : H →* A) (hd : Continuous d) :
    ∃ (B : Type) (_ : Group B) (_ : TopologicalSpace B) (j : H →* B) (i : B →* A),
      IsTopologicalGroup B ∧ T2Space B ∧ CompactSpace B ∧ Continuous j ∧ DenseRange j ∧
        Continuous i ∧ ∀ h, i (j h) = d h := by
  let C := d.range.topologicalClosure
  have : CompactSpace C :=
    isCompact_iff_compactSpace.mp d.range.isClosed_topologicalClosure.isCompact
  let g := d.codRestrict C (fun h ↦ d.range.le_topologicalClosure ⟨h, rfl⟩)
  have hg : Continuous g := hd.subtype_mk _
  have hgd : DenseRange g := by
    intro x
    rw [closure_subtype, ← Set.range_comp]
    exact x.property
  have : Small.{0} C := small_of_dense hgd
  let e := Shrink.homeomorph.{0} C
  let m : Shrink.{0} C ≃* C := Shrink.mulEquiv
  let j := m.symm.toMonoidHom.comp g
  let i := C.subtype.comp m.toMonoidHom
  refine ⟨Shrink.{0} C, inferInstance, inferInstance, j, i, ?_, e.t2Space,
    e.compactSpace, e.continuous.comp hg, ?_, ?_, ?_⟩
  · exact IsInducing.isTopologicalGroup m e.symm.isInducing
  · exact e.surjective.denseRange.comp hgd e.continuous
  · exact continuous_subtypeVal.comp e.symm.continuous
  · intro h
    change (m (m.symm (g h))).val = d h
    rw [m.apply_symm_apply]
    rfl

/-- One factor of the product, including a chosen continuous homomorphism to it. -/
private structure Coordinate (H : Type) [Group H] [TopologicalSpace H] where
  K : Type
  [group : Group K]
  [topology : TopologicalSpace K]
  [topGroup : IsTopologicalGroup K]
  [hausdorff : T2Space K]
  [compact : CompactSpace K]
  hom : H →* K
  continuous : Continuous hom

attribute [local instance] Coordinate.group Coordinate.topology Coordinate.topGroup
  Coordinate.hausdorff Coordinate.compact

/-- Every topological group in `Type` has a Bohr compactification in `Type`, universal
for continuous homomorphisms into compact Hausdorff groups in this universe. -/
theorem exists_bohr (H : Type) [Group H] [TopologicalSpace H] :
    ∃ (B : Type) (_ : Group B) (_ : TopologicalSpace B) (j : H →* B),
      IsTopologicalGroup B ∧ T2Space B ∧ CompactSpace B ∧ Continuous j ∧ Dense (range j) ∧
        (∀ (K : Type) [Group K] [TopologicalSpace K] (f : H →* K),
          IsTopologicalGroup K → T2Space K → CompactSpace K → Continuous f →
          ∃! F : B →* K, Continuous F ∧ ∀ h : H, F (j h) = f h) := by
  let d : H →* ((c : Coordinate H) → c.K) := MonoidHom.pi fun c ↦ c.hom
  have hd : Continuous d := continuous_pi fun c ↦ c.continuous
  obtain ⟨B, _, _, j, i, hB, hT, hC, hj, hjd, hi, he⟩ := small_image_closure d hd
  refine ⟨B, inferInstance, inferInstance, j, hB, hT, hC, hj, hjd, ?_⟩
  intro K _ _ f hK hT' hC' hf
  let c : Coordinate H := { K := K, hom := f, continuous := hf }
  let F : B →* K := (Pi.evalMonoidHom (fun u : Coordinate H ↦ u.K) c).comp i
  have hF : Continuous F := (continuous_apply c).comp hi
  have hext : ∀ h : H, F (j h) = f h := fun h ↦ congrFun (he h) c
  refine ⟨F, ⟨hF, hext⟩, ?_⟩
  rintro F' ⟨hF', hext'⟩
  exact DFunLike.coe_injective (hjd.equalizer hF' hF
    (funext fun h ↦ (hext' h).trans (hext h).symm))

end TopologyByExample.OpenProblems.Solutions.TbeOp1151
