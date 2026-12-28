/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Iterands.Stem
import Mathlib.Data.Finset.Lattice.Fold

/-!
# Limits of Boolean-valued natural numbers

A Boolean ultralimit preserves disjointness but need not preserve a countable
join. Reserve any remaining part of the unit for zero. Avoiding this chosen
limit value implies avoiding the original values on a large set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation.Stem

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- Complete a disjoint sequence by assigning any missing part to zero. -/
def fill (p : ℕ → B) (h : Pairwise fun j k => Disjoint (p j) (p k)) : NatName B where
  val j := p j ⊔ if j = 0 then (⨆ k, p k)ᶜ else ⊥
  total := by
    refine top_unique ((sup_compl_eq_top (x := ⨆ k, p k)).ge.trans
      (sup_le (iSup_le fun j => le_iSup_of_le j le_sup_left) (le_iSup_of_le 0 ?_)))
    rw [ite_eq_left rfl]
    exact le_sup_right
  disjoint := by
    intro j k hjk
    rw [disjoint_sup_left, disjoint_sup_right, disjoint_sup_right]
    refine ⟨⟨h hjk, ?_⟩, ⟨?_, ?_⟩⟩
    · split
      · exact (le_iSup p j).disjoint_compl_right
      · exact disjoint_bot_right
    · split
      · exact (le_iSup p k).disjoint_compl_right.symm
      · exact disjoint_bot_left
    · by_cases hj : j = 0
      · rw [ite_eq_right (show k ≠ 0 by omega)]
        exact disjoint_bot_right
      · rw [ite_eq_right hj]
        exact disjoint_bot_left

variable (T : BoundedLatticeHom (ℕ → B) B)

/-- A choice of limit for an arbitrary sequence of integer names. -/
def limitNat (x : ℕ → NatName B) : NatName B :=
  fill (fun j => T fun m => (x m).val j) (by
    intro j k hjk
    have h : Disjoint (fun m => (x m).val j) (fun m => (x m).val k) :=
      disjoint_iff.mpr (funext fun m => disjoint_iff.mp ((x m).disjoint hjk))
    exact h.map T)

theorem le_limitNat (x : ℕ → NatName B) (j : ℕ) :
    T (fun m => (x m).val j) ≤ (limitNat T x).val j := le_sup_left

theorem allowed_three (n j : ℕ) (x : NatName B) : allowed 3 n j x = (x.val j)ᶜ := by
  refine le_antisymm (iSup₂_le fun k hk =>
    (x.disjoint (show k ≠ j from hk)).le_compl_right) ?_
  rw [← inf_top_eq (x.val j)ᶜ, ← x.total, inf_iSup_eq]
  refine iSup_le fun k => ?_
  rcases eq_or_ne k j with rfl | h
  · exact disjoint_compl_left.le_bot.trans bot_le
  · exact le_iSup₂_of_le k h inf_le_right

theorem allowed_limit (x : ℕ → NatName B) (n j : ℕ) :
    allowed 3 n j (limitNat T x) ≤ T (fun m => allowed 3 n j (x m)) := by
  simp only [allowed_three]
  change _ ≤ T (fun m => (x m).val j)ᶜ
  rw [map_compl']
  exact compl_le_compl (le_limitNat T x j)

/-- Finite conjunction commutes with taking the limit. -/
theorem map_finite {ι : Type v} (r : Finset ι) (w : ι → ℕ → B) :
    T (fun m => ⨅ j ∈ r, w j m) = ⨅ j ∈ r, T (w j) := by
  have h : (fun m => ⨅ j ∈ r, w j m) = r.inf w := by
    funext m
    simp only [Finset.inf_eq_iInf, iInf_apply]
  rw [h, map_finset_inf, Finset.inf_eq_iInf]
  rfl

end TopologyByExample.Forcing.Preparation.Stem
