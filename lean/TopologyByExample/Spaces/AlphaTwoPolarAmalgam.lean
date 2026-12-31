/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoPolarBasic
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Amalgamating sequences along an almost increasing chain

For the second alpha property it is enough for every infinite member
of the ideal to meet one layer infinitely. For the first property use
almost containment in a layer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.PolarGap

open TwoSidedGap

/-- The amalgamation test for an ideal of converging sets. -/
def Amalgam (I : IdealPoint.System ℕ) (k : Kind) : Prop :=
  ∀ S : ℕ → Set ℕ, (∀ n, (S n).Infinite ∧ I.Small (S n)) →
    ∃ A ⊆ ⋃ n, S n, A.Infinite ∧ I.Small A ∧ Captures S A k

theorem Amalgam.two {I : IdealPoint.System ℕ} (h : Amalgam I .one) : Amalgam I .two := by
  intro S hs
  obtain ⟨A,ha,hi,hd,hc⟩ := h S hs
  refine ⟨A,ha,hi,hd,fun n ↦ ?_⟩
  exact (hs n).1.inter_of_finite_sdiff (t := A) (hc n)

variable (G : Data)

theorem layer_bound (a : ℕ → OmegaOne) : ∃ b, ∀ n, a n ≤ b := by
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  exact ⟨b,fun n ↦ hb (mem_range_self _)⟩

theorem two_by_layers (i : Bool) (I : IdealPoint.System ℕ)
    (hl : ∀ a, I.Small (G.layer i a))
    (h : ∀ S : Set ℕ, S.Infinite → I.Small S → ∃ a, (S ∩ G.layer i a).Infinite) :
    Amalgam I .two := by
  intro S hs
  choose a ha using fun n ↦ h (S n) (hs n).1 (hs n).2
  obtain ⟨b,hb⟩ := layer_bound a
  let A := (⋃ n, S n) ∩ G.layer i b
  have he (n) : (S n ∩ A).Infinite := by
    refine ((ha n).sdiff (G.mono i (hb n))).mono ?_
    intro x hx
    exact ⟨hx.1.1,mem_iUnion.mpr ⟨n,hx.1.1⟩,by_contra fun hn ↦ hx.2 ⟨hx.1.2,hn⟩⟩
  exact ⟨A,inter_subset_left,(he 0).mono inter_subset_right,
    I.mono inter_subset_right (hl _),he⟩

theorem one_by_layers (i : Bool) (I : IdealPoint.System ℕ)
    (hl : ∀ a, I.Small (G.layer i a))
    (h : ∀ S : Set ℕ, I.Small S → ∃ a, (S \ G.layer i a).Finite) :
    Amalgam I .one := by
  intro S hs
  choose a ha using fun n ↦ h (S n) (hs n).2
  obtain ⟨b,hb⟩ := layer_bound a
  let A := (⋃ n, S n) ∩ G.layer i b
  have he (n) : (S n \ A).Finite := by
    refine ((ha n).union (G.mono i (hb n))).subset ?_
    intro x hx
    by_cases h : x ∈ G.layer i (a n)
    · exact .inr ⟨h,fun ht ↦ hx.2 ⟨mem_iUnion.mpr ⟨n,hx.1⟩,ht⟩⟩
    · exact .inl ⟨hx.1,h⟩
  refine ⟨A,inter_subset_left,?_,I.mono inter_subset_right (hl _),he⟩
  exact ((hs 0).1.inter_of_finite_sdiff (he 0)).mono inter_subset_right

end TopologyByExample.Alpha.PolarGap
