/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Patterns

/-!
# Patterns deciding a family of tests

To decide which members of a family can lie in the generic filter,
one pattern need only contain the members with which it agrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s t w X Y : ZFSet.{u}}

/-- Agreement is first-order in any transitive model. -/
theorem agree_def : Definable2 V Agree := by
  have hd : Definable2 V fun x y ↦ ∀ i ∈ V, ∀ a ∈ V, ∀ b ∈ V,
      ZFSet.pair i a ∈ x → ZFSet.pair i b ∈ y → a = b := by zfdef
  exact hd.of_iff fun _ hρ ↦
    ⟨fun h i a b ha hb ↦ h i (trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨a, ha⟩))
      a (trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨i, ha⟩))
      b (trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨i, hb⟩)) ha hb,
      fun h i _ a _ b _ ↦ h i a b⟩

/-- The pattern contains every compatible member of the family. -/
def Spans (X s : ZFSet.{u}) := ∀ t ∈ X, Agree s t → t ⊆ s

/-- The spanning relation is first-order. -/
theorem spans_def : Definable2 V Spans := by unfold Spans; zfdef [agree_def (V := V)]

/-- Any larger pattern spans the same family. -/
theorem Spans.mono (h : Spans X s) (hs : s ⊆ t) : Spans X t :=
  fun _ hw ha _ hz ↦ hs (h _ hw (fun i j k hij ↦ ha i j k (hs hij)) hz)

/-- A covering pattern spans the family. -/
theorem spans_of_cover (hf : ∀ t ∈ X, IsFunction t)
    (hd : ∀ t ∈ X, dom t ⊆ dom s) : Spans X s := by
  intro t ht ha z hz
  obtain ⟨i, j, rfl⟩ := (hf _ ht).1 _ hz
  obtain ⟨k, hk⟩ := mem_dom.mp (hd _ ht (mem_dom.mpr ⟨j, hz⟩))
  exact ha i k j hk hz ▸ hk

end TopologyByExample.Forcing.CapturePatterns
