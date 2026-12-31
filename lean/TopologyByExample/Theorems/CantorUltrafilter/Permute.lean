/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Logic.Equiv.Set

/-!
# Matching countable sets while keeping their common part fixed

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.CantorUltrafilter

open Cardinal

variable {X : Type*}

/-- Two countable subsets of an uncountable set with infinitely many
points outside a common part can be matched by a permutation
fixing that part pointwise. -/
theorem match_sets [Uncountable X] {A B J : Set X} (ha : A.Countable) (hb : B.Countable)
    (hja : J ⊆ A) (hjb : J ⊆ B) (hia : (A \ J).Infinite) (hib : (B \ J).Infinite) :
    ∃ e : Equiv.Perm X, e '' A = B ∧ ∀ x ∈ J, e x = x := by
  classical
  have : Countable (A \ J : Set X) := (ha.mono sdiff_subset).to_subtype
  have : Countable (B \ J : Set X) := (hb.mono sdiff_subset).to_subtype
  have : Infinite (A \ J : Set X) := hia.to_subtype
  have : Infinite (B \ J : Set X) := hib.to_subtype
  obtain ⟨p⟩ : Nonempty ((A \ J : Set X) ≃ (B \ J : Set X)) :=
    Cardinal.eq.mp ((mk_eq_aleph0 _).trans (mk_eq_aleph0 _).symm)
  have small {S : Set X} (h : S.Countable) : #S < #X :=
    (mk_le_aleph0_iff.mpr h.to_subtype).trans_lt (aleph0_lt_mk_iff.mpr inferInstance)
  obtain ⟨q⟩ : Nonempty ((Aᶜ : Set X) ≃ (Bᶜ : Set X)) :=
    Cardinal.eq.mp (mk_compl_eq_mk_compl_infinite (small ha) (small hb))
  let e : A ≃ B := (Equiv.Set.sumDiffSubset hja).symm.trans
    ((Equiv.sumCongr (Equiv.refl J) p).trans (Equiv.Set.sumDiffSubset hjb))
  let f : Equiv.Perm X := (Equiv.Set.sumCompl A).symm.trans
    ((Equiv.sumCongr e q).trans (Equiv.Set.sumCompl B))
  have he (x : A) : f x.val = (e x).val := by simp [f]
  refine ⟨f, Subset.antisymm ?_ ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    rw [show f x = _ from he ⟨x, hx⟩]
    exact Subtype.property _
  · intro y hy
    obtain ⟨x, hx⟩ := e.surjective ⟨y, hy⟩
    exact ⟨x, x.property, (he x).trans (congrArg Subtype.val hx)⟩
  intro x hx
  rw [show f x = _ from he ⟨x, hja hx⟩]
  simp [e, Equiv.Set.sumDiffSubset_symm_apply_of_mem hja (x := ⟨x, hja hx⟩) hx]

end TopologyByExample.CantorUltrafilter
