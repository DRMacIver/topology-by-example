/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Thin
public import TopologyByExample.Theorems.FibreInterpolation.Projection

/-!
# Narrow local choices and a common cover for all transitions

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace

variable {X B : Type*} [MetricSpace X] [MetricSpace B] {ι : Type*}
  {d e : Projection X B} {H R : Set (X × X)} {ε : ℝ}

/-- A family of narrow relations, with closed sets certifying where they are usable. -/
structure Choices (d e : Projection X B) (H R : Set (X × X)) (ε : ℝ)
    (V : ι → Set B) (T : ι → Set (X × X)) : Prop where
  /-- Each relation is a narrow refinement. -/
  thin : ∀ i, Thin H R ε (T i)
  /-- The validity sets are closed. -/
  closed : ∀ i, IsClosed (V i)
  /-- Validity means a graph exists above each point. -/
  valid : ∀ i, ∀ b ∈ V i, Admits (d.part b) (e.part b) (T i)
  /-- The interiors cover the quotient. -/
  covers : ∀ b, ∃ i, b ∈ interior (V i)

theorem finite_choices [CompactSpace B] (hH : Prescribed d e H) (hp : H ⊆ R)
    (hr : IsOpen R) (ha : ∀ b, Admits (d.part b) (e.part b) R)
    (hε : 0 < ε) : ∃ (s : Finset B) (V : s → Set B) (T : s → Set (X × X)),
      Choices d e H R ε V T := by
  choose T ht hu using fun b ↦ hH.thin hp (ha b) hr hε
  choose V hv hc hh using fun b ↦ exists_mem_nhds_isClosed_subset
    ((d.admits_open e (ht b).opened).mem_nhds (show b ∈ _ from hu b))
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun b ↦ interior (V b))
    (fun _ ↦ isOpen_interior)
    (fun b _ ↦ mem_iUnion.mpr ⟨b, mem_interior_iff_mem_nhds.mpr (hv b)⟩)
  refine ⟨s, fun i ↦ V i.val, fun i ↦ T i.val, fun i ↦ ht i, fun i ↦ hc i,
    fun i _ hb ↦ hh i hb, fun b ↦ ?_⟩
  obtain ⟨i, hi, hb⟩ := mem_iUnion₂.mp (hs (mem_univ b))
  exact ⟨⟨i, hi⟩, hb⟩

variable {V : ι → Set B} {T : ι → Set (X × X)} [CompactSpace X] [ConnectedSpace X]

/-- Around a point of the quotient, prepare one working relation and a transition for
each pair of relations whose closed validity sets can meet there. -/
theorem Choices.prepare [Finite ι] (h : Choices d e H R ε V T)
    (b : B) : ∃ (j : ι) (U : Set B), IsOpen U ∧ b ∈ U ∧ U ⊆ V j ∧
      ∀ i k, (U ∩ (V i ∩ V k)).Nonempty →
        ∃ O, IsOpen O ∧ ∀ c ∈ U, Switchable (d.part c) (e.part c) O (T i) (T k) := by
  have pair (i k) : ∃ W : Set B, IsOpen W ∧ b ∈ W ∧
      ((W ∩ (V i ∩ V k)).Nonempty →
        ∃ O, IsOpen O ∧ ∀ c ∈ W, Switchable (d.part c) (e.part c) O (T i) (T k)) := by
    by_cases hmem : b ∈ V i ∩ V k
    · obtain ⟨O, ho, hh⟩ := d.switch_near e (h.thin i).opened (h.thin k).opened
        (h.valid i b hmem.1) (h.valid k b hmem.2)
      obtain ⟨W, hw, hw', hb⟩ := mem_nhds_iff.mp hh
      exact ⟨W, hw', hb, fun _ ↦ ⟨O, ho, fun _ hc ↦ hw hc⟩⟩
    · exact ⟨_, ((h.closed i).inter (h.closed k)).isOpen_compl, hmem,
        fun ⟨_, hl, hr⟩ ↦ (hl hr).elim⟩
  choose W hw hb hs using pair
  obtain ⟨j, hj⟩ := h.covers b
  refine ⟨j, interior (V j) ∩ ⋂ i, ⋂ k, W i k, isOpen_interior.inter
    (isOpen_iInter_of_finite fun _ ↦ isOpen_iInter_of_finite fun _ ↦ hw _ _),
    ⟨hj, mem_iInter₂.mpr hb⟩, fun _ hc ↦ interior_subset hc.1, ?_⟩
  rintro i k ⟨x, ⟨-, hx⟩, hx'⟩
  obtain ⟨O, ho, ho'⟩ := hs i k ⟨x, mem_iInter₂.mp hx i k, hx'⟩
  exact ⟨O, ho, fun c hc ↦ ho' c (mem_iInter₂.mp hc.2 i k)⟩

end TopologyByExample.FibreInterpolation
