/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Represent
public import TopologyByExample.Forcing.Capture.Frame.Traces.Tests
public import TopologyByExample.Forcing.Capture.Steps.Cone.Order

/-!
# Positive pieces of countable covers

If every piece is small, collect one countable set of excluded vertices
covering the obstructions for all the pieces. No measurability hypothesis
is needed, only definability of the indexed family in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter


variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n A I : ZFSet.{u}}

/-- Removing a small set from a positive set leaves a positive set. -/
theorem Positive.remove {R : ZFSet.{u} → Prop} (ha : Positive V X n A)
    (hs : ¬ Positive V X n (ZFSet.sep R A)) :
    Positive V X n (ZFSet.sep (fun t ↦ ¬ R t) A) := by
  unfold Positive at hs
  push Not at hs
  obtain ⟨D, hd, hdx, hdc, h⟩ := hs
  intro E he hex hec
  obtain ⟨t, ht, ht', hav, hm⟩ := ha _ (union_mem hd he)
    (fun _ hh ↦ (ZFSet.mem_union.mp hh).elim (fun h ↦ hdx h) (fun h ↦ hex h))
    (isCountableIn_union hd he hdc hec)
  exact ⟨_, ht, ht', fun i hi h ↦ hav i hi (ZFSet.mem_union.mpr (.inr h)),
    ZFSet.mem_sep.mpr ⟨hm, fun hr ↦ h t ht ht'
      (fun i hi hh ↦ hav i hi (ZFSet.mem_union.mpr (.inl hh))) (ZFSet.mem_sep.mpr ⟨hm, hr⟩)⟩⟩

/-- A positive set covered by a definable countable family meets some member positively. -/
theorem Positive.cover {S : ZFSet.{u} → ZFSet.{u} → Prop} (ha : Positive V X n A)
    (hx : X ∈ V) (hn : n ∈ V) (ha' : A ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I)
    (hd : Definable2 V S) (hs : ∀ t ∈ A, ∃ i ∈ I, S i t) :
    ∃ i ∈ I, Positive V X n (ZFSet.sep (S i) A) := by
  by_contra! h
  let Miss (i D : ZFSet.{u}) := ∀ t ∈ tuples V X n,
    Distinct n t → Avoids n t D → t ∈ A → ¬ S i t
  have hm : Definable2 V Miss := by
    have ht := tuples_mem _ hx _ hn
    unfold Miss
    zfdef [definable_distinct, definable_avoids, hd]
  obtain ⟨D, hD, hdx, hdc, hu⟩ := witness_union hi hc hx hm fun i hii ↦ by
    have hi' := h i hii
    unfold Positive at hi'
    push Not at hi'
    obtain ⟨B, hb, hbx, hbc, hh⟩ := hi'
    exact ⟨_, hb, hbx, hbc, fun t ht he hav ha hs ↦
      hh t ht he hav (ZFSet.mem_sep.mpr ⟨ha, hs⟩)⟩
  obtain ⟨t, ht, he, hav, hta⟩ := ha _ hD hdx hdc
  obtain ⟨i, hii, hs'⟩ := hs t hta
  obtain ⟨B, -, hb, hh⟩ := hu _ hii
  exact hh t ht he (fun j hj hm ↦ hav j hj (hb hm)) hta hs'

/-- Restrict a Borel set by a Borel predicate. -/
theorem Test.restrict (hx : X ∈ V) (hn : n ∈ V) (ha : A ∈ borel V X n)
    {R : ZFSet.{u} → Prop} (hr : Test V X n R) : ZFSet.sep R A ∈ borel V X n := by
  have he : ZFSet.sep R A = ZFSet.sep (fun t ↦ t ∈ A ∧ R t) (tuples V X n) := by
    ext t
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    exact (and_iff_right_of_imp fun h ↦ borel_sub hx hn ha h.1).symm
  rw [he]
  exact (Test.of_borel hx hn ha).and hr hx hn

end TopologyByExample.Forcing.CaptureTraces
