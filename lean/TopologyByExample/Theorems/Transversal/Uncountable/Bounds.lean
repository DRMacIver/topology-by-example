/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Negative
public import TopologyByExample.Theorems.Transversal.Uncountable.Power
public import TopologyByExample.Theorems.Transversal.Uncountable.Full
public import TopologyByExample.Theorems.Transversal.Paths.Spectrum
public import TopologyByExample.Theorems.Transversal.Grid.Power
import TopologyByExample.Theorems.Transversal.Embedding
import all TopologyByExample.Theorems.Transversal.Basic
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Passing to smaller and larger exponents

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

open Cardinal hiding univ
open CardinalCharacteristics

/-- For a smaller exponent, restrict to a subspace of the given power. -/
theorem of_power {I J X : Type} [TopologicalSpace X]
    (h : PartialTransversalDichotomy (I → X)) (hle : #J ≤ #I) :
    PartialTransversalDichotomy (J → X) := by
  cases isEmpty_or_nonempty J with
  | inl hem =>
    constructor
    intro x s hs
    exact ((hs 0).2.1 (toFinite _)).elim
  | inr hne =>
    let e := hle.some
    let f (t : J → X) (i : I) := t (invFun e i)
    let g (s : I → X) (j : J) := s (e j)
    have hl : LeftInverse g f :=
      fun t ↦ funext fun j ↦ congrArg t (leftInverse_invFun e.injective j)
    exact h.of_embedding (hl.isEmbedding (continuous_pi fun j ↦ continuous_apply (e j))
      (continuous_pi fun i ↦ continuous_apply (invFun e i)))

namespace Model

variable {I : Type} (M : Model I)

theorem partial_base : PartialTransversalDichotomy M.X := by
  let e (x : M.X) (_ : ℕ) := x
  have h : LeftInverse (fun t : ℕ → M.X ↦ t 0) e := fun _ ↦ rfl
  exact M.partial_nat.of_embedding (h.isEmbedding (continuous_apply _)
    (continuous_pi fun _ ↦ continuous_id))

/-- When the index set is of size ℵ₁ the partial dichotomy holds in
exactly the powers with countably many coordinates. -/
theorem partial_iff (hi : #I = ℵ₁) (J : Type) :
    PartialTransversalDichotomy (J → M.X) ↔ #J < ℵ₁ := by
  refine ⟨fun h ↦ ?_, fun h ↦ of_power M.partial_nat ((lt_aleph_one_iff.mp h).trans_eq mk_nat.symm)⟩
  by_contra hn
  exact M.not_partial_at ((of_power h (hi.trans_le (le_of_not_gt hn))).out _)

end Model

/-- If the bounding number is small then the first of the two path
spaces already gives the correct threshold. -/
theorem first_iff (hb : boundingNumber = ℵ₁) (I : Type) :
    PartialTransversalDichotomy (I → First) ↔ #I < ℵ₁ := by
  have : Infinite First := Infinite.of_injective (fun n : ℕ ↦ ((origin.1, n) : First))
    fun _ _ h ↦ congrArg Prod.snd h
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · exact lt_of_not_ge fun he ↦ (Grid.failure_power (hb.trans_le he)).2 h
  have : Countable I := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
  exact (first_countable_power I).2

end TopologyByExample.Alpha.Transversal.UncountableCutoff
