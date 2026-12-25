/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Convex.Basic
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic

/-!
# Continuous images of convex compact sets are locally connected

We call a closed set nice if it is connected im kleinen at each of its points. Continuous images of
convex compact sets are nice, and so are finite unions of nice sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

variable {Z E : Type*} [TopologicalSpace Z] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A closed set which is connected im kleinen. -/
@[expose] public def Nice (A : Set Z) : Prop :=
  IsClosed A ∧ ∀ x ∈ A, ∀ U ∈ 𝓝 x,
    ∃ V ⊆ U, V ⊆ A ∧ V ∈ 𝓝[A] x ∧ IsPreconnected V ∧ x ∈ V

public theorem Nice.union {A B : Set Z} (hA : Nice A) (hB : Nice B) : Nice (A ∪ B) := by
  have key : ∀ {A B : Set Z}, Nice A → Nice B → ∀ x ∈ A, ∀ U ∈ 𝓝 x,
      ∃ V ⊆ U, V ⊆ A ∪ B ∧ V ∈ 𝓝[A ∪ B] x ∧ IsPreconnected V ∧ x ∈ V := by
    intro A B hA hB x hx U hU
    obtain ⟨V, hVU, hVA, hV, hVc, hxV⟩ := hA.2 x hx U hU
    by_cases h : x ∈ B
    · obtain ⟨W, hWU, hWB, hW, hWc, hxW⟩ := hB.2 x h U hU
      refine ⟨V ∪ W, union_subset hVU hWU, union_subset_union hVA hWB, ?_,
        hVc.union x hxV hxW hWc, Or.inl hxV⟩
      rw [nhdsWithin_union]
      exact ⟨mem_of_superset hV subset_union_left, mem_of_superset hW subset_union_right⟩
    · refine ⟨V, hVU, hVA.trans subset_union_left, ?_, hVc, hxV⟩
      rw [nhdsWithin_union]
      refine ⟨hV, ?_⟩
      rw [notMem_closure_iff_nhdsWithin_eq_bot.1 (hB.1.closure_eq.symm ▸ h)]
      exact mem_bot
  refine ⟨hA.1.union hB.1, fun x hx U hU ↦ ?_⟩
  rcases hx with hx | hx
  · exact key hA hB x hx U hU
  · rw [union_comm]
    exact key hB hA x hx U hU

public theorem nice_image [T2Space Z] {P : Set E} (hP : IsCompact P) (hPc : Convex ℝ P)
    {f : E → Z} (hf : ContinuousOn f P) : Nice (f '' P) := by
  refine ⟨(hP.image_of_continuousOn hf).isClosed, ?_⟩
  rintro _ ⟨p, hp, rfl⟩ U hU
  have h1 : ∀ q : {q // q ∈ P ∧ f q = f p}, ∃ r > 0, ∀ w ∈ P ∩ Metric.ball q.val r, f w ∈ U := by
    rintro ⟨q, hq, hqp⟩
    have h2 : f ⁻¹' U ∈ 𝓝[P] q := hf q hq (by rwa [hqp])
    obtain ⟨r, hr, h3⟩ := Metric.mem_nhdsWithin_iff.1 h2
    exact ⟨r, hr, fun w hw ↦ h3 ⟨hw.2, hw.1⟩⟩
  choose r hr hrU using h1
  let O : Set E := ⋃ q, Metric.ball q.val (r q)
  have hO : IsOpen O := isOpen_iUnion fun q ↦ Metric.isOpen_ball
  refine ⟨⋃ q : {q // q ∈ P ∧ f q = f p}, f '' (P ∩ Metric.ball q.val (r q)), ?_,
    iUnion_subset fun q ↦ image_mono inter_subset_left, ?_, ?_, ?_⟩
  · rw [iUnion_subset_iff]
    rintro q _ ⟨w, hw, rfl⟩
    exact hrU q w hw
  · have h2 : IsClosed (f '' (P \ O)) :=
      ((hP.diff hO).image_of_continuousOn (hf.mono sdiff_subset)).isClosed
    refine mem_nhdsWithin.2 ⟨(f '' (P \ O))ᶜ, h2.isOpen_compl, ?_, ?_⟩
    · rintro ⟨w, ⟨hw, hwO⟩, h3⟩
      exact hwO (mem_iUnion.2 ⟨⟨w, hw, h3⟩, Metric.mem_ball_self (hr _)⟩)
    · rintro _ ⟨h3, w, hw, rfl⟩
      have h4 : w ∈ O := by_contra fun h ↦ h3 ⟨w, ⟨hw, h⟩, rfl⟩
      obtain ⟨q, hq⟩ := mem_iUnion.1 h4
      exact mem_iUnion.2 ⟨q, w, ⟨hw, hq⟩, rfl⟩
  · refine isPreconnected_iUnion ⟨f p, mem_iInter.2 fun q ↦
      ⟨q.val, ⟨q.property.1, Metric.mem_ball_self (hr q)⟩, q.property.2⟩⟩ fun q ↦ ?_
    exact (hPc.inter (convex_ball _ _)).isPreconnected.image _ (hf.mono inter_subset_left)
  · exact mem_iUnion.2 ⟨⟨p, hp, rfl⟩, p, ⟨hp, Metric.mem_ball_self (hr _)⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.SineLoop
