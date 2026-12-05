/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.11: properties of the cumulative hierarchy

The item lists four properties of the stages `V_α` of the cumulative hierarchy, for ordinals `α`
and `β`. The stages are the glossary's `vLevel α`, which is the Mathlib stage `ZFSet.vonNeumann` of
the rank of `α`; the book's ordinals are the set-level ordinals, so every claim carries the
hypothesis that its ordinals lie in `omegaClass` (equivalently, are ordinals). The class `V` is the
glossary's `vClass`. The book's notion of a transitive class is rendered inline: a class is
transitive when every member of a member of it is again a member of it, which is the book's
"every member is a subset of the class". The successor `α + 1` is `ZFSet.succ α`. Each part of the
item is stated as its own declaration. The ordinal hypotheses are not needed by the proofs, which
go through the rank of the stage's index and Mathlib's lemmas about `ZFSet.vonNeumann`; the
hypotheses are kept only so that the statements match the book's.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.11(a). For every ordinal `α`, the stage `V_α` is a transitive set. -/
theorem vLevel_isTransitive (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) :
    (vLevel α).IsTransitive := by
  have _ := hα
  unfold vLevel
  exact ZFSet.isTransitive_vonNeumann α.rank

/-- Halbeisen 3.11(b). The class `V` is transitive: whenever a set `x` lies in `V`, every member
of `x` lies in `V` as well. -/
theorem vClass_transitive : ∀ x ∈ vClass.{u}, ∀ y ∈ x, y ∈ vClass.{u} := by
  intro x hx y hy
  obtain ⟨α, hα, hxα⟩ := hx
  exact ⟨α, hα, (ZFSet.isTransitive_vonNeumann α.rank) x hxα hy⟩

/-- Halbeisen 3.11(c). For ordinals `α` and `β` with `α ∈ β`, the stage `V_α` is a proper subset
of the stage `V_β`. -/
theorem vLevel_ssubset_of_mem (α β : ZFSet.{u}) (hα : α ∈ omegaClass.{u})
    (hβ : β ∈ omegaClass.{u}) (hαβ : α ∈ β) : vLevel α ⊂ vLevel β := by
  have _ := hα
  have _ := hβ
  have hlt : α.rank < β.rank := ZFSet.rank_lt_of_mem hαβ
  have hsub : vLevel α ⊆ vLevel β := ZFSet.vonNeumann_subset_of_le hlt.le
  have hmem : vLevel α ∈ vLevel β := ZFSet.vonNeumann_mem_of_lt hlt
  rw [ssubset_iff_subset_not_subset]
  refine ⟨hsub, fun h => ?_⟩
  exact ZFSet.mem_irrefl _ (h hmem)

/-- Halbeisen 3.11(d), first part. For every ordinal `α`, `α` is a subset of the stage `V_α`. -/
theorem subset_vLevel_self (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) : α ⊆ vLevel α := by
  have _ := hα
  unfold vLevel
  exact ZFSet.subset_vonNeumann_self α

/-- Halbeisen 3.11(d), second part. For every ordinal `α`, `α` is a member of the stage
`V_(α+1)`. -/
theorem mem_vLevel_succ (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) :
    α ∈ vLevel (ZFSet.succ α) := by
  have _ := hα
  unfold vLevel
  rw [ZFSet.mem_vonNeumann]
  apply ZFSet.rank_lt_of_mem
  rw [ZFSet.succ_eq_insert]
  exact ZFSet.mem_insert α α

end Halbeisen
