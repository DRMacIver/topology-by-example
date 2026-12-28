/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.Core
public import TopologyByExample.Forcing.Capture.Frame.Base.Ordinary

/-!
# Selecting a finite certificate

A single internal numbering of configurations with no vertices lets us select
one witness to a measurable test, uniformly in all its parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

variable {R G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A partial choice of one witness when possible. -/
structure Picks (S B : ZFSet.{u}) (R G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The choice is measurable. -/
  test : Ternary S B G
  /-- A chosen witness satisfies the original test. -/
  sound : ∀ z ∈ S, ∀ i ∈ S, ∀ t ∈ S, G z i t → R z i t
  /-- The choice is single-valued. -/
  unique : ∀ z ∈ S, ∀ i ∈ S, ∀ t ∈ S, ∀ t' ∈ S, G z i t → G z i t' → t = t'
  /-- The choice is defined whenever there is a witness. -/
  total : ∀ z ∈ S, ∀ i ∈ S, (∃ t ∈ S, R z i t) → ∃ t ∈ S, G z i t

/-- Numbers assigned to possible witnesses. -/
def numbers (S N : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z i n : ZFSet.{u}) : Prop := ∃ t ∈ S, row N t n ∧ R z i t

/-- The witness with least number in a given numbering. -/
def selected (S N : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z i t : ZFSet.{u}) : Prop :=
  R z i t ∧ ∃ n ∈ ZFSet.omega, row N t n ∧ first (numbers S N R) z i n

theorem pick_by (F : Frame V S X B) (hs : Stored V S B) {N : ZFSet.{u}}
    (hn : N ∈ V) (hi : IsInjection (core F) ZFSet.omega N) (hr : Ternary S B R)
    (hf : ∀ z ∈ S, ∀ i ∈ S, ∀ t ∈ S, R z i t → t ∈ core F) :
    Picks S B R (selected S N R) := by
  obtain ⟨hn', hi⟩ := hi
  have h := F.alg
  have hω := F.naturals
  have htN : N ∈ B := by
    refine Core.subset_test F hs hn fun y hy ↦ ?_
    obtain ⟨t, ht, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hn'.1 hy)
    exact (Core.domain F).pair ht ((Core.domain F).nat hn)
  have hp : Ternary S B (numbers S N R) := by
    unfold numbers
    trace_def h [binary_row h htN, hr]
  refine ⟨?_, fun _ _ _ _ _ _ h ↦ h.1, ?_, ?_⟩
  · unfold selected
    trace_def h [hr, binary_row h htN, first_test h hp]
  · rintro z hz i hi' t ht t' ht' ⟨h₁, n, hn, hnt, hn'⟩ ⟨h₂, m, hm, hmt, hm'⟩
    obtain rfl := first_unique hn hm hn' hm'
    exact hi t (hf z hz i hi' t ht h₁) t' (hf z hz i hi' t' ht' h₂) n hn hnt hmt
  · rintro z hz i hi t
    obtain ⟨t, ht, he⟩ := t
    obtain ⟨n, htn, _⟩ := hn'.2 t (hf z hz i hi t ht he)
    have he' : inhabited (numbers S N R z i) :=
      ⟨n, (ZFSet.pair_mem_prod.mp (hn'.1 htn)).2, t, ht, htn, he⟩
    obtain ⟨m, hm, he⟩ := exists_first he'
    obtain ⟨u, hu, hum, hr⟩ := he.1
    exact ⟨u, hu, hr, m, hm, hum, he⟩

theorem pick (F : Frame V S X B) (hs : Stored V S B) (hr : Ternary S B R)
    (hf : ∀ z ∈ S, ∀ i ∈ S, ∀ t ∈ S, R z i t → t ∈ core F) :
    ∃ G, Picks S B R G := by
  obtain ⟨N, hn, hi⟩ := Core.countable F hs
  exact ⟨_, pick_by F hs hn hi hr hf⟩

end TopologyByExample.Forcing.CaptureSmall
