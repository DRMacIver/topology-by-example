/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.BranchCard
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Distinct regular cardinal labels for ordered spaces

Embed the index set in the alphabet of the rigid tree, then use the labels
of the corresponding one-letter lists. Each is an uncountable successor
cardinal, so a smaller set of ordinals cannot be cofinal in its initial ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Cardinal Order

namespace TopologyByExample.Spaces.LotCard

open BranchCard (I)

variable {α : Type} [h : Fact (#α ≤ #I)]

private noncomputable def code : α ↪ I := Classical.choice ((le_def α I).mp h.out)

/-- Assign distinct uncountable regular cardinals no larger than the alphabet. -/
noncomputable def label (x : α) : Cardinal.{0} := BranchCard.k [code x]

theorem large (x : α) : ℵ₀ < label x := BranchCard.large _

theorem bound (x : α) : label x ≤ #I := BranchCard.bound _

theorem inj : Function.Injective (label (α := α)) :=
  fun _ _ he ↦ code.injective (List.cons.inj (BranchCard.inj he)).1

theorem regular (x : α) : (label x).IsRegular := by
  obtain ⟨c, hc, he⟩ := BranchCard.successor [code x]
  rw [label, he]
  exact Cardinal.isRegular_succ hc

/-- A set smaller than a label is strictly bounded in its initial ordinal. -/
theorem small_bounded (x : α) (S : Set (label x).ord.ToType) (hs : #S < label x) :
    ∃ i : (label x).ord.ToType, ∀ j ∈ S, j < i := by
  apply not_isCofinal_iff.mp
  intro hc
  have hle := Order.cof_le hc
  rw [Ordinal.cof_toType, (regular x).cof_ord] at hle
  exact hs.not_ge hle

end TopologyByExample.Spaces.LotCard
