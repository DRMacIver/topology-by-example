/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianNormalEnds
public import TopologyByExample.Theorems.ArtinianSplitEnd
public import TopologyByExample.Theorems.ArtinianMarkedCutBase
public import Mathlib.Topology.JacobsonSpace
import TopologyByExample.Theorems.ArtinianStabilizers

/-!
# A lower summand below two nonempty arms

The lower summand is open. It supplies a generic point when it has one,
and adjoining the two arms gives a cut if and only if this summand is
a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.GenericRoot

open ArtinianEnds End

universe u

variable {Z T U V : Type u} [TopologicalSpace Z] [TopologicalSpace T]
  [TopologicalSpace U] [TopologicalSpace V]

/-- A lower generic point remains generic in the ordinal sum. -/
theorem generic [h : HasGenericPoint Z] : HasGenericPoint (End Z T) := by
  obtain ⟨z, hz⟩ := h.out
  refine ⟨low z, ?_⟩
  rintro (w | t)
  · exact low_spec.mpr (hz w)
  exact across _ _

/-- Both parts are joined whenever they are nonempty. -/
theorem preconnected [Nonempty Z] [Nonempty T] : PreconnectedSpace (End Z T) := by
  let t := Classical.arbitrary T
  refine ⟨ChainAttachment.preconnected_of_links
    (subset_univ ({high t} : Set (End Z T))) isPreconnected_singleton ?_⟩
  rintro (z | y) _
  · exact ⟨_, mem_univ _, _, mem_singleton _, specializes_rfl, across _ _⟩
  exact ⟨low (Classical.arbitrary Z), mem_univ _, _, mem_singleton _, across _ _, across _ _⟩

/-- The closed points of the upper summand must be unique if they exist. -/
theorem collectionwise_iff [Nonempty Z] [Nonempty T] :
    CollectionwiseHausdorffSpace (End Z T) ↔ Subsingleton (closedPoints T) := by
  constructor
  · intro h
    refine ⟨fun a b ↦ Subtype.ext ((high_closed (Z := Z)).injective ?_)⟩
    have ha := (high_closed (Z := Z)).isClosedMap _ a.property
    have hb := (high_closed (Z := Z)).isClosedMap _ b.property
    rw [image_singleton] at ha hb
    exact PointStabilizers.unique_closed ha hb (across (Classical.arbitrary Z) _) (across _ _)
  intro h
  have hl (a : End Z T) (ha : IsClosed ({a} : Set (End Z T))) :
      ∃ t : closedPoints T, high t.val = a := by
    cases a with
    | low z =>
      have := (across z (Classical.arbitrary T)).mem_closed ha (mem_singleton _)
      contradiction
    | high t =>
      have ht := ha.preimage high_closed.continuous
      rw [show high ⁻¹' ({high t} : Set (End Z T)) = {t} by ext; simp] at ht
      exact ⟨⟨t, ht⟩, rfl⟩
  refine ⟨fun D hc hd ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ mem_univ _,
    fun a b hab ↦ ?_⟩⟩
  obtain ⟨x, hx⟩ := hl a.val
    (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr a.property) hd hc)
  obtain ⟨y, hy⟩ := hl b.val
    (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr b.property) hd hc)
  rw [Subsingleton.elim x y] at hx
  exact (hab (Subtype.ext (hx.symm.trans hy))).elim

/-- The two arms are disjoint. -/
theorem arms_disjoint (Z U V : Type u) :
    Disjoint (range (high ∘ Sum.inl : U → End Z (U ⊕ V)))
      (range (high ∘ Sum.inr : V → End Z (U ⊕ V))) := by
  rw [disjoint_left]
  rintro _ ⟨x, rfl⟩ ⟨y, he⟩
  cases high.inj he

variable [Nonempty Z] [Nonempty U] [Nonempty V]

/-- A single lower point is necessary and sufficient for a cut. -/
theorem cut_iff : HasCutPoint (End Z (U ⊕ V)) ↔ Subsingleton Z := by
  let x := Classical.arbitrary U
  let y := Classical.arbitrary V
  let z := Classical.arbitrary Z
  constructor
  · intro h
    by_contra! ht
    have : Nontrivial (U ⊕ V) := ⟨Sum.inl x, Sum.inr y, by simp⟩
    exact no_cut h
  intro h
  let l : U → End Z (U ⊕ V) := high ∘ Sum.inl
  let r : V → End Z (U ⊕ V) := high ∘ Sum.inr
  have hl : IsClosedEmbedding l := high_closed.comp .inl
  have hr : IsClosedEmbedding r := high_closed.comp .inr
  have hd := arms_disjoint Z U V
  have : PreconnectedSpace (End Z (U ⊕ V)) := preconnected
  refine ⟨low z, fun hp ↦ ?_⟩
  obtain ⟨w, hw, hu, hv⟩ := hp _ _ hr.isClosed_range.isOpen_compl hl.isClosed_range.isOpen_compl
    (fun w _ ↦ or_iff_not_imp_right.mpr fun hn ↦
      disjoint_left.mp hd (not_not.mp hn))
    ⟨l x, by simp [l], disjoint_left.mp hd (mem_range_self x)⟩
    ⟨r y, by simp [r], disjoint_left.mp hd.symm (mem_range_self y)⟩
  rcases w with a | (a | b)
  · exact hw (congrArg low (Subsingleton.elim a z))
  · exact hv (mem_range_self a)
  exact hu (mem_range_self b)

/-- Every cut is isolated and nonclosed. -/
theorem isolated_cuts : MarkedFibres.InfiniteBase.IsolatedCuts (End Z (U ⊕ V)) := by
  intro p hp
  have : PreconnectedSpace (End Z (U ⊕ V)) := preconnected
  have : Subsingleton Z := cut_iff.mp ⟨p, hp⟩
  let z := Classical.arbitrary Z
  have he : p = low z := by
    by_contra hn
    refine hp (ChainAttachment.preconnected_of_links
      (singleton_subset_iff.mpr (show low z ∈ ({p} : Set (End Z (U ⊕ V)))ᶜ from Ne.symm hn))
      isPreconnected_singleton fun w _ ↦ ⟨_, Ne.symm hn, _, mem_singleton _, ?_, specializes_rfl⟩)
    cases w with
    | low a => rw [Subsingleton.elim a z]
    | high _ => exact across _ _
  subst p
  constructor
  · have ho : IsOpen ({z} : Set Z) := by
      rw [eq_univ_of_forall (fun a ↦ show a ∈ ({z} : Set Z) from Subsingleton.elim a z)]
      exact isOpen_univ
    simpa using (low_open (T := U ⊕ V)).isOpenMap _ ho
  intro hc
  have := (across z (Sum.inl (Classical.arbitrary U))).mem_closed hc (mem_singleton _)
  contradiction

/-- Two disjoint closed arms above a common point prevent normality. -/
theorem not_normal : ¬NormalSpace (End Z (U ⊕ V)) := by
  intro h
  have hl : IsClosedEmbedding (high ∘ Sum.inl : U → End Z (U ⊕ V)) := high_closed.comp .inl
  have hr : IsClosedEmbedding (high ∘ Sum.inr : V → End Z (U ⊕ V)) := high_closed.comp .inr
  obtain ⟨_, _, hu, hv, hf, hg, he⟩ := normal_separation hl.isClosed_range hr.isClosed_range
    (arms_disjoint Z U V)
  let z := Classical.arbitrary Z
  exact disjoint_left.mp he ((across z _).mem_open hu (hf (mem_range_self (Classical.arbitrary U))))
    ((across z _).mem_open hv (hg (mem_range_self (Classical.arbitrary V))))

end TopologyByExample.GenericRoot
