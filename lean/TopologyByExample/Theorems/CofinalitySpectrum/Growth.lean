/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Requirements
public import TopologyByExample.Theorems.CofinalitySpectrum.Recursion

/-!
# Building a word with prescribed letters

Before the next letter is appended, trim an upper word so that it meets the requirements
at the new index. Earlier words can meet those requirements even when their common upper
words do not. Only one test is needed at the final step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

namespace Tree

variable {B X I : Type u} [LinearOrder B] [BoundedOrder B] [LinearOrder X]
  [LinearOrder I] [WellFoundedLT I] {T : Tree B X} {κ : Cardinal.{u}}

/-- Make every requested letter occur in a word passing a fixed prefix test. -/
theorem grow (hT : T.Treetops κ) (hB : Below B κ) (hi : #I ≤ κ)
    (hs : ∀ i : I, #(Iio i) < κ) (r : I → Entry X) (P : I → Set (Entry X) → Prop)
    (hp : ∀ i, Requirements κ (P i))
    (weaken : ∀ ⦃i j⦄, i < j → ∀ A, P i A → P j A)
    (next : ∀ i A, P i A → P i (insert (r i) A))
    {Q} (ht : Test Q) (global : ∀ i A, P i A → Q A) :
    ∃ z ∈ T.node, Q z.used ∧ ∀ i, r i ∈ z.used := by
  obtain ⟨x, _, _⟩ := T.root
  have : Nonempty (Word B X) := ⟨x⟩
  let V (i : I) (w : Word B X) := w ∈ T.node ∧ T.Room w ∧ P i w.used ∧ r i ∈ w.used
  let R (w z : Word B X) := w.Prefix z ∧ w.len < z.len
  have step (i : I) (w : Iio i → Word B X) (hw : ∀ j, V j.val (w j))
      (hc : Chain w) : ∃ v, V i v ∧ ∀ j, R (w j) v := by
    obtain ⟨S, hS, htest, hiff⟩ := hp i
    obtain ⟨z, hz, hr, hwz, hg⟩ :=
      trim_many hT hB (hs i) w (fun j ↦ (hw j).1) (fun j ↦ (hw j).2.1)
        hc S hS htest fun j ↦ (hiff _).1 (weaken j.property _ (hw j).2.2.1)
    obtain ⟨v, hv, hvz, hlt, hsucc, hu⟩ := T.append z hz hr.lt (r i)
    refine ⟨v, ⟨hv, hr.step hsucc, ?_, ?_⟩, fun j ↦
      ⟨(hwz j).trans hvz, (hwz j).1.trans_lt hlt⟩⟩
    · rw [hu]
      exact next i _ ((hiff _).2 hg)
    · rw [hu]
      exact mem_insert _ _
  obtain ⟨w, hw, hc⟩ := sequence_of_step V R step
  obtain ⟨z, hz, hwz, hq⟩ := top_test hT hi w (fun i ↦ (hw i).1) hc ht
    fun i ↦ global i _ (hw i).2.2.1
  exact ⟨z, hz, hq, fun i ↦ (hwz i).used_mono (hw i).2.2.2⟩

end Tree

end TopologyByExample.CofinalitySpectrum
