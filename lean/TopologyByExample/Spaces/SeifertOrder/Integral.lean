/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Realization
import TopologyByExample.Spaces.SeifertOrder.Homology
import TopologyByExample.Theorems.OrderHomologyFree
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Integral homology of the eighty-vertex realization

There is one unmatched cell of the augmented complex, in degree three.
The cochain dual to that cell gives an isomorphism with the integers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Topology TopologyByExample.McCord

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open HomologyCert HomologyCert.Free80

private abbrev table := cert.toCert code

private def admissible : Block → Bool
  | .free l _ => l == 4
  | .pair .. => true

private theorem free_level : lall admissible table.blocks = true := by decide +kernel

private theorem free_count : (table.blocks.filter Block.isFree).length = 1 := by decide +kernel

private theorem unmatched : ∃ a : Cell, Block.free 4 a ∈ table.blocks ∧
    ∀ l b, Block.free l b ∈ table.blocks → l = 4 ∧ b = a := by
  obtain ⟨B, hB⟩ := List.length_eq_one_iff.mp free_count
  have eq (l : ℕ) (b : Cell) (h : Block.free l b ∈ table.blocks) : Block.free l b = B :=
    List.mem_singleton.mp (hB ▸ List.mem_filter.mpr ⟨h, rfl⟩)
  have h := List.mem_filter.mp (show B ∈ table.blocks.filter Block.isFree by simp [hB])
  cases B with
  | pair => simp [Block.isFree] at h
  | free l a =>
    have hl := (List.all_eq_true.mp (lall_eq _ _ ▸ free_level)) (.free l a) h.1
    have : l = 4 := by simpa [admissible] using hl
    subst l
    exact ⟨a, h.1, fun _ _ hb ↦ Block.free.inj (eq _ _ hb)⟩

private theorem paired (l : ℕ) (v : ℤ) (a b : Cell)
    (h : Block.pair l v a b ∈ table.blocks) : IsUnit v := by
  have hu : lall Block.unitZ table.blocks = true := by decide +kernel
  rcases units hu l v a b h with rfl | rfl <;> simp

private def toOrder (k : ℕ) :
    SingularHomology ℤ Space k ≃ₗ[ℤ] SingularHomology ℤ code.Space k :=
  (compare.homologyEquiv ℤ k).trans (Homeomorph.singularHomologyEquiv ℤ upper k)

/-- The top integral homology of the realization is infinite cyclic. -/
def thirdHomology : SingularHomology ℤ Space 3 ≃ₗ[ℤ] ℤ := by
  have ha := unmatched.choose_spec.1
  have h := unmatched.choose_spec.2
  exact (toOrder 3).trans (homologyEquivInt (m := 2) (FCert.sound ok)
    ha (fun b hb ↦ (h 4 b hb).2) (paired 4))

/-- The only nonzero positive homology group is in degree three. -/
theorem otherHomology {n : ℕ} (hn : 0 < n) (hne : n ≠ 3) :
    Subsingleton (SingularHomology ℤ Space n) := by
  obtain _ | m := n
  · omega
  have : Subsingleton (SingularHomology ℤ code.Space (m + 1)) := by
    obtain ⟨_, _, h⟩ := unmatched
    refine (OrderHomologyR.subsingleton_singularHomology_succ_iff ℤ m).mpr
      (exact_succ (FCert.sound ok) ?_ (paired (m + 2)))
    intro a ha
    have := (h (m + 2) a ha).1
    omega
  exact (toOrder (m + 1)).injective.subsingleton

assert_standard_axioms thirdHomology
assert_standard_axioms otherHomology

end TopologyByExample.FinitePoset.SmallOrders.Seifert
