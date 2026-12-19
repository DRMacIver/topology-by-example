/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableActionsTree

/-!
# Fixed points in the long history tree

A coinitial family of zero histories contains the infimum of each
countable subfamily, up to completing the ordinal indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Prod.Lex TopologyByExample.LongRationalRay

namespace TopologyByExample.BranchingRay

/-- The reverse long rational ray without its endpoint. -/
abbrev Long := (Ioi (⊥ : LongRationalRay))ᵒᵈ

private def mark (a : OmegaOne) (ha : ⊥ < a) : Space Long :=
  root (OrderDual.toDual ⟨embOmegaOne a, embOmegaOne_strictMono ha⟩)

private def step (a : OmegaOne) : Space Long :=
  mark (Order.succ a) (bot_le.trans_lt (Order.lt_succ a))

theorem long_countable (a b : Long) : (Ioo a b).Countable := by
  let f (x : Long) := (OrderDual.ofDual x).val
  have hi : Injective f := fun _ _ h ↦ OrderDual.ofDual.injective (Subtype.ext h)
  exact ((countable_Iio (f a)).preimage hi).mono fun _ h ↦ h.1

private theorem commonStep (x y : Space Long) : ∃ a, step a ≤ x ∧ step a ≤ y := by
  obtain ⟨b, hb⟩ := common x
  obtain ⟨c, hc⟩ := common y
  let t := (OrderDual.ofDual (min b c)).val
  let a := (ofLex t).1
  have h : (step a).ht ≤ min b c :=
    le_of_lt (show t < embOmegaOne (Order.succ a) from
      toLex_lt_toLex.mpr (.inl (Order.lt_succ a)))
  exact ⟨a, hb _ (le_min_iff.mp h).1, hc _ (le_min_iff.mp h).2⟩

private theorem glb (u : ℕ → OmegaOne) :
    ∃ x, (∀ n, x ≤ step (u n)) ∧ ∀ z, (∀ n, z ≤ step (u n)) → z ≤ x := by
  let v := fun n ↦ Order.succ (u n)
  let a := ⨆ n, v n
  have hb := OmegaOne.bddAbove_of_countable (countable_range v)
  have hle (n : ℕ) : v n ≤ a := le_ciSup hb n
  have ha : ⊥ < a := (bot_le.trans_lt (Order.lt_succ _)).trans_le (hle 0)
  let x := mark a ha
  have hx (n : ℕ) : x ≤ step (u n) :=
    ⟨embOmegaOne_strictMono.monotone (hle n), fun _ _ ↦ rfl⟩
  refine ⟨x, hx, fun z hz ↦ chain (hz 0) (hx 0) ?_⟩
  let t := (OrderDual.ofDual z.ht).val
  change toLex (a, qIcoZero) ≤ toLex (ofLex t)
  refine toLex_le_toLex'.mpr ⟨ciSup_le fun n ↦ ?_, fun _ ↦ qIcoZero_le _⟩
  have h : toLex (v n, qIcoZero) ≤ toLex (ofLex t) := (hz n).1
  exact (toLex_le_toLex'.mp h).1

theorem fixed : HomeomorphismFixedPointProperty (Space Long) := by
  refine ⟨fun g ↦ ?_⟩
  choose b hb hb' using fun a ↦ commonStep (g (step a)) (g.symm (step a))
  let u : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ d ↦ b d) n
  obtain ⟨x, hx, hu⟩ := glb u
  have ha (n : ℕ) : x ≤ step (b (u n)) := hx (n + 1)
  refine ⟨x, le_antisymm (hu _ fun n ↦ ?_) ?_⟩
  · simpa using mono g ((ha n).trans (hb' (u n)))
  have hm : g.symm x ≤ x :=
    hu _ fun n ↦ by simpa using mono g.symm ((ha n).trans (hb (u n)))
  simpa using mono g hm

end TopologyByExample.BranchingRay
