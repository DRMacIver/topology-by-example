/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Dual
import Mathlib.RingTheory.Noetherian.Basic
import Mathlib.GroupTheory.FiniteAbelian.Basic
import TopologyByExample.Theorems.TinyBundle071

/-!
# Ascending chains in abelian groups

A finitely generated abelian group has the ascending chain condition.
When finite generation fails a countable subgroup already witnesses it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {B : Type} [CommGroup B]

/-- An increasing chain of subgroups of a finitely generated abelian group has a repeat. -/
theorem chain_repeat [IsMulFG B] (S : ℕ → Subgroup B) (h : Monotone S) :
    ∃ n, S n = S (n + 1) := by
  have : Module.Finite ℤ (Additive B) := Module.Finite.iff_addGroup_fg.mpr inferInstance
  let M : ℕ →o Submodule ℤ (Additive B) :=
    ⟨fun n ↦ (S n).toAddSubgroup.toIntSubmodule, fun _ _ hij ↦ h hij⟩
  obtain ⟨n, hn⟩ := monotone_stabilizes_iff_noetherian.mpr inferInstance M
  refine ⟨n, ?_⟩
  ext b
  change Additive.ofMul b ∈ M n ↔ Additive.ofMul b ∈ M (n + 1)
  rw [hn (n + 1) (Nat.le_succ n)]

/-- A countable family of finitely generated subgroups witnesses failure of finite generation. -/
theorem strict_chain (h : ¬ IsMulFG B) :
    ∃ S : ℕ → Subgroup B, StrictMono S ∧ (⋃ n, (S n : Set B)).Countable := by
  classical
  have step (s : Finset B) : ∃ b, b ∉ Subgroup.closure (s : Set B) := by
    by_contra! hn
    exact h (Group.isMulFG_iff.mpr ⟨s, top_unique (fun x _ ↦ hn x)⟩)
  choose b hb using step
  let F : ℕ → Finset B := Nat.rec ∅ fun _ s ↦ insert (b s) s
  let S (n : ℕ) := Subgroup.closure {x | x ∈ F n}
  refine ⟨S, strictMono_nat_of_lt_succ fun n ↦ ?_,
    countable_iUnion fun n ↦ SatD.countable_closure_subgroup (Finset.finite_toSet (F n)).countable⟩
  have he : {x | x ∈ F (n + 1)} = insert (b (F n)) {x | x ∈ F n} := by
    ext x
    exact Finset.mem_insert
  unfold S
  rw [he]
  exact lt_of_le_not_ge (Subgroup.closure_mono (subset_insert _ _))
    fun hl ↦ hb _ (hl (Subgroup.subset_closure (mem_insert _ _)))

end TopologyByExample.HereditaryNss
