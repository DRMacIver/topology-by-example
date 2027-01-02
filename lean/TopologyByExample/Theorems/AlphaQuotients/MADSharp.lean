/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.MADBound
public import TopologyByExample.Theorems.AlphaQuotients.DeleteTips
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Sharp deletion threshold for compactified Ψ-spaces

At the almost disjointness number there is a quotient collapsing
one convergent sequence that destroys all five selection properties.
The bound is sharp on the image side as well as on the domain side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

namespace Psi

open Orthogonal

variable {A B : Set (Set ℕ)} {T : Set ℕ}

open _root_.OnePoint CardinalCharacteristics

/-- Two almost disjoint families of cardinality 𝔞, one a subfamily
of the other. Collapsing one sequence of tips passes from a compactum
with α₁ to one without α₄. -/
theorem sharp_deletion :
    ∃ A B : Set (Set ℕ), IsMADFamily A ∧ B ⊆ A ∧
      TopologyByExample.IsAlmostDisjointFamily B ∧
      #A = almostDisjointNumber ∧ #B = almostDisjointNumber ∧
      (A \ B).Countable ∧ (A \ B).Infinite ∧
      Space .one (OnePoint (PsiSpace A)) ∧ ¬Space .four (OnePoint (PsiSpace B)) ∧
      ∃ q : OnePoint (PsiSpace A) → OnePoint (PsiSpace B),
        Continuous q ∧ IsClosedMap q ∧ Surjective q ∧ q ∞ = ∞ ∧
        (∀ y, y ≠ ∞ → ∃ z, q ⁻¹' {y} = {z}) ∧
        Nonempty (OnePoint ℕ ≃ₜ ↥(q ⁻¹' {∞})) := by
  obtain ⟨A, hm, he⟩ := almostDisjointNumber_exists_witness
  have ha : TopologyByExample.IsAlmostDisjointFamily A :=
    ⟨hm.2.1.1, fun a h b h' hn ↦ hm.2.1.2 a h b h' hn⟩
  let e := hm.1.natEmbedding _
  let D := range (Subtype.val ∘ e)
  let B := A \ D
  have hd : D ⊆ A := range_subset_iff.mpr fun n ↦ (e n).property
  have hi : D.Infinite := infinite_range_of_injective
    (Subtype.val_injective.comp e.injective)
  have hc : D.Countable := countable_range _
  have he' : A \ B = D := sdiff_sdiff_cancel_left hd
  have hs : B ⊆ A := sdiff_subset
  have hb : TopologyByExample.IsAlmostDisjointFamily B :=
    ⟨fun b h' ↦ ha.infinite_members b (hs h'), ha.finite_inter.mono hs⟩
  obtain ⟨ho, hh⟩ := mad_deletion hm
  have hn : ¬Space .four (OnePoint (PsiSpace B)) := hh D hd hc hi
  have hk : #B = almostDisjointNumber := le_antisymm ((mk_le_mk_of_subset hs).trans_eq he)
    (le_of_not_gt fun h ↦ hn (strong_of_lt_almostDisjoint hb h).alphaFour)
  have hx : (A \ B).Countable := he'.symm ▸ hc
  have hy : (A \ B).Infinite := he'.symm ▸ hi
  exact ⟨A, B, hm, hs, hb, he, hk, hx, hy, ho, hn, quotient_by_deletion ha hs hx hy⟩

end Psi

end TopologyByExample.Alpha
