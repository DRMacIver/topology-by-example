/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.LocalAtTarget
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Order.LowerUpperTopology

public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.StrongUltrafilter

/-!
# Local cardinality and separation properties

We use arbitrary neighbourhoods. Shrinking to open neighbourhoods would be equivalent
since all four properties pass to subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- Every point has a finite neighbourhood. -/
class LocallyFiniteSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Choose a finite neighbourhood. -/
  out : ∀ x : X, ∃ s ∈ 𝓝 x, s.Finite

/-- Every point has a countable neighbourhood. -/
class LocallyCountableSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Choose a countable neighbourhood. -/
  out : ∀ x : X, ∃ s ∈ 𝓝 x, s.Countable

/-- Every point has a Hausdorff neighbourhood. -/
class LocallyHausdorffSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Choose a Hausdorff neighbourhood. -/
  out : ∀ x : X, ∃ s ∈ 𝓝 x, T2Space s

/-- Every point has a metrizable neighbourhood. -/
class LocallyMetrizableSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Choose a metrizable neighbourhood. -/
  out : ∀ x : X, ∃ s ∈ 𝓝 x, MetrizableSpace s

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace Homeomorph

private theorem finite_image (e : X ≃ₜ Y) (h : LocallyFiniteSpace X) : LocallyFiniteSpace Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨s, hs, hf⟩ := h.out x
  exact ⟨e '' s, e.isOpenMap.image_mem_nhds hs, hf.image _⟩

/-- Homeomorphisms preserve local finiteness. -/
theorem locallyFiniteSpace_iff (e : X ≃ₜ Y) : LocallyFiniteSpace X ↔ LocallyFiniteSpace Y :=
  ⟨finite_image e, finite_image e.symm⟩

private theorem countable_image (e : X ≃ₜ Y) (h : LocallyCountableSpace X) :
    LocallyCountableSpace Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨s, hs, hc⟩ := h.out x
  exact ⟨e '' s, e.isOpenMap.image_mem_nhds hs, hc.image _⟩

/-- Homeomorphisms preserve local countability. -/
theorem locallyCountableSpace_iff (e : X ≃ₜ Y) :
    LocallyCountableSpace X ↔ LocallyCountableSpace Y :=
  ⟨countable_image e, countable_image e.symm⟩

private theorem hausdorff_image (e : X ≃ₜ Y) (h : LocallyHausdorffSpace X) :
    LocallyHausdorffSpace Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨s, hs, ht⟩ := h.out x
  exact ⟨e '' s, e.isOpenMap.image_mem_nhds hs, (e.image s).t2Space⟩

/-- Homeomorphisms preserve local Hausdorffness. -/
theorem locallyHausdorffSpace_iff (e : X ≃ₜ Y) :
    LocallyHausdorffSpace X ↔ LocallyHausdorffSpace Y :=
  ⟨hausdorff_image e, hausdorff_image e.symm⟩

private theorem metrizable_image (e : X ≃ₜ Y) (h : LocallyMetrizableSpace X) :
    LocallyMetrizableSpace Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨s, hs, hm⟩ := h.out x
  exact ⟨e '' s, e.isOpenMap.image_mem_nhds hs, (e.image s).symm.isEmbedding.metrizableSpace⟩

/-- Homeomorphisms preserve local metrizability. -/
theorem locallyMetrizableSpace_iff (e : X ≃ₜ Y) :
    LocallyMetrizableSpace X ↔ LocallyMetrizableSpace Y :=
  ⟨metrizable_image e, metrizable_image e.symm⟩

end Homeomorph

namespace LocallyFiniteSpace

/-- A finite space is locally finite. -/
theorem of_finite [Finite X] : LocallyFiniteSpace X :=
  ⟨fun _ ↦ ⟨univ, univ_mem, finite_univ⟩⟩

/-- Singletons witness local finiteness of a discrete space. -/
theorem of_discrete [DiscreteTopology X] : LocallyFiniteSpace X :=
  ⟨fun x ↦ ⟨{x}, (isOpen_discrete _).mem_nhds rfl, finite_singleton _⟩⟩

/-- A finite neighbourhood is countable. -/
theorem locally_countable [h : LocallyFiniteSpace X] : LocallyCountableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨s, hs, hf⟩ := h.out x
  exact ⟨s, hs, hf.countable⟩

/-- Inside a finite open neighbourhood there are only finitely many traces. -/
theorem alexandrov [h : LocallyFiniteSpace X] : AlexandrovDiscrete X := by
  constructor
  intro S hS
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨s, hs, hf⟩ := h.out x
  obtain ⟨U, hU, ho, hxu⟩ := mem_nhds_iff.mp hs
  let T := (fun V ↦ U ∩ V) '' S
  have ht : T.Finite := (hf.subset hU).powerset.subset (by
    rintro _ ⟨V, _, rfl⟩
    exact inter_subset_left)
  have hto : IsOpen (⋂₀ T) := ht.isOpen_sInter (by
    rintro _ ⟨V, hv, rfl⟩
    exact ho.inter (hS V hv))
  have hxt : x ∈ ⋂₀ T := by
    rintro _ ⟨V, hv, rfl⟩
    exact ⟨hxu, mem_sInter.mp hx V hv⟩
  refine mem_of_superset (hto.mem_nhds hxt) fun y hy ↦ mem_sInter.mpr fun V hv ↦ ?_
  exact (mem_sInter.mp hy _ ⟨V, hv, rfl⟩).2

/-- A product of finite neighbourhoods is a finite neighbourhood. -/
theorem prod [h : LocallyFiniteSpace X] [k : LocallyFiniteSpace Y] :
    LocallyFiniteSpace (X × Y) := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨s, hs, hf⟩ := h.out x
  obtain ⟨t, ht, hg⟩ := k.out y
  exact ⟨s ×ˢ t, prod_mem_nhds hs ht, hf.prod hg⟩

/-- The upper topology on the reversed natural numbers has finite open rays. -/
theorem reverse_naturals : LocallyFiniteSpace (WithUpper ℕᵒᵈ) := by
  constructor
  intro x
  let n : ℕ := OrderDual.ofDual (WithUpper.ofUpper x)
  let a : WithUpper ℕᵒᵈ := WithUpper.toUpper (OrderDual.toDual (n + 1))
  refine ⟨Ioi a, isOpen_Ioi.mem_nhds (show a < x from Nat.lt_succ_self n), ?_⟩
  exact (finite_Iio (n + 1)).image (fun m ↦ WithUpper.toUpper (OrderDual.toDual m))
    |>.subset fun y hy ↦ ⟨OrderDual.ofDual (WithUpper.ofUpper y), hy, rfl⟩

/-- A subspace inherits finite neighbourhoods. -/
theorem of_embedding {f : X → Y} (he : IsEmbedding f) [h : LocallyFiniteSpace Y] :
    LocallyFiniteSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hc⟩ := h.out (f x)
  exact ⟨f ⁻¹' s, he.continuous.continuousAt.preimage_mem_nhds hs, hc.preimage he.injective.injOn⟩

/-- For nonempty factors the product has finite neighbourhoods iff both factors do. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    LocallyFiniteSpace (X × Y) ↔ LocallyFiniteSpace X ∧ LocallyFiniteSpace Y := by
  constructor
  · intro h
    exact ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
      of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩
  · rintro ⟨h, k⟩
    exact prod

end LocallyFiniteSpace

namespace LocallyCountableSpace

/-- A countable space is locally countable. -/
theorem of_countable [Countable X] : LocallyCountableSpace X :=
  ⟨fun _ ↦ ⟨univ, univ_mem, countable_univ⟩⟩

/-- A countable cover by countable neighbourhoods gives a countable space. -/
theorem countable [h : LocallyCountableSpace X] [LindelofSpace X] : Countable X := by
  choose U hu hc using h.out
  obtain ⟨a, ha, he⟩ := _root_.countable_cover_nhds hu
  exact countable_univ_iff.mp (he ▸ ha.biUnion (fun x _ ↦ hc x))

/-- A product of countable neighbourhoods is a countable neighbourhood. -/
theorem prod [h : LocallyCountableSpace X] [k : LocallyCountableSpace Y] :
    LocallyCountableSpace (X × Y) := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨s, hs, hf⟩ := h.out x
  obtain ⟨t, ht, hg⟩ := k.out y
  exact ⟨s ×ˢ t, prod_mem_nhds hs ht, hf.prod hg⟩

/-- A subspace inherits countable neighbourhoods. -/
theorem of_embedding {f : X → Y} (he : IsEmbedding f) [h : LocallyCountableSpace Y] :
    LocallyCountableSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hc⟩ := h.out (f x)
  exact ⟨f ⁻¹' s, he.continuous.continuousAt.preimage_mem_nhds hs, hc.preimage he.injective⟩

/-- For nonempty factors the product has countable neighbourhoods iff both factors do. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    LocallyCountableSpace (X × Y) ↔ LocallyCountableSpace X ∧ LocallyCountableSpace Y := by
  constructor
  · intro h
    exact ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
      of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩
  · rintro ⟨h, k⟩
    exact prod

end LocallyCountableSpace

namespace LocallyHausdorffSpace

/-- Hausdorff spaces are locally Hausdorff. -/
theorem of_t2 [T2Space X] : LocallyHausdorffSpace X :=
  ⟨fun _ ↦ ⟨univ, univ_mem, inferInstance⟩⟩

/-- The complement of a singleton is a neighbourhood of every other point. -/
theorem t1 [h : LocallyHausdorffSpace X] : T1Space X := by
  constructor
  intro y
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨s, hs, ht⟩ := h.out x
  let z : s := ⟨x, mem_of_mem_nhds hs⟩
  rw [← nhdsWithin_eq_nhds.mpr hs, ← show map Subtype.val (𝓝 z) = 𝓝[s] x from
    map_nhds_subtypeVal z, mem_map]
  rw [preimage_compl]
  exact ((finite_singleton y).preimage Subtype.val_injective.injOn).isClosed.isOpen_compl
    |>.mem_nhds hx

/-- Products of Hausdorff neighbourhoods are Hausdorff. -/
theorem prod [h : LocallyHausdorffSpace X] [k : LocallyHausdorffSpace Y] :
    LocallyHausdorffSpace (X × Y) := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨s, hs, hf⟩ := h.out x
  obtain ⟨t, ht, hg⟩ := k.out y
  exact ⟨s ×ˢ t, prod_mem_nhds hs ht, (Homeomorph.Set.prod s t).symm.t2Space⟩

/-- A subspace inherits Hausdorff neighbourhoods. -/
theorem of_embedding {f : X → Y} (he : IsEmbedding f) [h : LocallyHausdorffSpace Y] :
    LocallyHausdorffSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hc⟩ := h.out (f x)
  exact ⟨f ⁻¹' s, he.continuous.continuousAt.preimage_mem_nhds hs, (he.restrictPreimage s).t2Space⟩

/-- For nonempty factors the product has Hausdorff neighbourhoods iff both factors do. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    LocallyHausdorffSpace (X × Y) ↔ LocallyHausdorffSpace X ∧ LocallyHausdorffSpace Y := by
  constructor
  · intro h
    exact ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
      of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩
  · rintro ⟨h, k⟩
    exact prod

end LocallyHausdorffSpace

namespace LocallyMetrizableSpace

/-- Metrizable spaces are locally metrizable. -/
theorem of_metrizable [MetrizableSpace X] : LocallyMetrizableSpace X :=
  ⟨fun _ ↦ ⟨univ, univ_mem, inferInstance⟩⟩

/-- Each metrizable neighbourhood is Hausdorff. -/
theorem locally_hausdorff [h : LocallyMetrizableSpace X] : LocallyHausdorffSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨s, hs, hm⟩ := h.out x
  exact ⟨s, hs, inferInstance⟩

/-- At a point the neighbourhood filter is the image of that in a metrizable neighbourhood. -/
theorem first_countable [h : LocallyMetrizableSpace X] : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨s, hs, hm⟩ := h.out x
  let z : s := ⟨x, mem_of_mem_nhds hs⟩
  rw [← nhdsWithin_eq_nhds.mpr hs, ← show map Subtype.val (𝓝 z) = 𝓝[s] x from
    map_nhds_subtypeVal z]
  infer_instance

/-- A countable neighbourhood inherits first countability and the separation axioms. -/
theorem of_locally_countable [h : LocallyCountableSpace X] [FirstCountableTopology X]
    [RegularSpace X] [T2Space X] : LocallyMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hc⟩ := h.out x
  have : Countable s := hc.to_subtype
  have : SecondCountableTopology s := inferInstance
  have : T3Space s := inferInstance
  exact ⟨s, hs, inferInstance⟩

/-- Products of metrizable neighbourhoods are metrizable. -/
theorem prod [h : LocallyMetrizableSpace X] [k : LocallyMetrizableSpace Y] :
    LocallyMetrizableSpace (X × Y) := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨s, hs, hf⟩ := h.out x
  obtain ⟨t, ht, hg⟩ := k.out y
  exact ⟨s ×ˢ t, prod_mem_nhds hs ht, (Homeomorph.Set.prod s t).isEmbedding.metrizableSpace⟩

/-- A subspace inherits metrizable neighbourhoods. -/
theorem of_embedding {f : X → Y} (he : IsEmbedding f) [h : LocallyMetrizableSpace Y] :
    LocallyMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hc⟩ := h.out (f x)
  exact ⟨f ⁻¹' s, he.continuous.continuousAt.preimage_mem_nhds hs,
    (he.restrictPreimage s).metrizableSpace⟩

/-- For nonempty factors the product has metrizable neighbourhoods iff both factors do. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    LocallyMetrizableSpace (X × Y) ↔ LocallyMetrizableSpace X ∧ LocallyMetrizableSpace Y := by
  constructor
  · intro h
    exact ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
      of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩
  · rintro ⟨h, k⟩
    exact prod

end LocallyMetrizableSpace

/-! ## Examples -/

/-- Each integer has only finitely many divisors. -/
theorem DivisorTopology.locallyFinite : LocallyFiniteSpace DivisorTopology :=
  ⟨fun a ↦ ⟨Iic a, (isOpen_Iic a).mem_nhds (Set.mem_Iic.mpr le_rfl),
    finite_Iic a⟩⟩

/-- The smallest neighbourhood of a Khalimsky point is finite. -/
theorem KhalimskyLine.locallyFinite : LocallyFiniteSpace KhalimskyLine :=
  ⟨fun a ↦ ⟨Ici a, (isOpen_Ici a).mem_nhds (Set.mem_Ici.mpr le_rfl),
    finite_Ici a⟩⟩

/-- Countable open rays cover the first uncountable ordinal. -/
theorem OmegaOne.locallyCountable : LocallyCountableSpace OmegaOne := by
  constructor
  intro a
  obtain ⟨b, hb⟩ := exists_gt a
  exact ⟨Iio b, isOpen_Iio.mem_nhds hb, countable_Iio b⟩

/-- Countable open rays cover the left ray topology on the countable ordinals. -/
theorem LeftRay.locallyCountable : LocallyCountableSpace LeftRay := by
  constructor
  intro a
  obtain ⟨b, hb⟩ := exists_gt a
  have ho : IsOpen (Iio b) := isOpen_iff.mpr (.inr ⟨b, rfl⟩)
  exact ⟨Iio b, ho.mem_nhds hb, OmegaOne.countable_Iio b⟩

/-- Countable initial segments are open in the join with the cofinite topology. -/
theorem CofiniteLeftRayOmegaOne.locallyCountable : LocallyCountableSpace CofiniteLeftRayOmegaOne :=
  ⟨fun a ↦ ⟨Iic a, (isOpen_Iic a).mem_nhds (Set.mem_Iic.mpr le_rfl),
    OmegaOne.countable_Iic a⟩⟩

/-- A point and a sequence form a countable neighbourhood. -/
theorem RationalSequence.locallyCountable : LocallyCountableSpace RationalSequence :=
  ⟨fun x ↦ ⟨basicNhd x 0, basicNhd_mem_nhds x 0, ((to_countable _).image (seq x)).insert x⟩⟩

/-- A point together with all natural numbers is open in the strong ultrafilter space. -/
theorem StrongUltrafilter.locallyCountable : LocallyCountableSpace StrongUltrafilter := by
  constructor
  intro x
  have ho : IsOpen (insert x (range nat)) := by
    rw [isOpen_iff]
    exact fun _ _ ↦ mem_of_superset univ_mem fun n _ ↦ .inr (mem_range_self n)
  exact ⟨_, ho.mem_nhds (mem_insert _ _), (countable_range nat).insert x⟩

open PointedExtension in
/-- The rationals and a single point form a countable open neighbourhood. -/
theorem PointedRationalExtension.locallyCountable :
    LocallyCountableSpace PointedRationalExtension := by
  constructor
  intro x
  let D := range ((↑) : ℚ → ℝ)
  have ho := isOpen_preimage_insert (D := D) isOpen_univ (mem_univ (toReal x))
  exact ⟨_, ho.mem_nhds (mem_insert _ _), (((countable_range _).mono
    (inter_subset_left (s := D) (t := univ))).insert _).preimage toReal.injective⟩

open RationalExtensionPlane in
/-- The rational plane and a single point form a countable open neighbourhood. -/
theorem RationalExtensionPlane.locallyCountable : LocallyCountableSpace RationalExtensionPlane := by
  constructor
  intro x
  have ho := isOpen_preimage_insert isOpen_univ (mem_univ (toPlane x))
  exact ⟨_, ho.mem_nhds (mem_insert _ _),
    ((countable_rationalPoints.mono inter_subset_left).insert _).preimage toPlane.injective⟩

end TopologyByExample
