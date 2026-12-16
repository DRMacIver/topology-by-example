/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart01

/-!
# Generic and focal points

In the specialization preorder a generic point is a greatest element and a focal
point is a least element. Either one gives a contraction with a single jump.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- Some point specializes to every point. -/
class HasGenericPoint (X : Type*) [TopologicalSpace X] : Prop where
  /-- A generic point. -/
  out : ∃ p : X, ∀ x : X, p ⤳ x

/-- Every point specializes to one common point. -/
class HasFocalPoint (X : Type*) [TopologicalSpace X] : Prop where
  /-- A focal point. -/
  out : ∃ p : X, ∀ x : X, x ⤳ p

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Quasi-sobriety passes through homeomorphisms. -/
theorem Homeomorph.quasiSober_iff (e : X ≃ₜ Y) : QuasiSober X ↔ QuasiSober Y :=
  ⟨fun _ ↦ e.symm.isClosedEmbedding.quasiSober, fun _ ↦ e.isClosedEmbedding.quasiSober⟩

/-- Quasi-sobriety and the T₀ axiom together give sobriety. -/
theorem sober_of_quasiSober [QuasiSober X] [T0Space X] : SoberSpace X where
  toQuasiSober := inferInstance
  toT0Space := inferInstance

/-- A finite open set meeting an irreducible closed set gives a finite closed cover
by the point closures in their intersection and the complement of the open set. -/
theorem LocallyFiniteSpace.quasiSober [h : LocallyFiniteSpace X] : QuasiSober X := by
  classical
  constructor
  intro F hi hc
  obtain ⟨x, hx⟩ := hi.nonempty
  obtain ⟨s, hs, hf⟩ := h.out x
  obtain ⟨U, hUs, ho, hxu⟩ := mem_nhds_iff.mp hs
  let C : Set (Set X) := insert Uᶜ ((fun y : X ↦ closure {y}) '' (F ∩ U))
  have hfc : C.Finite :=
    ((hf.subset (inter_subset_right.trans hUs)).image _).insert _
  have closed : ∀ z ∈ C, IsClosed z := by
    rintro _ (rfl | ⟨y, _, rfl⟩)
    · exact ho.isClosed_compl
    · exact isClosed_closure
  have cover : F ⊆ ⋃₀ C := by
    intro y hy
    by_cases hyu : y ∈ U
    · exact mem_sUnion.mpr ⟨closure {y}, .inr ⟨y, ⟨hy, hyu⟩, rfl⟩, subset_closure rfl⟩
    · exact mem_sUnion.mpr ⟨Uᶜ, .inl rfl, hyu⟩
  obtain ⟨z, hz, hFz⟩ := isIrreducible_iff_sUnion_isClosed.mp hi hfc.toFinset
    (by simpa only [Finite.mem_toFinset] using closed)
    (by simpa only [Finite.coe_toFinset] using cover)
  rw [Finite.mem_toFinset] at hz
  rcases hz with rfl | ⟨y, hy, rfl⟩
  · exact (hFz hx hxu).elim
  · exact ⟨y, isGenericPoint_def.mpr
      (Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hy.1) hc) hFz)⟩

/-- A space covered by Hausdorff open subspaces is quasi-sober. -/
theorem LocallyHausdorffSpace.quasiSober [h : LocallyHausdorffSpace X] : QuasiSober X := by
  let S := {U : Set X | IsOpen U ∧ T2Space U}
  have : ∀ U : S, QuasiSober U := by
    intro U
    have := U.property.2
    infer_instance
  refine quasiSober_of_open_cover S (fun U ↦ U.property.1) (eq_univ_of_forall fun x ↦ ?_)
  obtain ⟨s, hs, ht⟩ := h.out x
  obtain ⟨U, hUs, ho, hxu⟩ := mem_nhds_iff.mp hs
  exact mem_sUnion.mpr ⟨U, ⟨ho, (IsEmbedding.inclusion hUs).t2Space⟩, hxu⟩

namespace HasGenericPoint

/-- The generic points are precisely those whose singletons are dense. -/
theorem iff_dense : HasGenericPoint X ↔ ∃ p : X, Dense ({p} : Set X) := by
  constructor
  · rintro ⟨p, hp⟩
    exact ⟨p, fun x ↦ specializes_iff_mem_closure.mp (hp x)⟩
  · rintro ⟨p, hp⟩
    exact ⟨p, fun x ↦ specializes_iff_mem_closure.mpr (hp x)⟩

/-- A continuous surjection sends a generic point to a generic point. -/
theorem map {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    [h : HasGenericPoint X] : HasGenericPoint Y := by
  obtain ⟨p, hp⟩ := h.out
  exact ⟨f p, hs.forall.mpr fun x ↦ (hp x).map hf⟩

/-- Products have generic points exactly when both factors do. -/
theorem prod_iff : HasGenericPoint (X × Y) ↔ HasGenericPoint X ∧ HasGenericPoint Y := by
  constructor
  · rintro ⟨⟨p, q⟩, h⟩
    exact ⟨⟨p, fun x ↦ (h (x, q)).map continuous_fst⟩,
      ⟨q, fun y ↦ (h (p, y)).map continuous_snd⟩⟩
  · rintro ⟨⟨p, hp⟩, ⟨q, hq⟩⟩
    exact ⟨(p, q), fun z ↦ (hp z.1).prod (hq z.2)⟩

/-- Every space with a generic point is separable. -/
theorem separable [h : HasGenericPoint X] : SeparableSpace X := by
  obtain ⟨p, hp⟩ := iff_dense.mp h
  exact ⟨{p}, countable_singleton p, hp⟩

/-- Every space with a generic point is hyperconnected. -/
theorem hyperconnected [h : HasGenericPoint X] : PreirreducibleSpace X :=
  preirreducibleSpace_of_forall_specializes _ h.out.choose_spec

/-- An isolated point in a hyperconnected space is generic. -/
theorem of_isolated [PreirreducibleSpace X] [h : HasIsolatedPoint X] : HasGenericPoint X := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  exact ⟨x, specializes_of_preirreducibleSpace_of_isOpen_singleton hx⟩

/-- Quasi-sobriety produces a generic point of the whole irreducible space. -/
theorem of_quasi_sober [QuasiSober X] [PreirreducibleSpace X] [Nonempty X] : HasGenericPoint X := by
  have : IrreducibleSpace X := ⟨inferInstance⟩
  exact ⟨genericPoint X, genericPoint_specializes⟩

/-- In an R₀ space a generic point is indistinguishable from every other point. -/
theorem indiscrete [h : HasGenericPoint X] [R0Space X] : IndiscreteTopology X := by
  obtain ⟨p, hp⟩ := h.out
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr
      ⟨(hp x).symm.trans (hp y), (hp y).symm.trans (hp x)⟩

/-- Open sets containing a generic point are path connected. -/
theorem locally_path_connected [h : HasGenericPoint X] : LocallyPathConnectedSpace X :=
  locallyPathConnectedSpace_of_forall_specializes _ h.out.choose_spec

/-- At every positive time move all points to a generic point. -/
theorem contractible [h : HasGenericPoint X] : ContractibleSpace X := by
  classical
  obtain ⟨p, hp⟩ := h.out
  let S : Set (I × X) := Prod.fst ⁻¹' ({0} : Set I)
  have hc : IsClosed S := isClosed_singleton.preimage continuous_fst
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨p, ⟨{
    toFun := S.piecewise Prod.snd (fun _ ↦ p)
    continuous_toFun := hc.continuous_piecewise_of_specializes continuous_snd
      continuous_const (fun z ↦ hp z.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise] }⟩⟩

/-- Homogeneity carries the generic point to any point. -/
theorem indiscrete_of_homogeneous [h : HasGenericPoint X] [HomogeneousSpace X] :
    IndiscreteTopology X := by
  obtain ⟨p, hp⟩ := h.out
  have hs (x y : X) : x ⤳ y := by
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out p x
    simpa only [e.apply_symm_apply] using (hp (e.symm y)).map e.continuous
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr ⟨hs x y, hs y x⟩

end HasGenericPoint

namespace HasFocalPoint

/-- A focal point has only the entire space as a neighbourhood. -/
theorem iff_unique_nhds : HasFocalPoint X ↔ ∃ p : X, ∀ U ∈ 𝓝 p, U = univ := by
  constructor
  · rintro ⟨p, hp⟩
    exact ⟨p, fun _ h ↦ eq_univ_of_forall fun x ↦ mem_of_mem_nhds ((hp x).nhds_le_nhds h)⟩
  · rintro ⟨p, hp⟩
    refine ⟨p, fun x ↦ specializes_iff_mem_closure.mpr (mem_closure_iff_nhds.mpr ?_)⟩
    intro U hU
    rw [hp U hU]
    exact ⟨x, mem_univ _, rfl⟩

/-- A continuous surjection sends a focal point to a focal point. -/
theorem map {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    [h : HasFocalPoint X] : HasFocalPoint Y := by
  obtain ⟨p, hp⟩ := h.out
  exact ⟨f p, hs.forall.mpr fun x ↦ (hp x).map hf⟩

/-- Products have focal points exactly when both factors do. -/
theorem prod_iff : HasFocalPoint (X × Y) ↔ HasFocalPoint X ∧ HasFocalPoint Y := by
  constructor
  · rintro ⟨⟨p, q⟩, h⟩
    exact ⟨⟨p, fun x ↦ (h (x, q)).map continuous_fst⟩,
      ⟨q, fun y ↦ (h (p, y)).map continuous_snd⟩⟩
  · rintro ⟨⟨p, hp⟩, ⟨q, hq⟩⟩
    exact ⟨(p, q), fun z ↦ (hp z.1).prod (hq z.2)⟩

/-- A set of an open cover containing a focal point already covers the space. -/
theorem compact [h : HasFocalPoint X] : CompactSpace X := by
  classical
  obtain ⟨p, hp⟩ := iff_unique_nhds.mp h
  constructor
  rw [isCompact_iff_finite_subcover]
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ p))
  exact ⟨{i}, fun x _ ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, (hp _ ((ho i).mem_nhds hi)).symm ▸ mem_univ x⟩⟩

/-- Every point closure contains the focal point. -/
theorem ultraconnected [h : HasFocalPoint X] : UltraconnectedSpace X := by
  obtain ⟨p, hp⟩ := h.out
  exact ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ⟨p, hp x, hp y⟩

/-- Nonempty compact ultraconnected spaces have a focal point. -/
theorem of_compact [CompactSpace X] [UltraconnectedSpace X] [Nonempty X] : HasFocalPoint X :=
  ⟨exists_forall_specializes_of_compactSpace_of_ultraconnectedSpace⟩

/-- At the final time move all points to a focal point. -/
theorem contractible [h : HasFocalPoint X] : ContractibleSpace X := by
  classical
  obtain ⟨p, hp⟩ := h.out
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hc : IsClosed S := isClosed_singleton.preimage continuous_fst
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨p, ⟨{
    toFun := S.piecewise (fun _ ↦ p) Prod.snd
    continuous_toFun := hc.continuous_piecewise_of_specializes continuous_const
      continuous_snd (fun z ↦ hp z.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise] }⟩⟩

/-- Homogeneity carries the focal point to any point. -/
theorem indiscrete_of_homogeneous [h : HasFocalPoint X] [HomogeneousSpace X] :
    IndiscreteTopology X := by
  obtain ⟨p, hp⟩ := h.out
  have hs (x y : X) : x ⤳ y := by
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out p y
    simpa only [e.apply_symm_apply] using (hp (e.symm x)).map e.continuous
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr ⟨hs x y, hs y x⟩

end HasFocalPoint

/-- Homeomorphisms preserve the existence of generic points. -/
theorem Homeomorph.hasGenericPoint_iff (e : X ≃ₜ Y) : HasGenericPoint X ↔ HasGenericPoint Y :=
  ⟨fun _ ↦ HasGenericPoint.map e.continuous e.surjective,
    fun _ ↦ HasGenericPoint.map e.symm.continuous e.symm.surjective⟩

/-- Homeomorphisms preserve the existence of focal points. -/
theorem Homeomorph.hasFocalPoint_iff (e : X ≃ₜ Y) : HasFocalPoint X ↔ HasFocalPoint Y :=
  ⟨fun _ ↦ HasFocalPoint.map e.continuous e.surjective,
    fun _ ↦ HasFocalPoint.map e.symm.continuous e.symm.surjective⟩

/-- The new point of a closed extension is generic. -/
theorem ClosedExtension.hasGenericPoint : HasGenericPoint (ClosedExtension X) :=
  ⟨ClosedExtension.point, ClosedExtension.point_specializes⟩

/-- The new point of an open extension is focal. -/
theorem OpenExtension.hasFocalPoint : HasFocalPoint (OpenExtension X) :=
  ⟨OpenExtension.point, OpenExtension.specializes_point⟩

/-- Zero belongs to every nonempty open set of the overlapping interval. -/
theorem OverlappingInterval.hasGenericPoint : HasGenericPoint OverlappingInterval :=
  HasGenericPoint.iff_dense.mpr ⟨zero, dense_of_zero_mem rfl⟩

/-- The zero ideal is a generic point of the prime spectrum of the integers. -/
theorem PrimeIdealTopology.hasGenericPoint : HasGenericPoint (PrimeSpectrum ℤ) :=
  ⟨generic, generic_specializes⟩

section Rays

variable {α : Type*} [LinearOrder α]

/-- A greatest element is generic in the right order topology. -/
theorem RightOrderTopologies.hasGenericPoint (h : ∃ x : α, IsTop x) :
    HasGenericPoint (WithUpper α) :=
  ⟨WithUpper.toUpper h.choose, fun x ↦ IsUpper.specializes_iff.mpr
    (h.choose_spec (WithUpper.ofUpper x))⟩

/-- A greatest element is generic in the closed-ray topology. -/
theorem ClosedRayTopologies.hasGenericPoint (h : ∃ x : α, IsTop x) :
    HasGenericPoint (WithUpperSet α) :=
  ⟨WithUpperSet.toUpperSet h.choose, fun x ↦ Topology.IsUpperSet.specializes_iff_le.mpr
    (h.choose_spec (WithUpperSet.ofUpperSet x))⟩

/-- Without a greatest element the right order topology has no generic point. -/
theorem RightOrderTopologies.not_hasGenericPoint [NoMaxOrder α] :
    ¬HasGenericPoint (WithUpper α) := by
  rintro ⟨p, hp⟩
  obtain ⟨x, hx⟩ := exists_gt (WithUpper.ofUpper p)
  have hle := IsUpper.specializes_iff.mp (hp (WithUpper.toUpper x))
  exact hx.not_ge hle

/-- Without a greatest element the closed-ray topology has no generic point. -/
theorem ClosedRayTopologies.not_hasGenericPoint [NoMaxOrder α] :
    ¬HasGenericPoint (WithUpperSet α) := by
  rintro ⟨p, hp⟩
  obtain ⟨x, hx⟩ := exists_gt (WithUpperSet.ofUpperSet p)
  have hle := Topology.IsUpperSet.specializes_iff_le.mp (hp (WithUpperSet.toUpperSet x))
  exact hx.not_ge hle

end Rays

end TopologyByExample
