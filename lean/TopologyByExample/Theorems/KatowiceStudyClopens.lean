/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Katowice
import Mathlib.Tactic.TypeStar

/-!
# Compact open pieces of discrete remainders

An injection identifies the free ultrafilters on its domain with the clopen
of free ultrafilters containing its range. The cardinality classification of
nonempty clopens follows from the Katowice theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Topology Cardinal
open PaperOmegaStar

namespace TopologyByExample.DiscreteRemainder

universe u v

variable {X : Type u} {Y : Type v}

/-- The closure of the principal points over a set is its membership clopen. -/
public theorem closure_principals (A : Set X) :
    closure ((pure : X → Ultrafilter X) '' A) = {p : Ultrafilter X | A ∈ p} := by
  refine Subset.antisymm (closure_minimal ?_ (ultrafilter_isClosed_basic A)) ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact hx
  exact denseRange_pure.subset_closure_image_preimage_of_isOpen (ultrafilter_isOpen_basic A)

/-- The value of the Stone–Čech extension is the unique common point of
the closures of the images of all members of the ultrafilter. -/
public theorem extension_intersection [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (g : X → Y) (p : Ultrafilter X) :
    (⋂ A ∈ p, closure (g '' A)) = {Ultrafilter.extend g p} := by
  ext y
  rw [mem_iInter₂, mem_singleton_iff, eq_comm, ultrafilter_extend_eq_iff,
    ← Ultrafilter.clusterPt_iff]
  exact ((p.toFilter.basis_sets.map g).clusterPt_iff_forall_mem_closure).symm

/-- A basic clopen in the remainder. -/
@[expose] public def patch (A : Set X) : Set (FreeUltrafilters X) :=
  {p | A ∈ p.val}

/-- The clopen of free ultrafilters containing a given set. -/
public theorem isClopen_patch (A : Set X) : IsClopen (patch A) :=
  (clopenOfSet A).isClopen

/-- Every clopen of a discrete remainder has a representative. -/
public theorem exists_patch {U : Set (FreeUltrafilters X)} (h : IsClopen U) :
    ∃ A, patch A = U := by
  obtain ⟨A, ha⟩ := clopenOfSet_surjective X ⟨U, h⟩
  exact ⟨A, congrArg (fun C : TopologicalSpace.Clopens (FreeUltrafilters X) ↦
    (C : Set (FreeUltrafilters X))) ha⟩

/-- Every neighbourhood contains a basic clopen neighbourhood. -/
public theorem exists_patch_subset {p : FreeUltrafilters X} {U : Set (FreeUltrafilters X)}
    (hu : U ∈ 𝓝 p) : ∃ A ∈ p.val, patch A ⊆ U := by
  obtain ⟨V, hs, ho, hp⟩ := mem_nhds_iff.mp hu
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨_, ⟨A, rfl⟩, he, h⟩ :=
    ultrafilterBasis_is_basis.mem_nhds_iff.mp (hw.mem_nhds (show p.val ∈ W from hp))
  exact ⟨A, he, fun _ h' ↦ hs (h h')⟩

/-- Members of a free ultrafilter are infinite. -/
public theorem infinite_of_mem {p : FreeUltrafilters X} {A : Set X} (ha : A ∈ p.val) :
    A.Infinite := fun hf ↦
  Ultrafilter.compl_mem_iff_notMem.mp (show Aᶜ ∈ p.val from p.property hf.compl_mem_cofinite) ha

private def pushEquiv {i : X → Y} (hi : Function.Injective i) :
    FreeUltrafilters X ≃ patch (range i) where
  toFun p := ⟨⟨p.val.map i, (Filter.map_mono p.property).trans hi.tendsto_cofinite⟩,
    by
      change range i ∈ p.val.map i
      rw [Ultrafilter.mem_map, preimage_range]
      exact univ_mem⟩
  invFun q := ⟨q.val.val.comap hi q.property,
    (Filter.comap_mono q.val.property).trans (Filter.comap_cofinite_le _)⟩
  left_inv p := by
    apply Subtype.ext
    apply Ultrafilter.ext
    intro A
    have hm : range i ∈ p.val.map i := by
      rw [Ultrafilter.mem_map, preimage_range]
      exact univ_mem
    exact (Ultrafilter.mem_comap (p.val.map i) hi hm (s := A)).trans
      (Ultrafilter.mem_map.trans (by rw [preimage_image_eq _ hi]))
  right_inv q := by
    apply Subtype.ext
    apply Subtype.ext
    apply Ultrafilter.ext
    intro B
    have hm : range i ∈ q.val.val := q.property
    refine (Ultrafilter.mem_map (m := i) (f := q.val.val.comap hi hm) (s := B)).trans
      ((Ultrafilter.mem_comap q.val.val hi hm).trans ?_)
    rw [image_preimage_eq_inter_range]
    exact ⟨fun h ↦ mem_of_superset h inter_subset_left, fun h ↦ inter_mem h hm⟩

/-- An injection induces a homeomorphism onto the clopen of its range. -/
public def injectionHomeomorph {i : X → Y} (hi : Function.Injective i) :
    FreeUltrafilters X ≃ₜ patch (range i) := by
  apply Continuous.homeoOfEquivCompactToT2 (f := pushEquiv hi)
  apply Continuous.subtype_mk
  apply Continuous.subtype_mk
  apply ultrafilterBasis_is_basis.continuous_iff.mpr
  rintro _ ⟨B, rfl⟩
  exact (isClopen_patch (i ⁻¹' B)).isOpen

/-- A clopen of the remainder is itself a discrete remainder. -/
public def patchHomeomorph (A : Set X) : FreeUltrafilters A ≃ₜ patch A :=
  (injectionHomeomorph (i := (Subtype.val : A → X)) Subtype.val_injective).trans
    (Homeomorph.setCongr (congrArg patch (Subtype.range_coe (s := A))))

/-- Each injection gives an open embedding between discrete remainders. -/
public theorem exists_openEmbedding {i : X → Y} (hi : Function.Injective i) :
    ∃ f : FreeUltrafilters X → FreeUltrafilters Y, IsOpenEmbedding f :=
  ⟨_, (isClopen_patch (range i)).isOpen.isOpenEmbedding_subtypeVal.comp
    (injectionHomeomorph hi).isOpenEmbedding⟩

/-- The Katowice classification in the free ultrafilter model. -/
public theorem homeomorphic_iff [Infinite X] [Infinite Y] :
    Nonempty (FreeUltrafilters X ≃ₜ FreeUltrafilters Y) ↔
      Cardinal.lift.{v} #X = Cardinal.lift.{u} #Y := by
  let : TopologicalSpace X := ⊥
  let : TopologicalSpace Y := ⊥
  let : DiscreteTopology X := ⟨rfl⟩
  let : DiscreteTopology Y := ⟨rfl⟩
  rw [← katowice_general]
  exact ⟨fun ⟨e⟩ ↦ ⟨(freeUltrafilterRemainder X).symm.trans
    (e.trans (freeUltrafilterRemainder Y))⟩, fun ⟨e⟩ ↦
    ⟨(freeUltrafilterRemainder X).trans (e.trans (freeUltrafilterRemainder Y).symm)⟩⟩

/-- The homeomorphism type of a nonempty basic clopen recovers the size
of its representative. -/
public theorem patch_homeomorphic_iff {A : Set X} {B : Set Y}
    (ha : A.Infinite) (hb : B.Infinite) :
    Nonempty (patch A ≃ₜ patch B) ↔ Cardinal.lift.{v} #A = Cardinal.lift.{u} #B := by
  have : Infinite A := infinite_coe_iff.mpr ha
  have : Infinite B := infinite_coe_iff.mpr hb
  rw [← homeomorphic_iff]
  exact ⟨fun ⟨e⟩ ↦ ⟨(patchHomeomorph A).trans (e.trans (patchHomeomorph B).symm)⟩,
    fun ⟨e⟩ ↦ ⟨(patchHomeomorph A).symm.trans (e.trans (patchHomeomorph B))⟩⟩

end TopologyByExample.DiscreteRemainder
