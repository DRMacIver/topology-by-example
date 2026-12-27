/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceGrading
public import TopologyByExample.Spaces.OmegaOne

/-!
# Cofinal grades destroy Lindelöfness

Unbounded ranks on any subspace rule out countable extraction from its initial cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

open Cardinal Ordinal

theorem branch_card : #Branch = 𝔠 := by
  change #(ℕ → Bool) = 𝔠
  rw [mk_arrow, Cardinal.lift_id, Cardinal.lift_id, mk_nat, mk_bool, two_power_aleph0]

theorem omega_card : #OmegaOne = ℵ₁ := by
  change #(ω₁ : Ordinal.{0}).ToType = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

theorem has_grading : ∃ a : Branch → OmegaOne, Surjective a := by
  obtain ⟨e⟩ := show #OmegaOne ≤ #Branch by
    rw [omega_card, branch_card]
    exact aleph_one_le_continuum
  exact ⟨invFun e, invFun_surjective e.injective⟩

/-- A fixed grading reaching every countable ordinal. -/
noncomputable def grading : Branch → OmegaOne := has_grading.choose

theorem onto : Surjective grading := has_grading.choose_spec

namespace Graded

theorem bounded {a : Branch → OmegaOne} {A : Set (Graded a)} (ha : IsLindelof A) :
    BddAbove ((a ∘ forget a) '' A) := by
  let V (t : OmegaOne) := {x : Graded a | a x.val ≤ t}
  have hs : A ⊆ ⋃ t, V t := fun x _ ↦ mem_iUnion.mpr ⟨a x.val, le_refl (a x.val)⟩
  obtain ⟨T, ht, hT⟩ := ha.elim_countable_subcover V initial hs
  obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable ht
  refine ⟨u, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨t, h⟩ := mem_iUnion.mp (hT hx)
  obtain ⟨ht, hxt⟩ := mem_iUnion.mp h
  exact le_trans (show a x.val ≤ t from hxt) (hu ht)

theorem no_lindelof {a : Branch → OmegaOne} (ha : Surjective a) :
    ¬LindelofSpace (Graded a) := by
  intro h
  obtain ⟨b, hb⟩ := bounded (a := a) isLindelof_univ
  obtain ⟨t, ht⟩ := exists_gt b
  obtain ⟨x, rfl⟩ := ha t
  exact ht.not_ge (hb ⟨⟨x⟩, mem_univ _, rfl⟩)

end Graded

end TopologyByExample.RankedTrace
