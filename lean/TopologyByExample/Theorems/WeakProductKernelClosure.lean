/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductKernelBlocks
public import Mathlib.Order.UpperLower.Basic

/-!
# Covering the closure at each limit of the recursion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Kernel

open Patrakeev
open Cardinal hiding univ

variable {X J : Type} [LinearOrder J] {U : X → Set X} {Y : Set X}
variable [TopologicalSpace X] {K : J → Cardinal.{0}} {D : J → Set X}

/-- At a limit segment the assigned neighbourhoods already contain its closure. -/
def Limits (U : X → Set X) (D : J → Set X) : Prop :=
  ∀ S : Set J, IsLowerSet S → S.Nonempty → (∀ i ∈ S, ∃ j ∈ S, i < j) →
    closure (segment D S) ⊆ covered U (segment D S)

theorem earlier (h : Blocks U Y K D) {i j : J} {y z : X} (hy : y ∈ D i) (hz : z ∈ D j)
    (hu : z ∈ U y) : j ≤ i := by
  by_contra! hij
  exact (h.fresh j hz).2 (mem_iUnion₂.mpr
    ⟨y, mem_segment.mpr ⟨i, hij, hy⟩, hu⟩)

theorem bounded_closure (h : Blocks U Y K D) (ho : ∀ x, IsOpen (U x))
    (hl : Limits U D) {S : Set J} (hs : IsLowerSet S)
    {x : X} (hx : x ∈ closure (segment D S \ {x})) :
    ∃ i ∈ S, x ∈ closure (segment D (Iic i) \ {x}) := by
  obtain ⟨_, ⟨hy, -⟩⟩ := closure_nonempty_iff.mp ⟨x, hx⟩
  obtain ⟨j, hj, -⟩ := mem_segment.mp hy
  by_cases hn : ∀ i ∈ S, ∃ j ∈ S, i < j
  · obtain ⟨y, hyd, hyu⟩ := mem_iUnion₂.mp (hl S hs ⟨j, hj⟩ hn
      (closure_mono sdiff_subset hx))
    obtain ⟨i, hi, hy⟩ := mem_segment.mp hyd
    refine ⟨i, hi, mem_closure_iff.mpr fun V hv hxv ↦ ?_⟩
    obtain ⟨z, ⟨hzv, hzu⟩, hzd, hz⟩ :=
      mem_closure_iff.mp hx _ (hv.inter (ho y)) ⟨hxv, hyu⟩
    obtain ⟨k, -, hzk⟩ := mem_segment.mp hzd
    exact ⟨z, hzv, mem_segment.mpr ⟨k, earlier h hy hzk hzu, hzk⟩, hz⟩
  push Not at hn
  obtain ⟨i, hi, hmax⟩ := hn
  have ht : S ⊆ Iic i := fun k hk ↦ hmax k hk
  exact ⟨i, hi, closure_mono (sdiff_subset_sdiff_left (segment_mono D ht)) hx⟩

theorem discrete [WellFoundedLT J] (h : Blocks U Y K D) (ho : ∀ x, IsOpen (U x))
    (hl : Limits U D) : IsClosedDiscrete (⋃ i, D i) := by
  have hseg (i : J) : IsClosedDiscrete (segment D (Iic i)) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have he : segment D (Iic i) ⊆ segment D (Iio i) ∪ D i := by
        intro x hx
        obtain ⟨j, hj, hm⟩ := mem_segment.mp hx
        rcases (show j ≤ i from hj).eq_or_lt with rfl|hlt
        · exact Or.inr hm
        exact Or.inl (mem_segment.mpr ⟨j, hlt, hm⟩)
      have hi : IsClosedDiscrete (segment D (Iio i)) := by
        intro x hx
        obtain ⟨j, hj, hx⟩ := bounded_closure h ho hl (IsLowerSet.Iio i) hx
        exact ih j hj x hx
      exact (hi.union (h.closed i)).mono he
  rw [← segment_univ]
  intro x hx
  obtain ⟨i, -, hx⟩ := bounded_closure h ho hl isLowerSet_univ hx
  exact hseg i x hx

end Kernel

end TopologyByExample.WeakProduct
