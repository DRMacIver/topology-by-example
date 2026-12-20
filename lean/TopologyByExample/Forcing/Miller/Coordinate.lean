/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.Miller
public import TopologyByExample.Forcing.TreeIteration.LocalSuccessor
public import TopologyByExample.Forcing.Laver.AgreementNodeAvoid

/-!
# Prefixes on either side of a Miller coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace MillerApprox

open TransitiveModel

attribute [local instance] millerTreeIteration

/-- A coordinate in the countable support iteration of Miller forcing. -/
structure Site where
  /-- Ground model. -/
  M : CTM.{u}
  /-- Coordinate carrying the tree. -/
  α : ZFSet.{u}
  /-- The coordinate is below the length of the iteration. -/
  hα : α ∈ aleph2In M.carrier

namespace Site

variable (a : Site.{u})

/-- The length of the iteration. -/
abbrev κ := aleph2In a.M.carrier

/-- The iteration spec. -/
abbrev S := millerIterSpec a.M

/-- The successor stage. -/
abbrev δ := insert a.α a.α

theorem lo : a.α ∈ insert a.κ a.κ := ZFSet.mem_insert_of_mem _ a.hα

theorem hi : a.δ ∈ insert a.κ a.κ := TreeIterLocal.succ_mem a.M a.hα

theorem top : a.κ ∈ insert a.κ a.κ := ZFSet.mem_insert _ _

theorem lt : a.α ∈ a.δ := ZFSet.mem_insert _ _

theorem sub : a.α ⊆ a.δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h

theorem lower : a.α ⊆ a.κ := csIter_subset_kappa a.S a.lo

theorem upper : a.δ ⊆ a.κ := csIter_subset_kappa a.S a.hi

theorem hm : a.α ∈ a.M.carrier := csIter_mem_M a.S a.lo

theorem dm : a.δ ∈ a.M.carrier := csIter_mem_M a.S a.hi

/-- The initial segment. -/
abbrev P := csIterPoset a.M a.S a.lo

/-- The segment including the chosen Miller tree. -/
abbrev Q := csIterPoset a.M a.S a.hi

/-- The full iteration. -/
abbrev R := millerIterPoset a.M

/-- The iterand as a collection of names. -/
abbrev B := csIterStageQ a.M a.S a.hα

/-- The filter restricted to the chosen stage. -/
abbrev cut (G : Set ZFSet.{u}) := {p | p ∈ a.P.P ∧ p ∈ G}

variable {a} {p q : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem prev_mem (hp : p ∈ a.R.P) : restrict p a.α ∈ a.P.P :=
  (csIter_le_restrict a.S a.lo a.top (ForcingPoset.Le.refl hp)).mem_left

theorem post_mem (hp : p ∈ a.R.P) : restrict p a.δ ∈ a.Q.P :=
  (csIter_le_restrict a.S a.hi a.top (ForcingPoset.Le.refl hp)).mem_left

theorem post_active (ha : a.α ∈ dom p) : a.α ∈ dom (restrict p a.δ) := by
  rw [dom_restrict]
  exact ZFSet.mem_inter.mpr ⟨ha, a.lt⟩

theorem post_apply (hp : p ∈ a.R.P) (ha : a.α ∈ dom p) :
    apply (restrict p a.δ) a.α = apply p a.α :=
  apply_restrict ((mem_csIterP a.S a.top).mp hp).2.1 ha a.lt

theorem cut_generic (a : Site.{u}) (hG : IsGeneric a.R G) : IsGeneric a.P (a.cut G) :=
  csIter_generic_restrict a.S a.lo a.top a.lower hG

theorem in_cut (a : Site.{u}) (hG : IsGeneric a.R G) (hp : p ∈ G) :
    restrict p a.α ∈ a.cut G := by
  have hl := csIter_le_restrict_self a.S a.lo a.top a.lower (hG.subset hp)
  exact ⟨prev_mem (hG.subset hp), hG.upward hp hl.mem_right hl⟩

theorem active (h : a.R.Le q p) (ha : a.α ∈ dom p) : a.α ∈ dom q :=
  ((csIterPoset_le_iff a.S a.top).mp h).2.2.1 ha

theorem active_post (h : a.Q.Le q p) (ha : a.α ∈ dom p) : a.α ∈ dom q :=
  ((csIterPoset_le_iff a.S a.hi).mp h).2.2.1 ha

end Site

end MillerApprox

end TopologyByExample.Forcing
