/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Bounds

/-!
# Finite covers by subgroups of vanishing

Suppose a scalar function is locally constant on cosets of finite-index
subgroups. Among subgroups of bounded index on which it vanishes there
is a finite cofinal family. The key step gives finitely many strict
shrinks whenever the current subgroup contains a nonzero value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D : Type} [AddCommGroup D] {f : D → UnitAddCircle}

/-- Local constancy for a scalar-valued map. -/
def Scalar (f : D → UnitAddCircle) : Prop :=
  ∀ v, ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ z ∈ M, f (v + z) = f v

theorem shrink (h : Scalar f) {L : AddSubgroup D} [L.FiniteIndex]
    (hn : ∃ x ∈ L, f x ≠ 0) :
    ∃ S : Set (AddSubgroup D), S.Finite ∧ (∀ J ∈ S, J.FiniteIndex ∧ J < L) ∧
      ∀ A : AddSubgroup D, A ≤ L → (∀ x ∈ A, f x = 0) → ∃ J ∈ S, A ≤ J := by
  obtain ⟨v, hv, hn⟩ := hn
  obtain ⟨M, hM, hm⟩ := h v
  let S := (fun J : AddSubgroup D ↦ L ⊓ J) '' Ici M
  refine ⟨S \ {L}, ((overgroups M).image _).sdiff, ?_, fun A ha hz ↦ ?_⟩
  · rintro _ ⟨⟨J, hj, rfl⟩, hne⟩
    have := AddSubgroup.finiteIndex_of_le (show M ≤ J from hj)
    exact ⟨inferInstance, lt_of_le_of_ne inf_le_left hne⟩
  refine ⟨L ⊓ (A ⊔ M), ⟨⟨_, mem_Ici.mpr le_sup_right, rfl⟩, ?_⟩, le_inf ha le_sup_left⟩
  intro he
  have hx : v ∈ L ⊓ (A ⊔ M) := by rw [show L ⊓ (A ⊔ M) = L from he]; exact hv
  obtain ⟨a, ha', m, hm', he⟩ := AddSubgroup.mem_sup.mp hx.2
  apply hn
  rw [← hm (-m) (M.neg_mem hm'), ← he, add_neg_cancel_right, hz _ ha']

theorem cover_aux (h : Scalar f) (n : ℕ) (L : AddSubgroup D) [L.FiniteIndex] :
    ∃ S : Set (AddSubgroup D), S.Finite ∧
      (∀ J ∈ S, J.FiniteIndex ∧ ∀ x ∈ J, f x = 0) ∧
      ∀ A : AddSubgroup D, A ≤ L → 0 < A.relIndex L → A.relIndex L ≤ n →
        (∀ x ∈ A, f x = 0) → ∃ J ∈ S, A ≤ J := by
  induction n generalizing L with
  | zero =>
    exact ⟨∅, finite_empty, by simp, fun _ _ hp hn ↦ (hp.not_ge hn).elim⟩
  | succ n ih =>
    by_cases hz : ∀ x ∈ L, f x = 0
    · refine ⟨{L}, finite_singleton _, ?_, fun _ ha _ _ _ ↦ ⟨L, rfl, ha⟩⟩
      rintro _ (rfl : _ = L)
      exact ⟨inferInstance, hz⟩
    push Not at hz
    obtain ⟨S, hs, hS, hh⟩ := shrink h hz
    choose T ht hT h' using fun J : S ↦ @ih J.val (hS _ J.property).1
    have : Finite S := hs.to_subtype
    refine ⟨⋃ J, T J, finite_iUnion ht, ?_, fun A ha hp he hf ↦ ?_⟩
    · intro L hL
      obtain ⟨J, hj⟩ := mem_iUnion.mp hL
      exact hT _ _ hj
    obtain ⟨J, hj, hle⟩ := hh A ha hf
    obtain ⟨hp', hlt'⟩ := decrease hle (hS _ hj).2 hp
    obtain ⟨M, hm, hM⟩ := h' ⟨J, hj⟩ A hle hp' (show A.relIndex J ≤ n by omega) hf
    exact ⟨M, mem_iUnion.mpr ⟨_, hm⟩, hM⟩

end TopologyByExample.OpenProblems.Resolved.BohrLocal
