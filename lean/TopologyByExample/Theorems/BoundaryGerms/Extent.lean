/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Closed
public import TopologyByExample.Theorems.TinyBundle026
import Mathlib.Tactic.TypeStar

/-!
# Countable extent under duplication on compact open patches

Local injectivity suffices to push countable extent forward
along a continuous surjection. For the converse test a closed
discrete set on each of the two original spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped Filter

/-- A continuous locally injective surjection takes spaces of countable
extent to spaces of countable extent. -/
theorem extent_image {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hc : Continuous f) (hs : Surjective f)
    (hl : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ InjOn f U)
    (h : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro s hu
  have hn : ¬ (f ⁻¹' s).Countable := fun ht ↦ hu
    ((ht.image f).mono (image_preimage_eq s hs).symm.subset)
  obtain ⟨x, hx⟩ := h _ hn
  obtain ⟨U, ho, hm, hi⟩ := hl x
  refine ⟨f x, accPt_iff_nhds.mpr fun V hv ↦ ?_⟩
  obtain ⟨y, ⟨⟨hy, hz⟩, he⟩, hd⟩ := accPt_iff_nhds.mp hx _
    (inter_mem (ho.mem_nhds hm) (hc.tendsto x hv))
  exact ⟨f y, ⟨hz, he⟩, fun h ↦ hd (hi hy hm h)⟩

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] [T2Space M]
    (D : Attachment P M)

theorem local_injection (z : D.Space) :
    ∃ U, IsOpen U ∧ z ∈ U ∧ InjOn D.project U := by
  obtain ⟨K, m, rfl⟩ := D.covers z
  refine ⟨_, (D.opened K).isOpen_range, mem_range_self m, ?_⟩
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ he
  rw [D.section_chart, D.section_chart] at he
  exact congrArg _ he

theorem countable_extent :
    (∀ s : Set D.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔
      (∀ s : Set M, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∧
      (∀ s : Set P, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  constructor
  · intro h
    exact ⟨extent_image D.continuous_project D.section_old.surjective D.local_injection h,
      countableExtent_of_isClosedEmbedding D.closed_extra h⟩
  rintro ⟨hm, hp⟩
  apply countableExtent_iff.mpr
  intro s hc hd
  have ho := countableExtent_iff.mp hm (D.old ⁻¹' s)
    (hc.preimage D.old_open.continuous)
    (hd.preimage D.old_open.continuous.continuousOn D.old_open.injective)
  have he := countableExtent_iff.mp hp (D.extra ⁻¹' s)
    (hc.preimage D.continuous_extra)
    (hd.preimage D.continuous_extra.continuousOn D.extra_injective)
  refine ((ho.image D.old).union (he.image D.extra)).mono ?_
  rintro (m | x) h
  · exact .inl ⟨m, h, rfl⟩
  exact .inr ⟨x, h, rfl⟩

end Attachment

end TopologyByExample.BoundaryGerms
