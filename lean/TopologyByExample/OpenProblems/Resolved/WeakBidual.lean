/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Theorems.Banach.Reflexivity.BidualKSigma

/-!
# The bidual question for weakly compactly generated spaces

In TBE-OP-1444 the canonical image is always Borel and Kσδ if the space
is weakly compactly generated. This includes all separable and all
reflexive spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set NormedSpace
open TopologyByExample.Banach TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Resolved.WeakBanachPowers

/-- In a Hausdorff space every Kσδ subset is Borel. -/
theorem isBorelSet_of_isKSigmaDeltaSet {X : Type*} [TopologicalSpace X] [T2Space X]
    {s : Set X} (hs : IsKSigmaDeltaSet s) : IsBorelSet s := by
  obtain ⟨K, hK, rfl⟩ := hs
  intro S ho hc hu
  have h (n : ℕ) : (⋃ m, K n m) ∈ S := by
    refine hu _ fun m ↦ ?_
    simpa only [compl_compl] using hc _ (ho _ (hK n m).isClosed.isOpen_compl)
  simpa only [compl_iUnion, compl_iInter, compl_compl] using hc _ (hu _ fun n ↦ hc _ (h n))

/-- The weak-star topology used in TBE-OP-1444 is Mathlib's weak dual topology. -/
theorem weakStarTop_eq (V : Type*) [NormedAddCommGroup V] [NormedSpace ℝ V] :
    weakStarTop V = inferInstanceAs (TopologicalSpace (WeakDual ℝ V)) := by
  change _ = TopologicalSpace.induced (fun f : V →L[ℝ] ℝ ↦ fun x ↦ f x) Pi.topologicalSpace
  simp only [Pi.topologicalSpace, induced_iInf, induced_compose, weakStarTop]
  rfl

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- The bidual image in TBE-OP-1444 is Kσδ for a weakly compactly generated space. -/
theorem op1444_isKSigmaDeltaSet_of_weaklyCompactlyGenerated (h : IsWeaklyCompactlyGenerated E) :
    @IsKSigmaDeltaSet _ (weakStarTop (E →L[ℝ] ℝ))
      {Φ | ∃ x : E, ∀ f : E →L[ℝ] ℝ, Φ f = f x} := by
  rw [weakStarTop_eq]
  obtain ⟨K, hc, he⟩ := h.exists_compact_iInter_iUnion_bidual
  refine ⟨K, hc, Eq.trans ?_ he⟩
  ext Φ
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨toWeakSpace ℝ E x, ContinuousLinearMap.ext fun f ↦ (hx f).symm⟩
  · rintro ⟨x, rfl⟩
    exact ⟨(toWeakSpace ℝ E).symm x, fun _ ↦ rfl⟩

/-- The Borel condition in TBE-OP-1444 holds for every weakly compactly generated space. -/
theorem op1444_isBorelSet_of_weaklyCompactlyGenerated (h : IsWeaklyCompactlyGenerated E) :
    @IsBorelSet _ (weakStarTop (E →L[ℝ] ℝ))
      {Φ | ∃ x : E, ∀ f : E →L[ℝ] ℝ, Φ f = f x} :=
  by
    have hk := op1444_isKSigmaDeltaSet_of_weaklyCompactlyGenerated h
    rw [weakStarTop_eq] at hk ⊢
    exact isBorelSet_of_isKSigmaDeltaSet (X := WeakDual ℝ (StrongDual ℝ E)) hk

/-- Any witness to TBE-OP-1444 must fail to be weakly compactly generated. -/
theorem op1444_excludes_weaklyCompactlyGenerated
    (h : TalagrandBanachBorelInBidualNotKSigmaDelta) :
    ∃ (V : Type) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V),
      CompleteSpace V ∧ ¬ IsWeaklyCompactlyGenerated V ∧
        @IsBorelSet _ (weakStarTop (V →L[ℝ] ℝ))
          {Φ | ∃ x : V, ∀ f : V →L[ℝ] ℝ, Φ f = f x} ∧
        ¬ @IsKSigmaDeltaSet _ (weakStarTop (V →L[ℝ] ℝ))
          {Φ | ∃ x : V, ∀ f : V →L[ℝ] ℝ, Φ f = f x} := by
  obtain ⟨V, inst, inst', hc, hb, hs⟩ := h
  exact ⟨V, inst, inst', hc, fun hw ↦ hs (op1444_isKSigmaDeltaSet_of_weaklyCompactlyGenerated hw),
    hb, hs⟩

end TopologyByExample.OpenProblems.Resolved.WeakBanachPowers
