/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.StronglyConnectedCovering

/-!
# Focal points and open covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample.HasFocalPoint

variable {X : Type*} [TopologicalSpace X]

/-- A closed point meets every point closure in an ultraconnected space. -/
theorem of_ultraconnected_closed [UltraconnectedSpace X] [HasClosedPoint X] :
    HasFocalPoint X := by
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine ⟨p, fun x ↦ ?_⟩
  obtain ⟨z, hxz, hpz⟩ := UltraconnectedSpace.exists_specializes x p
  exact (mem_singleton_iff.mp (hpz.mem_closed hp (mem_singleton p))) ▸ hxz

/-- Always select the member containing the focal point. -/
theorem markovRothberger [h : HasFocalPoint X] : CoverGames.Wins .point .one .current X := by
  obtain ⟨p, hp⟩ := h.out
  exact CoverGames.markov_of_sequence (fun _ ↦ p)
    fun x ↦ ⟨0, fun _ hu hx ↦ (hp x).mem_open hu hx⟩

private theorem ultra_of_univ
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ → univ ∈ U) :
    UltraparacompactSpace X := by
  refine ⟨fun U ho hc ↦ ⟨fun _ ↦ {univ}, fun _ ↦ ?_, ?_⟩⟩
  · refine ⟨?_, sUnion_singleton _, ?_⟩
    · rintro _ rfl
      exact isOpen_univ
    · rintro _ rfl
      exact ⟨univ, h U ho hc, subset_rfl⟩
  · exact fun _ _ ha _ hb ↦ (mem_singleton_iff.mp ha.1).trans (mem_singleton_iff.mp hb.1).symm

/-- A cover member containing a focal point is the whole space. -/
theorem ultraparacompact [h : HasFocalPoint X] : UltraparacompactSpace X := by
  obtain ⟨p, hp⟩ := iff_unique_nhds.mp h
  apply ultra_of_univ
  intro U ho hc
  obtain ⟨u, hu, hpu⟩ := Refinements.member hc p
  rwa [← hp u ((ho u hu).mem_nhds hpu)]

/-- A nonempty member of the shrinking is dense. -/
theorem ultra_of_shrinking_hyperconnected [ShrinkingSpace X] [PreirreducibleSpace X] :
    UltraparacompactSpace X := by
  rcases isEmpty_or_nonempty X with he | hn
  · exact ⟨fun _ _ _ ↦ ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp,
      eq_univ_of_forall fun y ↦ isEmptyElim y, by simp⟩,
      fun x ↦ isEmptyElim x⟩⟩
  apply ultra_of_univ
  obtain ⟨x⟩ := hn
  intro U ho hc
  obtain ⟨W, hW, hcov⟩ := ShrinkingSpace.shrink U ho hc
  obtain ⟨u, hu, hxu⟩ := hcov x
  obtain ⟨hop, hsub⟩ := hW u hu
  rw [(hop.dense ⟨x, hxu⟩).closure_eq, univ_subset_iff] at hsub
  rwa [← hsub]

private theorem of_univ
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ → univ ∈ U) :
    HasFocalPoint X := by
  by_contra hn
  have hmiss (p : X) : ∃ x : X, ¬x ⤳ p := by
    by_contra! ha
    exact hn ⟨p, ha⟩
  have hall := h {u | IsOpen u ∧ u ≠ univ} (fun _ hu ↦ hu.1)
    (eq_univ_of_forall fun p ↦ by
      obtain ⟨x, hx⟩ := hmiss p
      exact mem_sUnion.mpr ⟨(closure {x})ᶜ, ⟨isClosed_closure.isOpen_compl,
        fun he ↦ (he.symm ▸ mem_univ x : x ∈ (closure {x})ᶜ)
          (subset_closure (mem_singleton x))⟩,
        fun hp ↦ hx (specializes_iff_mem_closure.mpr hp)⟩)
  exact hall.2 rfl

/-- In an ultraconnected space a shrinking cannot cover by proper open sets. -/
theorem of_ultraconnected_shrinking [UltraconnectedSpace X] [ShrinkingSpace X]
    (hne : ¬IsEmpty X) : HasFocalPoint X := by
  have := not_isEmpty_iff.mp hne
  exact of_univ SatM.univ_mem_of_ultraconnected_shrinking

/-- A disjoint open cover of a nonempty connected space contains the whole space. -/
theorem of_ultraparacompact_connected [h : UltraparacompactSpace X] [PreconnectedSpace X]
    (hne : ¬IsEmpty X) : HasFocalPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  apply of_univ
  intro U ho hc
  obtain ⟨V, hV, hd⟩ := h.refineCover U ho hc
  obtain ⟨v, hv, hx⟩ := Refinements.member (hV 0).cover x
  have hclosed : IsClosed v := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hy
    obtain ⟨w, hw, hyw⟩ := Refinements.member (hV 0).cover y
    exact ⟨w, fun z hzw hzv ↦ hy ((hd z ⟨hw, hzw⟩ ⟨hv, hzv⟩) ▸ hyw),
      (hV 0).isOpen w hw, hyw⟩
  obtain ⟨u, hu, hsub⟩ := (hV 0).refines v hv
  rw [IsClopen.eq_univ ⟨hclosed, (hV 0).isOpen v hv⟩ ⟨x, hx⟩, univ_subset_iff] at hsub
  rwa [← hsub]

end TopologyByExample.HasFocalPoint
