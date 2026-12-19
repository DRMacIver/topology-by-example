/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.Tactic.TypeStar

/-!
# Compact supports for finitely many relations

Given finitely many loop classes, collect representatives and the homotopies
witnessing their products inside a single compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FreeCharts

/-- A finite part of the multiplication table of the fundamental group can be
realised by loops and homotopies all supported in a single compact set. -/
theorem finite_relations {X : Type*} [TopologicalSpace X] (x : X)
    (S : Finset (FundamentalGroup X x)) :
    ∃ (p : FundamentalGroup X x → Path x x) (K : Set X), IsCompact K ∧
      (∀ a, FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (p a)) = a) ∧
      (∀ a ∈ S, ∀ t, p a t ∈ K) ∧
      ∀ a ∈ S, ∀ b ∈ S, a * b ∈ S →
        ∃ H : Path.Homotopy (p (a * b)) ((p b).trans (p a)), ∀ z, H z ∈ K := by
  choose p hp using fun a : FundamentalGroup X x ↦
    Path.Homotopic.Quotient.mk_surjective a.toPath
  have rel (a b : FundamentalGroup X x) :
      (p (a * b)).Homotopic ((p b).trans (p a)) := by
    apply Path.Homotopic.Quotient.eq.mp
    rw [hp, Path.Homotopic.Quotient.mk_trans, hp, hp]
    rfl
  let H (a b : FundamentalGroup X x) := Classical.choice (rel a b)
  refine ⟨p, (⋃ a ∈ S, range (p a)) ∪ (⋃ a ∈ S, ⋃ b ∈ S, range (H a b)), ?_,
    fun a ↦ congrArg FundamentalGroup.fromPath (hp a), ?_, ?_⟩
  · exact (S.isCompact_biUnion fun a _ ↦ isCompact_range (p a).continuous).union
      (S.isCompact_biUnion fun a _ ↦ S.isCompact_biUnion fun b _ ↦
        isCompact_range (H a b).continuous)
  · exact fun a ha t ↦ Or.inl (mem_iUnion₂.mpr ⟨a, ha, mem_range_self t⟩)
  · exact fun a ha b hb _ ↦ ⟨H a b, fun z ↦ Or.inr
      (mem_iUnion₂.mpr ⟨a, ha, mem_iUnion₂.mpr ⟨b, hb, mem_range_self z⟩⟩)⟩

end TopologyByExample.FreeCharts
