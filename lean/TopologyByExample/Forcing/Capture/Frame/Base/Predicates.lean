/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Recursion

/-!
# Definability of a presented positivity predicate

To test positivity of a definable section, ask whether its trace on
the alphabet appears in the given internal collection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Y I : ZFSet.{u}}
  {P : (ZFSet.{u} → Prop) → Prop} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Positivity of a definable family is definable in the remaining parameter. -/
theorem Presents.definable (h : Presents V P I Y) (hy : Y ∈ V) (hr : Definable2 V R) :
    Definable1 V fun x ↦ P (R x) := by
  have hi := h.mem
  have hd : Definable1 V fun x ↦ ∃ d ∈ I, d ⊆ Y ∧ ∀ l ∈ Y, l ∈ d ↔ R x l := by zfdef [hr]
  refine hd.of_iff fun ρ hρ ↦ ?_
  have h₀ := hρ 0
  have hR : ZFSet.sep (R (ρ 0)) Y ∈ V := sep_mem_of_definable (by zfdef [hr]) hy
  beta_reduce
  rw [h.iff _ hR]
  constructor
  · rintro ⟨d, hd, hs, he⟩
    have hh : d = ZFSet.sep (R (ρ 0)) Y := by
      ext l
      rw [ZFSet.mem_sep]
      exact ⟨fun hl ↦ ⟨hs hl, (he l (hs hl)).mp hl⟩, fun hl ↦ (he l hl.1).mpr hl.2⟩
    exact hh ▸ hd
  exact fun h ↦ ⟨_, h, ZFSet.sep_subset, fun _ hl ↦ ZFSet.mem_sep.trans (and_iff_right hl)⟩

end TopologyByExample.Forcing.Capture.Trace
