/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteDependence
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SparseTwin042

/-!
# Clopen separation of disjoint zero sets in arbitrary products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

variable {I : Type} {Y : I → Type} [∀ i, TopologicalSpace (Y i)]
  [∀ i, SecondCountableTopology (Y i)] [∀ i, ZeroDimensionalSpace (Y i)]

/-- A common countable set of coordinates detects both zero sets. -/
theorem strongly_zero : StronglyZeroDimensionalSpace (∀ i, Y i) := by
  classical
  constructor
  rintro A B ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩ hd
  cases isEmpty_or_nonempty (∀ i, Y i) with
  | inl h => exact ⟨∅, isClopen_empty, fun x ↦ isEmptyElim x, fun x ↦ isEmptyElim x⟩
  | inr h =>
    obtain ⟨b⟩ := h
    obtain ⟨F, hF, he⟩ := depends hf
    obtain ⟨G, hG, he'⟩ := depends hg
    let J := F ∪ G
    have : Countable J := (hF.union hG).to_subtype
    let p (x : ∀ i, Y i) (j : J) := x j.val
    let s (z : ∀ j : J, Y j) (i : I) := if h : i ∈ J then z ⟨i, h⟩ else b i
    have hp : Continuous p := continuous_pi fun j ↦ continuous_apply j.val
    have hs : Continuous s := by
      apply continuous_pi
      intro i
      by_cases hi : i ∈ J
      · simp only [s, dite_eq_left hi]
        exact continuous_apply _
      · simp only [s, dite_eq_right hi]
        exact continuous_const
    have hsp (x : ∀ i, Y i) (i : I) (hi : i ∈ J) : x i = s (p x) i := by
      simp [p, s, hi]
    have : ZeroDimensionalSpace (∀ j : J, Y j) :=
      OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
    have hu : UltranormalSpace (∀ j : J, Y j) :=
      not_not.mp (ForbiddenTriples.f7_1 _ ultra_of_zero_lindelof)
    obtain ⟨U, hc, ha, hb⟩ := hu.out _ _
      ((isClosed_singleton.preimage hf).preimage hs)
      ((isClosed_singleton.preimage hg).preimage hs) (hd.preimage s)
    refine ⟨p ⁻¹' U, hc.preimage hp, ?_, ?_⟩
    · intro x hx
      apply ha
      change f (s (p x)) = 0
      rwa [← he x _ (fun i hi ↦ hsp x i (Or.inl hi))]
    · intro x hx
      apply hb
      change g (s (p x)) = 0
      rwa [← he' x _ (fun i hi ↦ hsp x i (Or.inr hi))]

end TopologyByExample.WideDiscrete
