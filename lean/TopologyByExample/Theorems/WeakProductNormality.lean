/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductSubspaces
public import TopologyByExample.Theorems.WeakProductTransfer
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Normality at base points admitting markers

With no more labels than coordinates, the test spaces embed as
closed subspaces of every weak product on the factors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

open Cardinal

variable {I L : Type} [Infinite I] [Nonempty L]

theorem tags_card (hl : #L ≤ #I) : #(Tags I L) = #I := by
  apply le_antisymm
  · have hb : #Bool ≤ #I := mk_lt_aleph0.le.trans (aleph0_le_mk I)
    simp only [Tags, mk_prod, lift_id]
    refine (mul_le_mul' hb (mul_le_mul' le_rfl hl)).trans ?_
    rw [mul_eq_self (aleph0_le_mk I), mul_eq_self (aleph0_le_mk I)]
  exact mk_le_of_injective (f := fun i ↦ (false, i, Classical.arbitrary L))
    fun _ _ h ↦ congrArg (fun t ↦ t.2.1) h

variable {X : I → Type} [∀ i, TopologicalSpace (X i)]
variable [∀ i, T1Space (X i)] [∀ i, Nontrivial (X i)] {a b : ∀ i, X i}

theorem tests_of_normal (hl : #L ≤ #I) (h : NormalSpace (Space a)) : GoodTests X L := by
  intro Q hq
  choose d hd using fun i ↦ exists_ne (a i)
  have he : Nonempty (↥(Qᶜ) ≃ Tags I L) := by
    rw [← Cardinal.eq, compl_eq_univ_sdiff,
      mk_sdiff_eq_left_of_finite Set.infinite_univ hq, mk_univ, tags_card hl]
  exact (closed_pack a d hq he.some hd).normalSpace

theorem normal_iff (hl : #L ≤ #I) (M : ∀ i, Markers (b i) L) :
    NormalSpace (Space b) ↔ GoodTests X L :=
  ⟨tests_of_normal hl, fun h ↦ normal h M⟩

theorem transfer (hl : #L ≤ #I) (M : ∀ i, Markers (b i) L)
    (h : NormalSpace (Space a)) : NormalSpace (Space b) :=
  normal (tests_of_normal hl h) M

end TopologyByExample.WeakProduct
