/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Bounds

/-!
# The first ancestor beyond a mark

For a commitment at a ready height the individual forbidden intervals end
at the least ancestor in the specified set lying strictly above the mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel

/-- An ancestor suitable for covering the position `i`. -/
def Witness (T S e i a : ZFSet.{u}) : Prop :=
  a ∈ S ∧ i ∈ a ∧ apply T a ⊆ apply T e

/-- The first suitable ancestor. -/
def First (T S e i a : ZFSet.{u}) : Prop :=
  a ∈ e ∧ Witness T S e i a ∧ ∀ b ∈ e, Witness T S e i b → a ⊆ b

variable {T S e i a b d : ZFSet.{u}}

theorem Ready.first (h : Ready T S e) (he : ZFSet.IsOrdinal e) (hi : i ∈ e) :
    ∃ a, First T S e i a := by
  let A := ZFSet.sep (Witness T S e i) e
  have hne : A ≠ ∅ := by
    obtain ⟨a, ha, hw⟩ := h.2 i hi
    exact fun hz ↦ ZFSet.notMem_empty a (hz ▸ ZFSet.mem_sep.mpr ⟨ha, hw⟩)
  obtain ⟨a, ha, hm⟩ := ZFSet.regularity A hne
  obtain ⟨hae, hw⟩ := ZFSet.mem_sep.mp ha
  refine ⟨a, hae, hw, fun b hb hwb ↦ ?_⟩
  rcases (he.mem hae).mem_trichotomous (he.mem hb) with h' | rfl | h'
  · exact (he.mem hb).isTransitive _ h'
  · exact fun _ hx ↦ hx
  · exact (ZFSet.notMem_empty b (hm ▸ ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_sep.mpr ⟨hb, hwb⟩, h'⟩)).elim

theorem First.unique (h : First T S e i a) (h' : First T S e i b) : a = b :=
  ZFSet.ext fun _ ↦ ⟨fun hx ↦ h.2.2 _ h'.1 h'.2.1 hx, fun hx ↦ h'.2.2 _ h.1 h.2.1 hx⟩

theorem First.lt (h : First T S e i a) (he : ZFSet.IsOrdinal e) (hd : ZFSet.IsOrdinal d)
    (hw : ∃ b ∈ e, b ∈ S ∧ i ∈ b ∧ apply T b ⊆ apply T e ∧ b ∈ d) : a ∈ d := by
  obtain ⟨b, hb, hs, hi, hsub, hbd⟩ := hw
  exact (he.mem h.1).mem_of_subset_of_mem hd (h.2.2 b hb ⟨hs, hi, hsub⟩) hbd

end TopologyByExample.Forcing.MarkedTree.Club
