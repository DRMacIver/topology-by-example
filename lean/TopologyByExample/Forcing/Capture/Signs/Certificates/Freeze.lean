/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Frequent
import Mathlib.Data.Finset.Max

/-!
# Freezing the coordinates with recurrent fibres

Maximize the tuple which can be fixed on a recurrent set. At every
remaining position any specified finite list of labels can then be
excluded, with a root cost independent of the list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}

open Filter

variable {β κ : Type*} {L : ZFSet.{u}} {R : ZFSet.{u} → Prop} {q d j : ℕ}
  {x : ZFSet.{u} → β → κ} {g : β → κ} {A : Finset β}

/-- A simultaneous prescription on the coordinates of the label map. -/
def Fixed (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → β → κ) (A : Finset β) (g : β → κ)
    (l : ZFSet.{u}) : Prop := R l ∧ ∀ i ∈ A, x l i = g i

/-- No further coordinate can be fixed on a recurrent part of this fibre. -/
structure Frozen (L : ZFSet.{u}) (q d : ℕ) (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → β → κ)
    (A : Finset β) (g : β → κ) : Prop where
  /-- The fibre recurs. -/
  often : ∃ᶠ j in atTop, Has L (Fixed R x A g) q d j
  /-- Additional prescriptions break recurrence. -/
  maximal : ∀ i ∉ A, ∀ v, ¬ Recurs L q (fun l ↦ Fixed R x A g l ∧ x l i = v)

theorem Recurs.freeze [Finite β] (h : Recurs L q R) (x : ZFSet.{u} → β → κ) :
    ∃ d A g, Frozen L q d R x A g := by
  classical
  let := Fintype.ofFinite β
  let good (B : Finset β) := ∃ g, Recurs L q (Fixed R x B g)
  have h₀ : good ∅ := by
    obtain ⟨l, _⟩ := h.nonempty
    exact ⟨x l, h.mono fun _ hl ↦ ⟨hl, by simp⟩⟩
  obtain ⟨A, ha, hh⟩ := Finset.exists_max_image (Finset.univ.filter good) Finset.card
    ⟨∅, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h₀⟩⟩
  obtain ⟨g, d, hg⟩ := (Finset.mem_filter.mp ha).2
  refine ⟨d, A, g, hg, fun i hi v h' ↦ ?_⟩
  have hB : good (insert i A) := by
    refine ⟨Function.update g i v, h'.mono ?_⟩
    rintro l ⟨⟨hl, hx⟩, hv⟩
    refine ⟨hl, fun k hk ↦ ?_⟩
    rcases Finset.mem_insert.mp hk with rfl | hk
    · rw [Function.update_self, hv]
    rw [Function.update_of_ne (show k ≠ i from fun he ↦ hi (he ▸ hk))]
    exact hx _ hk
  have hcard := hh _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hB⟩)
  rw [Finset.card_insert_of_notMem hi] at hcard
  omega

/-- The unfrozen coordinates avoid a further finite set. -/
def Avoids (x : ZFSet.{u} → β → κ) (A : Finset β) (T : Finset κ) (l : ZFSet.{u}) : Prop :=
  ∀ i ∉ A, x l i ∉ T

theorem Frozen.avoid [Finite β] (h : Frozen L q d R x A g) (T : Finset κ) :
    ∃ᶠ j in atTop, Has L (fun l ↦ Fixed R x A g l ∧ Avoids x A T l) q (d + 1) j := by
  classical
  let := Fintype.ofFinite β
  have ht : ¬ Recurs L q (fun l ↦ Fixed R x A g l ∧ ¬ Avoids x A T l) := by
    intro hh
    have hu : Recurs L q (fun l ↦ ∃ i ∈ Finset.univ \ A, Fixed R x A g l ∧ x l i ∈ T) := by
      refine hh.mono fun l hl ↦ ?_
      obtain ⟨hf, hn⟩ := hl
      unfold Avoids at hn
      push Not at hn
      obtain ⟨i, hi, hx⟩ := hn
      exact ⟨i, Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, hi⟩, hf, hx⟩
    obtain ⟨i, hi, hx⟩ := hu.finite
    have hv : Recurs L q (fun l ↦ ∃ v ∈ T, Fixed R x A g l ∧ x l i = v) :=
      hx.mono fun _ h ↦ ⟨_, h.2, h.1, rfl⟩
    obtain ⟨v, _, hv⟩ := hv.finite
    exact h.maximal i (Finset.mem_sdiff.mp hi).2 v hv
  simpa only [not_not] using recurrent_delete h.often ht

end TopologyByExample.Forcing.CaptureSmall
