/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LastIndependent
public import TopologyByExample.Theorems.CellLike.Permanent

/-!
# Triangular change of filtered representatives

Replacing a target by the boundary of its source changes that entry on
the second page by a sum of source entries in the same bidegree. This
preserves spanning and independence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset
open scoped symmDiff

namespace Resolution

variable {B E : SSet.{0}} {I : Type*} {f : E ⟶ B}
  {R : Resolution f I} {u : I → Co E} {n p : ℕ}

/-- A triangular change fixing all sources. -/
structure Triangular (R : Resolution f I) (u : I → Co E) : Prop where
  fixed : ∀ ⦃i⦄, R.source i → R.term i = u i
  lower : ∀ i, ∃ s, R.Level (R.deg i) (R.wt i) s ∧ (∀ j ∈ s, R.source j) ∧
    EqF f (R.wt i) (R.wt i - 1) (R.term i) (u i + ∑ j ∈ s, u j)

namespace Triangular

variable (h : R.Triangular u)

include h

theorem equal_on_sources {s : Finset I} (hs : ∀ i ∈ s, R.source i) :
    R.combine s = ∑ i ∈ s, u i :=
  sum_congr rfl fun i hi ↦ h.fixed (hs i hi)

theorem correction {s : Finset I} (hs : R.Level n p s) :
    ∃ t, R.Level n p t ∧ (∀ j ∈ t, R.source j) ∧
      EqF f p (p - 1) (R.combine s) ((∑ i ∈ s, u i) + ∑ j ∈ t, u j) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨∅, hs, fun i hi ↦ False.elim (notMem_empty i hi), ?_⟩
    rw [combine_empty, sum_empty, add_zero]
    exact EqF.refl _
  | @insert i s hi ih =>
    obtain ⟨a, ha, ha', he⟩ := h.lower i
    obtain ⟨hd, hw⟩ := hs i (mem_insert_self _ _)
    rw [hd, hw] at ha
    rw [hw] at he
    obtain ⟨b, hb, hb', hg⟩ := ih fun j hj ↦ hs _ (mem_insert_of_mem hj)
    refine ⟨a ∆ b, R.level_add ha hb, ?_, ?_⟩
    · intro j hj
      rcases mem_symmDiff.mp hj with e | e
      · exact ha' j e.1
      · exact hb' j e.1
    · rw [sum_symmDiff, sum_insert hi, add_add_add_comm]
      have e : R.combine (insert i s) = R.term i + R.combine s := sum_insert hi
      rw [e]
      exact he.add hg

theorem replace {s : Finset I} (hs : R.Level n p s) :
    ∃ t, R.Level n p t ∧ EqF f p (p - 1) (∑ i ∈ s, u i) (R.combine t) := by
  classical
  obtain ⟨v, hv, hv', he⟩ := h.correction hs
  refine ⟨s ∆ v, R.level_add hs hv, ?_⟩
  rw [combine_add, h.equal_on_sources hv']
  have g := he.add (EqF.refl (∑ i ∈ v, u i))
  rw [cancel_right] at g
  exact g.symm

theorem complete (he : ∀ ⦃a⦄, Pure n a → W f p a → W f (p + 2) (d a) →
    ∃ s, R.Level n p s ∧ EqF f p (p - 1) a (∑ i ∈ s, u i)) : R.Complete n p := by
  intro a ha hw hd
  obtain ⟨s, hs, h₁⟩ := he ha hw hd
  obtain ⟨t, ht, h₂⟩ := h.replace hs
  exact ⟨t, ht, h₁.trans h₂⟩

theorem independent (hi : ∀ ⦃s⦄, R.Level n p s →
    EqF f p (p - 1) (∑ i ∈ s, u i) 0 → s = ∅) : R.Independent n p := by
  classical
  intro s hs he
  obtain ⟨t, ht, ht', h₁⟩ := h.correction hs
  have h₂ : s ∆ t = ∅ := hi (R.level_add hs ht) (by
    rw [sum_symmDiff]
    exact h₁.symm.trans he)
  have e := symmDiff_eq_empty.mp h₂
  subst t
  rw [h.equal_on_sources ht'] at he
  exact hi hs he

theorem old_independent (hi : R.Independent n p) (hs : ∀ i, R.deg i = n →
    R.wt i = p → ¬R.source i) {s : Finset I} (hl : R.Level n p s)
    (he : EqF f p (p - 1) (∑ i ∈ s, u i) 0) : s = ∅ := by
  obtain ⟨v, hv, hv', h₁⟩ := h.correction hl
  have e : v = ∅ := eq_empty_iff_forall_notMem.mpr fun i hi ↦
    hs i (hv i hi).1 (hv i hi).2 (hv' i hi)
  rw [e, sum_empty, add_zero] at h₁
  exact hi hl (h₁.trans he)

end Triangular

end Resolution

end TopologyByExample.CellLike
