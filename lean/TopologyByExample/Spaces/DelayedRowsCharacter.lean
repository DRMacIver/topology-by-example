/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DelayedRowsColumns

/-!
# Countable π-character bounds all the columns of an image

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

namespace Construction

variable {C : Construction} {X : Type} [TopologicalSpace X]

/-- Separable domains require only countably many columns. -/
theorem separable_columns [SeparableSpace X] {f : X → C.Space} (hf : Continuous f) :
    (columns f univ).Countable := by
  obtain ⟨D, hd, hh⟩ := exists_countable_dense X
  rw [← hh.closure_eq]
  exact (columns_countable f hd).mono (columns_closure hf _)

variable [HereditarilyLindelofSpace X]

private def smallOpen (f : X → C.Space) : Set X :=
  ⋃₀ {U : Set X | IsOpen U ∧ (columns f U).Countable}

private theorem small_columns (f : X → C.Space) : (columns f (smallOpen f)).Countable := by
  let B := {U : Set X | IsOpen U ∧ (columns f U).Countable}
  have hl := HereditarilyLindelofSpace.isLindelof (⋃₀ B)
  obtain ⟨D, hd, hh⟩ := hl.elim_countable_subcover (fun b : B ↦ b.val)
    (fun b ↦ b.property.1) (by
      intro x hx
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
      exact mem_iUnion.mpr ⟨⟨U, hu⟩, hx⟩)
  refine (hd.biUnion fun b _ ↦ b.property.2).mono ?_
  intro i hi
  obtain ⟨x, hx, he⟩ := mem_iUnion₂.mp hi
  obtain ⟨b, hb, hm⟩ := mem_iUnion₂.mp (hh hx)
  exact mem_biUnion hb (mem_biUnion hm he)

/-- On a hereditarily Lindelöf domain of countable π-character every
continuous map into the delayed rows uses only countably many columns. -/
theorem pi_columns [hc : CountablePiCharacter X] {f : X → C.Space} (hf : Continuous f) :
    (columns f univ).Countable := by
  suffices h : closure (smallOpen f) = univ by
    rw [← h]
    exact (small_columns f).mono (columns_closure hf _)
  by_contra h
  let W := (closure (smallOpen f))ᶜ
  have hw : IsOpen W := isClosed_closure.isOpen_compl
  obtain ⟨x, hx⟩ := nonempty_compl.mpr h
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := hc.out x
  let D := {V ∈ B | V ⊆ W}
  have hd : D.Countable := hn.mono fun _ h ↦ h.1
  have hu (V) (hv : V ∈ D) : ¬ (columns f V).Countable := by
    intro hs
    obtain ⟨z, hz⟩ := (hb V hv.1).2
    exact hv.2 hz (subset_closure (mem_sUnion.mpr ⟨V, ⟨(hb V hv.1).1, hs⟩, hz⟩))
  have hl := hd.biUnion fun V hv ↦ (missing (hu V hv) false).union (missing (hu V hv) true)
  obtain ⟨i, -, hi⟩ := not_subset.mp (fun hh ↦ not_countable_univ (hl.mono hh))
  have he : Continuous fun y ↦ (f y).val i :=
    (continuous_apply i).comp (continuous_subtypeVal.comp hf)
  have ha : IsOpen (W ∩ {y | (f y).val i = (f x).val i}) :=
    hw.inter ((isOpen_discrete {(f x).val i}).preimage he)
  obtain ⟨V, hv, hs⟩ := hr _ ha ⟨hx, rfl⟩
  apply hi
  have hvd : V ∈ D := ⟨hv, fun _ h ↦ (hs h).1⟩
  refine mem_biUnion hvd ?_
  cases h : (f x).val i
  · right
    exact fun _ hy heq ↦ Bool.false_ne_true (((hs hy).2.trans h).symm.trans heq)
  · left
    exact fun _ hy heq ↦ Bool.false_ne_true (heq.symm.trans ((hs hy).2.trans h))

end Construction

end TopologyByExample.DelayedRows
