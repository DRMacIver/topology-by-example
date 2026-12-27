/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceApproximation
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Integer traces aligned with an almost disjoint family

In addition to representing finite membership patterns, reserve infinite
sets of integers on which each trace eventually follows an ultrafilter.
Realized patterns must still recur away from any finite list of reserves.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter MooreTraces

variable {X I : Type} (B : I → Set X) (A F : I → Set ℕ) (p : I → Ultrafilter X)

/-- On the assigned coordinates D, the traces A represent the family B.
On the indices in J the almost disjoint sets F follow their assigned ultrafilters p. -/
structure Aligned (D J : Set I) : Prop where
  /-- Late finite patterns have models. -/
  models : ∀ T ⊆ D, T.Finite → ∀ᶠ n in atTop, ∃ x, Match B A T n x
  /-- Each finite pattern still occurs arbitrarily late away from finitely many sets. -/
  repeats : ∀ T ⊆ D, T.Finite → ∀ L ⊆ J, L.Finite → ∀ (x : X) (m : ℕ),
    ∃ n ≥ m, Match B A T n x ∧ ∀ i ∈ L, n ∉ F i
  /-- Distinct sets are disjoint outside a finite set of integers. -/
  almost : ∀ i ∈ J, ∀ j ∈ J, i ≠ j → ∀ᶠ n in atTop, n ∈ F i → n ∉ F j
  /-- Each trace eventually agrees with each assigned ultrafilter on its set. -/
  decides : ∀ i ∈ J, ∀ j ∈ D, ∀ᶠ n in atTop, n ∈ F i → (n ∈ A j ↔ B j ∈ p i)

/-- Each listed infinite subset of the integers meets one of the assigned sets infinitely. -/
def Covered (S F : I → Set ℕ) (J : Set I) : Prop :=
  ∀ i ∈ J, (S i).Infinite → ∃ j ∈ J, (F j ∩ S i).Infinite

variable {B A F p} {D J : Set I}

theorem Aligned.represents (h : Aligned B A F p D J) :
    Represents B A D := by
  refine ⟨h.models, fun T hs ht x m ↦ ?_⟩
  obtain ⟨n, hn, hx, _⟩ := h.repeats T hs ht ∅ (empty_subset _) finite_empty x m
  exact ⟨n, hn, hx⟩

theorem Aligned.mono (h : Aligned B A F p D J) {D' J' : Set I}
    (hd : D' ⊆ D) (hj : J' ⊆ J) : Aligned B A F p D' J' :=
  ⟨fun _ hs ↦ h.models _ (hs.trans hd),
    fun _ hs ht _ hl ↦ h.repeats _ (hs.trans hd) ht _ (hl.trans hj),
    fun _ hi _ hk ↦ h.almost _ (hj hi) _ (hj hk),
    fun _ hi _ hk ↦ h.decides _ (hj hi) _ (hd hk)⟩

end TopologyByExample.EscapingTraces
