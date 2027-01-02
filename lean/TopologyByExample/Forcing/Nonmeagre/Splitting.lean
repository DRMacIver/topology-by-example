/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Nonmeagre.Basic
import TopologyByExample.Forcing.MillerModels.SparseHitting

/-!
# Splitting countably many sets at once

We code a sequence of subsets of the natural numbers by a set of pairs,
as for `OmegaHittingIn`. The same member of the family must split every row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Nonmeagre

/-- Each sequence of infinite subsets of `ω` in `V` has a simultaneous splitter in `K`. -/
def OmegaSplittingIn (V : Set ZFSet.{u}) (K : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
    ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D) →
      ∃ A ∈ K, ∀ n ∈ ZFSet.omega,
        (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D ∧ i ∈ A) ∧
        (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D ∧ i ∉ A)

variable {V : Set ZFSet.{u}} {K : ZFSet.{u}}

/-- A simultaneous splitter meets each row in infinitely many points. -/
theorem OmegaSplittingIn.omegaHittingIn (h : OmegaSplittingIn V K) : OmegaHittingIn V K := by
  intro D hD hd
  obtain ⟨A, hA, ha⟩ := h D hD hd
  exact ⟨A, hA, fun n hn ↦ (ha n hn).1⟩

/-- An `ω`-splitting family is hitting. -/
theorem OmegaSplittingIn.hittingIn [TransitiveModel V] (h : OmegaSplittingIn V K) :
    HittingIn V K :=
  h.omegaHittingIn.hittingIn

end TopologyByExample.Forcing.Nonmeagre
