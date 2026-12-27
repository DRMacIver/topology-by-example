/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionMooreProfile
public import TopologyByExample.Spaces.DeletionDense
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.OpenProblemSpacesMainClosures

/-!
# Extremal disconnection after countable deletions

An open subspace with no nonempty countable open subsets retains
the original closures of its open sets. In a Fréchet Hausdorff space
such a subspace, if nonempty, obstructs extremal disconnection of
the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

/-- Clopen separation persists after refinement. -/
theorem totallySeparated [TotallySeparatedSpace X] :
    TotallySeparatedSpace (CountableDeletion X) := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y h
  obtain ⟨U, hu, hx, hy⟩ := totallySeparatedSpace_iff_exists_isClopen.mp
    (inferInstance : TotallySeparatedSpace X) (show out x ≠ out y from h)
  exact ⟨_, hu.preimage continuousOut, hx, hy⟩

/-- Some nonempty open set has only uncountable nonempty open subsets. -/
def HasLargeOpen (X : Type) [TopologicalSpace X] : Prop :=
  ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧
    ∀ V : Set X, IsOpen V → V ⊆ W → V.Nonempty → ¬V.Countable

/-- For a nonempty crowded Baire T₁ space the whole space works. -/
theorem large_open [Nonempty X] [T1Space X] [BaireSpace X] (hn : ¬HasIsolatedPoint X) :
    HasLargeOpen X :=
  ⟨univ, isOpen_univ, univ_nonempty, fun V hv _ ↦ uncountable_open hn V hv⟩

private theorem closure_open_subspace {W : Set X} (hw : IsOpen W)
    (ht : ∀ V : Set X, IsOpen V → V ⊆ W → V.Nonempty → ¬V.Countable)
    {A : Set W} (ha : IsOpen A) {x : W} (hx : x ∈ closure A) :
    mk x.val ∈ closure (out ⁻¹' (Subtype.val '' A)) := by
  refine mem_closure_iff.mpr fun U hu hux ↦ ?_
  obtain ⟨V, hv, hxv, hc⟩ := near_open hu hux
  obtain ⟨y, hy, hay⟩ := mem_closure_iff.mp hx _ (hv.preimage continuous_subtypeVal) hxv
  by_contra h
  refine ht _ (hv.inter (hw.isOpenMap_subtypeVal _ ha)) ?_
    ⟨y.val, hy, mem_image_of_mem _ hay⟩ ((hc.image out).mono ?_)
  · rintro _ ⟨_, z, _, rfl⟩
    exact z.property
  exact fun z hz ↦ ⟨mk z, ⟨hz.1, fun he ↦ h ⟨_, he, hz.2⟩⟩, rfl⟩

/-- A Fréchet Hausdorff original with a nonempty open region of
uncountable open subsets cannot give an extremally disconnected refinement. -/
theorem not_extremallyDisconnected [T2Space X] [FrechetUrysohnSpace X] (h : HasLargeOpen X) :
    ¬ExtremallyDisconnected (CountableDeletion X) := by
  rintro hE
  obtain ⟨W, hw, ⟨x, hx⟩, ht⟩ := h
  have he : ExtremallyDisconnected W := by
    refine ⟨fun A ha ↦ isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_⟩
    by_contra hn
    have hn' : p ∈ closure (closure A)ᶜ := by
      rw [closure_compl]
      exact fun h ↦ hn (mem_interior_iff_mem_nhds.mp h)
    have hg : IsOpen (closure A)ᶜ := isClosed_closure.isOpen_compl
    have hd : Disjoint (Subtype.val '' A) (Subtype.val '' (closure A)ᶜ) :=
      disjoint_image_of_injective Subtype.val_injective
        (disjoint_compl_right.mono_left _root_.subset_closure)
    have hid := ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen (hd.preimage out)
      ((hw.isOpenMap_subtypeVal _ ha).preimage continuousOut)
      ((hw.isOpenMap_subtypeVal _ hg).preimage continuousOut)
    exact disjoint_left.mp hid (closure_open_subspace hw ht ha hp)
      (closure_open_subspace hw ht hg hn')
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := W)
  have := discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace (X := W)
  have hx' := hw.isOpenMap_subtypeVal _ (isOpen_discrete ({⟨x, hx⟩} : Set W))
  rw [image_singleton] at hx'
  exact ht _ hx' (singleton_subset_iff.mpr hx) (singleton_nonempty _) (countable_singleton _)

namespace Moore

open OpenProblemFrontierSpaces

/-- Remove the countable closure of the points with countable neighbourhoods. -/
theorem large : HasLargeOpen MooreZfcLSpace := by
  have := mooreZfcLSpace_hereditarilyLindelof
  obtain ⟨E, he, ht⟩ := countable_exceptions (univ : Set MooreZfcLSpace)
  have := uncountable
  have hn : (closure E)ᶜ.Nonempty :=
    Set.nonempty_compl.mpr fun h ↦ not_countable
      (countable_univ_iff.mp (h ▸ countable_closure E he))
  refine ⟨_, isClosed_closure.isOpen_compl, hn, ?_⟩
  rintro V hv hs ⟨x, hx⟩ h
  exact ht x ⟨trivial, fun he ↦ hs hx (_root_.subset_closure he)⟩ _ hv hx
    (h.mono inter_subset_right)

/-- The original clopen basis separates points. -/
theorem totallySeparated : TotallySeparatedSpace MooreZfcLSpace := by
  have := BasicSeparation.mooreZfcLSpace_zeroDimensional
  have := BasicSeparation.mooreZfcLSpace_t2
  infer_instance

/-- The original Moore space is Fréchet–Urysohn. -/
theorem frechet : FrechetUrysohnSpace MooreZfcLSpace :=
  OpenProblemSpacesMainClosures.mooreZfcLSpace_frechetUrysohn

end Moore

end TopologyByExample.CountableDeletion
