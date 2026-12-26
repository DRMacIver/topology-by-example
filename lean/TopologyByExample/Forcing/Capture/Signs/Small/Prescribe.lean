/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Specify

/-!
# Finite prescriptions for the further columns

For each block whose exceptions avoid the given indices, read their
requirements as a single finite column prescription. Its size is bounded
by the number of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

variable {L x Y b : ZFSet.{u}} {q j : ℕ} {u : Ticket q j}

theorem Data.prescribe_raw {E : Finset (Col j)} (h : Data V L x Y) (hs : Small (aleph1In V) b)
    (hd : Set.InjOn (fun α ↦ column x α j) {α | α ∈ b})
    (he : ∀ α ∈ b, column x α j ∉ E) :
    ∃ S : Finset (Col j), S.card ≤ {α | α ∈ b}.ncard ∧ Disjoint S E ∧
      ∃ A ⊆ S, ∀ r, (∀ p ∈ S, p ∈ r ↔ p ∈ A) → Mask L x Y b (letter L j r) := by
  classical
  let f α := column x α j
  let s := hs.1.toFinset
  let A := (s.filter fun α ↦ α ∈ Y).image f
  have hf : (s.image f).card ≤ {α | α ∈ b}.ncard :=
    Finset.card_image_le.trans (Set.ncard_eq_toFinset_card _ hs.1).symm.le
  have hh : Disjoint (s.image f) E := by
    refine Finset.disjoint_left.mpr ?_
    intro p hp
    obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hp
    exact he α (hs.1.mem_toFinset.mp hα)
  refine ⟨_, hf, hh, A, Finset.image_mono f (Finset.filter_subset _ _), fun i hi α hα ↦ ?_⟩
  have hα' : α ∈ s := hs.1.mem_toFinset.mpr hα
  refine (h.read_column (hs.2 hα) _).mpr ((hi _ (Finset.mem_image_of_mem f hα')).trans ?_)
  constructor
  · intro ha
    obtain ⟨β, hβ, he⟩ := Finset.mem_image.mp ha
    obtain ⟨hβ, hy⟩ := Finset.mem_filter.mp hβ
    exact hd (hs.1.mem_toFinset.mp hβ) hα he ▸ hy
  · exact fun hy ↦ Finset.mem_image_of_mem f (Finset.mem_filter.mpr ⟨hα', hy⟩)

theorem Data.prescribe (h : Data V L x Y) (hs : Small (aleph1In V) b)
    (hd : Set.InjOn (fun α ↦ column x α j) {α | α ∈ b})
    (he : ∀ α ∈ b, column x α j ∉ u.exc) :
    ∃ S : Finset (Col j), S.card ≤ {α | α ∈ b}.ncard ∧ Disjoint S u.exc ∧
      ∃ A ⊆ S, ∀ i, u.toCode.Fits S A i → Mask L x Y b (letter L j (u.row i)) := by
  obtain ⟨s, h₁, h₂, A, h₃, ha⟩ := h.prescribe_raw hs hd he
  exact ⟨s, h₁, h₂, A, h₃, fun i hi ↦ ha (u.row i) hi⟩

end TopologyByExample.Forcing.CaptureSmall
