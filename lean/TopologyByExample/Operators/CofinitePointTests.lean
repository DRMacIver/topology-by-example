/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.LocalAtTarget
import Mathlib.Topology.NatEmbedding
import TopologyByExample.Theorems.K3Pairs

/-!
# Compact Hausdorff tests after adjoining a cofinite point

Every infinite subset of a k₃-space has an infinite discrete subset.
The latter together with the extra point forms a compact Hausdorff test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

open CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- An open subspace of a k₃-space is a k₃-space. -/
theorem CompactTests.KThree.of_isOpenEmbedding {Y : Type*} [TopologicalSpace Y] [KThree Y]
    {f : X → Y} (hf : IsOpenEmbedding f) : KThree X := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp ?_⟩
  suffices IsOpen (f '' Aᶜ) from hf.isOpen_iff_image_isOpen.mpr this
  refine isClosed_compl_iff.mp (KThree.out _ (fun K hk ht ↦ ?_))
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have he := hf.restrictPreimage K
  have : LocallyCompactSpace (f ⁻¹' K) := he.locallyCompactSpace
  have : T2Space (f ⁻¹' K) := he.isEmbedding.t2Space
  rw [preimage_compl, isClosed_compl_iff, ← image_restrictPreimage]
  apply he.isOpenMap
  rw [preimage_compl, isOpen_compl_iff]
  refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun C hc ↦ ?_
  let e := IsEmbedding.subtypeVal (p := fun x ↦ x ∈ f ⁻¹' K)
  exact (ha _ (hc.image e.continuous) (e.homeomorphImage C).t2Space).preimage
    (e.homeomorphImage C).continuous

/-- Every infinite subset of a k₃-space contains an infinite discrete subset. -/
theorem CompactTests.KThree.exists_infinite_discrete [KThree X] {A : Set X} (ha : A.Infinite) :
    ∃ D ⊆ A, D.Infinite ∧ IsDiscrete D := by
  by_contra! h
  apply h A Subset.rfl ha
  refine isDiscrete_iff_forall_mem_exists_isClosed.mpr fun B hb ↦
    ⟨B, KThree.out B (fun K _ _ ↦ ?_), inter_eq_left.mpr hb⟩
  apply Set.Finite.isClosed
  by_contra hi
  let S := (Subtype.val : K → X) ⁻¹' B
  have : Infinite S := (show S.Infinite from hi).to_subtype
  obtain ⟨D, hd, ht⟩ := exists_infinite_discreteTopology S
  let e : S → X := fun x ↦ x.val.val
  have he : IsEmbedding e := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  exact h (e '' D) (image_subset_iff.mpr fun x _ ↦ hb x.property)
    (hd.image he.injective.injOn) ((isDiscrete_iff_discreteTopology.mpr ht).image he.isInducing)

namespace CofinitePoint

private theorem test_t2 [T1Space X] {D : Set X} (hd : IsDiscrete D) :
    T2Space (insert point (base '' D) : Set (CofinitePoint X)) := by
  let K := insert point (base '' D)
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr ‹_›
  have hop (x : K) (hx : x.val ≠ point) : IsOpen ({x} : Set K) := by
    obtain ⟨a, ha, he⟩ := (mem_insert_iff.mp x.property).resolve_left hx
    obtain ⟨U, hu, hu'⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd a ha
    refine isOpen_induced_iff.mpr ⟨_, openEmbedding.isOpenMap U hu, ?_⟩
    ext y
    constructor
    · rintro ⟨b, hb, hy⟩
      have hd' : b ∈ D := by
        have h : base b ∈ K := hy.symm ▸ y.property
        simpa [K] using h
      have he' : b ∈ ({a} : Set X) := hu' ▸ (show b ∈ U ∩ D from ⟨hb, hd'⟩)
      exact Subtype.ext (hy.symm.trans ((congrArg base (mem_singleton_iff.mp he')).trans he))
    rintro rfl
    exact ⟨a, (show a ∈ U ∩ D from hu'.symm ▸ mem_singleton _).1, he⟩
  refine ⟨fun x y h ↦ ?_⟩
  by_cases hx : x.val = point
  · have hy : y.val ≠ point := fun h' ↦ h (Subtype.ext (hx.trans h'.symm))
    exact ⟨{y}ᶜ, {y}, isOpen_compl_singleton, hop y hy, h, rfl, disjoint_compl_left⟩
  exact ⟨{x}, {x}ᶜ, hop x hx, isOpen_compl_singleton, rfl, h.symm, disjoint_compl_right⟩

/-- Adjoining a cofinite point preserves generation by compact Hausdorff subspaces. -/
theorem kThree [KThree X] : KThree (CofinitePoint X) := by
  have : T1Space X := t1_of_three
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp ⟨?_, fun hp ↦ ?_⟩⟩
  · rw [preimage_compl, isOpen_compl_iff]
    refine KThree.out _ fun K hk ht ↦ ?_
    let e := (openEmbedding (X := X)).isEmbedding
    exact (ha _ (hk.image e.continuous) (e.homeomorphImage K).t2Space).preimage
      (e.homeomorphImage K).continuous
  rw [compl_compl]
  have hf : (base ⁻¹' A).Finite := by
    by_contra hi
    obtain ⟨D, hd, hinf, hd'⟩ := KThree.exists_infinite_discrete hi
    let K := insert point (base '' D)
    obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp
      (ha K (compact_of_mem (mem_insert _ _)) (test_t2 hd')).isOpen_compl
    have hpu : point ∈ U := by
      have h : (⟨point, mem_insert _ _⟩ : K) ∈ (Subtype.val : K → CofinitePoint X) ⁻¹' U :=
        he.symm ▸ hp
      exact h
    refine hinf (((hu.2 hpu).preimage base_injective.injOn).subset fun x hx h ↦ ?_)
    let p : K := ⟨base x, .inr (mem_image_of_mem _ hx)⟩
    exact (show p ∈ ((Subtype.val : K → CofinitePoint X) ⁻¹' A)ᶜ from he ▸
      (show p ∈ (Subtype.val : K → CofinitePoint X) ⁻¹' U from h)) (hd hx)
  apply (hf.image base).subset
  rintro (_ | x) h
  · exact (hp h).elim
  exact mem_image_of_mem base h

/-- A cofinite-point extension is a k₃-space precisely when its base is. -/
theorem kThree_iff : KThree (CofinitePoint X) ↔ KThree X :=
  ⟨fun _ ↦ KThree.of_isOpenEmbedding openEmbedding, fun _ ↦ kThree⟩

/-- Covering the cofinite point first leaves only finitely many points to cover. -/
theorem strategicallyRothberger : CoverGames.Wins .point .one .history (CofinitePoint X) :=
  CoverGames.strategic_of_cocountable point fun _ hu hp ↦ (hu.2 hp).countable

end CofinitePoint

end TopologyByExample
