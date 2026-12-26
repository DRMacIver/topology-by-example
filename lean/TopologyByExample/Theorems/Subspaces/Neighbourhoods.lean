/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.Subspaces.Clopen

/-!
# Neighbourhoods in open and clopen images

The relative conditions LC and LC¹ allow the initial neighbourhood to be
chosen inside any open image. A single connected neighbourhood of a point
in a clopen image automatically lies in that image. For contractions and
homotopies allowed to range over the whole space we use the retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.Subspaces

open LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- In the relative contraction condition we can start with a neighbourhood inside the image. -/
public theorem lc (hf : IsOpenEmbedding f) (h : LocallyContractibleSpace X) :
    LocallyContractibleSpace Y := by
  intro y U hu
  obtain ⟨V, hs, hn, hc⟩ := h _ _ (hf.image_mem_nhds.mpr hu)
  have hs' := (preimage_mono hs).trans (hf.injective.preimage_image U).subset
  let e := hf.isEmbedding.homeomorphImage U
  let g : C(↥(f ⁻¹' V), V) := ⟨fun x ↦ ⟨f x, x.property⟩, by fun_prop⟩
  refine ⟨_, hs', hf.continuous.continuousAt.preimage_mem_nhds hn, ?_⟩
  convert! (hc.comp_left g).comp_right e.symm.toContinuousMap using 1
  ext x
  exact (congrArg Subtype.val (e.symm_apply_apply ⟨x.val, hs' x.property⟩)).symm

/-- The same change of coordinates preserves the homotopies between paths for LC¹. -/
public theorem lcOne (hf : IsOpenEmbedding f) (h : LCOne X) : LCOne Y := by
  intro y U hu
  obtain ⟨V, hs, hn, hp, hc⟩ := h _ _ (hf.image_mem_nhds.mpr hu)
  have hs' := (preimage_mono hs).trans (hf.injective.preimage_image U).subset
  let e := hf.isEmbedding.homeomorphImage U
  let g : C(↥(f ⁻¹' V), V) := ⟨fun x ↦ ⟨f x, x.property⟩, by fun_prop⟩
  refine ⟨_, hs', hf.continuous.continuousAt.preimage_mem_nhds hn, ?_, ?_⟩
  · rwa [hf.isPathConnected_iff, image_preimage_eq_of_subset (hs.trans (image_subset_range f U))]
  convert! hc.comp g e.symm.toContinuousMap using 1
  ext x
  exact (congrArg Subtype.val (e.symm_apply_apply ⟨x.val, hs' x.property⟩)).symm

private theorem pull_around {p : Set X → Prop} {q : Set Y → Prop}
    (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f) (h : Around p)
    (conn : ∀ s, p s → IsPreconnected s)
    (pull : ∀ s, s ⊆ range f → p s → q (f ⁻¹' s)) : Around q := by
  intro y
  obtain ⟨s, hs, hp⟩ := h (f y)
  have ht := (conn s hp).subset_isClopen (t := range f) ⟨hc.isClosed_range, ho.isOpen_range⟩
    ⟨_, mem_of_mem_nhds hs, mem_range_self y⟩
  exact ⟨_, ho.continuous.continuousAt.preimage_mem_nhds hs, pull s ht hp⟩

/-- A contractible neighbourhood lies in the clopen summand containing its centre. -/
public theorem weakLocalContractible (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f)
    (h : WeakLocalContractible X) : WeakLocalContractible Y :=
  pull_around ho hc h (fun _ _ ↦ isPreconnected_iff_preconnectedSpace.mpr inferInstance)
    fun _ hs ↦ (ho.isEmbedding.homeomorphOfSubsetRange hs).contractibleSpace_iff.mpr

/-- A simply connected neighbourhood also lies in the clopen summand. -/
public theorem weakLocalSimple (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f)
    (h : WeakLocalSimple X) : WeakLocalSimple Y :=
  pull_around ho hc h (fun _ _ ↦ isPreconnected_iff_preconnectedSpace.mpr inferInstance)
    fun _ hs ↦
      (ho.isEmbedding.homeomorphOfSubsetRange hs).toHomotopyEquiv.simplyConnectedSpace_iff.mpr

/-- Clopen subspaces preserve the existence of connected neighbourhoods. -/
public theorem openComponents (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f)
    (h : OpenComponents X) : OpenComponents Y := by
  apply pull_around ho hc h (fun _ p ↦ p.isPreconnected)
  intro s hs hp
  have := isConnected_iff_connectedSpace.mp hp
  let e := (ho.isEmbedding.homeomorphOfSubsetRange hs).symm
  exact isConnected_iff_connectedSpace.mpr (e.surjective.connectedSpace e.continuous)

/-- Clopen subspaces preserve the existence of path connected neighbourhoods. -/
public theorem openPathComponents (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f)
    (h : OpenPathComponents X) : OpenPathComponents Y := by
  apply pull_around ho hc h (fun _ p ↦ p.isConnected.isPreconnected)
  intro s hs hp
  rwa [ho.isPathConnected_iff, image_preimage_eq_of_subset hs]

/-- Postcompose the ambient contraction with the retraction. -/
public theorem semiContractible (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f)
    (h : SemiContractible X) : SemiContractible Y := by
  intro y
  have : Nonempty Y := ⟨y⟩
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  obtain ⟨s, hs, hn⟩ := h (f y)
  let g : C(↥(f ⁻¹' s), s) := ⟨fun x ↦ ⟨f x, x.property⟩, by fun_prop⟩
  refine ⟨_, ho.continuous.continuousAt.preimage_mem_nhds hs, ?_⟩
  convert! (hn.comp_left g).comp_right (⟨r, hr⟩ : C(X, Y)) using 1
  ext x
  exact (hl _).symm

/-- A based homotopy in the ambient space gives a based homotopy in the retract. -/
public theorem semiSimple (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f)
    (h : SemiSimple X) : SemiSimple Y := by
  intro y
  have : Nonempty Y := ⟨y⟩
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  obtain ⟨s, hs, hn⟩ := h (f y)
  refine ⟨_, ho.continuous.continuousAt.preimage_mem_nhds hs, fun p hp ↦ ?_⟩
  exact loop_map _ _ ⟨r, hr⟩ (hl _).symm (hn (p.map ho.continuous) hp) (fun t ↦ (hl _).symm)

/-- A retract of a nonempty clopen summand is a retract of the whole space. -/
public theorem closedRetracts [h : ClosedRetracts X] (ho : IsOpenEmbedding f)
    (hc : IsClosedEmbedding f) : ClosedRetracts Y := by
  constructor
  intro A g hg ha he
  cases isEmpty_or_nonempty Y
  · rw [show A = ∅ from eq_empty_iff_forall_notMem.mpr fun y ↦ isEmptyElim y]
    exact isClosed_empty
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  have hA : IsClosed (f '' A) := by
    refine h.out _ (f ∘ g ∘ r) (ho.continuous.comp (hg.comp hr))
      (fun x ↦ mem_image_of_mem f (ha _)) ?_
    rintro _ ⟨y, hy, rfl⟩
    simp only [Function.comp_apply, hl y, he hy, id]
  rw [← ho.injective.preimage_image A]
  exact hA.preimage ho.continuous

end TopologyByExample.Subspaces
