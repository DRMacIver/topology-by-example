/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Pieces
import Mathlib.Tactic

/-!
# Compactifying a countable sum

The point at infinity of a countable sum belongs to the next
derivative whenever a point of the old derivative exists in the
summand. Every compact set meets just finitely many copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

open scoped _root_.OnePoint

variable {X : Type} [TopologicalSpace X]

/-- Add a common point at infinity to countably many copies. -/
abbrev Step (X : Type) := OnePoint (ℕ × X)

/-- The inclusion of the n-th copy. -/
def copy (n : ℕ) (x : X) : Step X := ↑(n, x)

theorem copy_open (n : ℕ) : IsOpenEmbedding (copy n : X → Step X) := by
  have hr : range (Prod.mk n : X → ℕ × X) = Prod.fst ⁻¹' {n} := by
    ext ⟨i, x⟩
    simp [eq_comm]
  have ho : IsOpenEmbedding (Prod.mk n : X → ℕ × X) :=
    ⟨isEmbedding_prodMkRight n, hr.symm ▸ (isOpen_discrete _).preimage continuous_fst⟩
  exact OnePoint.isOpenEmbedding_coe.comp ho

theorem infty_survives {α : Ordinal.{0}}
    (h : ∀ β < α, (iteratedDerivedSet (univ : Set X) β).Nonempty) :
    (∞ : Step X) ∈ iteratedDerivedSet univ α := by
  induction α using Ordinal.limitRecOn with
  | zero => simp
  | limit α ha ih =>
    rw [iteratedDerivedSet_limit ha]
    exact mem_iInter₂.mpr fun β hb ↦ ih β hb (fun γ hγ ↦ h γ (hγ.trans hb))
  | add_one α ih =>
    have ha : α < α + 1 := Order.lt_succ _
    obtain ⟨x, hx⟩ := h α ha
    rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, mem_derivedSet,
      accPt_iff_nhds]
    refine ⟨fun U hu ↦ ?_, ih (fun γ hγ ↦ h γ (hγ.trans ha))⟩
    obtain ⟨K, ⟨_, hk⟩, hs⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hu
    obtain ⟨n, hn⟩ := ((hk.image continuous_fst).finite_of_discrete).exists_notMem
    exact ⟨copy n x,
      ⟨hs (Or.inl ⟨(n, x), fun h ↦ hn (mem_image_of_mem _ h), rfl⟩),
        (Weiss.mem_derivative_iff (copy_open n) x α).mpr hx⟩,
      OnePoint.coe_ne_infty _⟩

theorem step_empty {α : Ordinal.{0}} (h : iteratedDerivedSet (univ : Set X) α = ∅) :
    iteratedDerivedSet (univ : Set (Step X)) (α + 1) = ∅ := by
  have he {x : Step X} (hx : x ∈ iteratedDerivedSet univ α) : x = ∞ := by
    by_contra hne
    obtain ⟨⟨n, y⟩, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hne
    exact h.subset ((Weiss.mem_derivative_iff (copy_open n) y α).mp hx)
  rw [iteratedDerivedSet_succ, relDerivedSet_apply]
  apply eq_empty_of_forall_notMem
  rintro x ⟨hx, hh⟩
  obtain ⟨y, ⟨_, hy⟩, hn⟩ := accPt_iff_nhds.mp (mem_derivedSet.mp hx) univ univ_mem
  exact hn ((he hy).trans (he hh).symm)

end TopologyByExample.OpenProblems.Resolved.GluedHeights
