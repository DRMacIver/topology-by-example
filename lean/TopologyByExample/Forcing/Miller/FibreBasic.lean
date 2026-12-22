/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Coordinate
public import TopologyByExample.Forcing.TreeIteration.LocalBranches

/-!
# Splicing and evaluating protected Miller conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

attribute [local instance] millerTreeIteration

/-- An extension protecting level n at all coordinates in L. -/
def Candidate (a : Site.{u}) (n : ℕ) (L : Finset ZFSet.{u}) (p c : ZFSet.{u}) :=
  TreeIterLocal.Protected a.M a.top n L p c

variable (a : Site.{u}) {K : Set ZFSet.{u}} {p c w r q : ZFSet.{u}}

/-- Candidates form a definable class in the ground model. -/
theorem candidate_def (hp : p ∈ a.R.P) (n : ℕ) (L : Finset ZFSet.{u})
    (hL : ∀ ξ ∈ L, ξ ∈ dom p) :
    Definable1 a.M.carrier (Candidate a n L p) :=
  TreeIterLocal.definable_protected (hβ := a.top) hp n L hL

/-- Replacing a prefix below a set of protected coordinates does not
change the entry to which each later comparison refers. -/
theorem Candidate.of_splice {β : ZFSet.{u}} (hβ : β ∈ insert a.κ a.κ)
    (hp : p ∈ a.R.P) (hr : (csIterPoset a.M a.S hβ).Le r (restrict p β))
    {n : ℕ} {L : Finset ZFSet.{u}} (hL : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ β)
    (hc : Candidate a n L (csIterConcat r β p) c) : Candidate a n L p c := by
  obtain ⟨hv, _, hvp, _⟩ := csIterConcat_props a.S hβ a.top (csIter_subset_kappa a.S hβ)
    hr.mem_left hp hr
  refine ⟨hc.1.trans hvp, fun ξ hξ hl ↦ ?_⟩
  have hk := hc.2 ξ hξ hl
  unfold TreeIterKeep at hk
  rw [TreeIterLocal.concat_apply ((mem_csIterP a.S a.top).mp hp).2.1
    ((mem_csIterP a.S a.top).mp hv).2.1 (hL ξ hl).1 (hL ξ hl).2] at hk
  exact hk

namespace Site

/-- Restriction to the immediate successor does not change earlier prefixes. -/
theorem post_prev (a : Site.{u}) (p : ZFSet.{u}) :
    restrict (restrict p a.δ) a.α = restrict p a.α :=
  restrict_restrict_of_subset a.sub

/-- The entry at the active coordinate belongs to the ground pool of names. -/
theorem entry_name (hp : p ∈ a.R.P) (ha : a.α ∈ dom p) : apply p a.α ∈ a.B.B :=
  (((mem_csIterP a.S a.top).mp hp).2.2.2.2 a.α a.hα ha).1

/-- A ground condition over the generic gives a Miller tree at the coordinate. -/
theorem eval_tree (hK : IsGeneric a.P K) (hp : p ∈ a.R.P)
    (ha : a.α ∈ dom p) (hg : restrict p a.α ∈ K) :
    IsMillerTree (a.M.extend _ hK).carrier (val K (apply p a.α)) := by
  have ht := TreeIterLocal.eval_last (hξ := a.hα) hK (post_mem hp) (post_active ha)
    (by rwa [post_prev])
  rw [TreeIteration.eval, post_apply hp ha] at ht
  exact mem_millerP.mp ht


/-- Order is preserved on the evaluated tree at an active coordinate. -/
theorem eval_mono (hK : IsGeneric a.P K) (hc : a.R.Le c p)
    (ha : a.α ∈ dom p) (hg : restrict c a.α ∈ K) :
    (millerPoset (a.M.extend _ hK).carrier).Le (val K (apply c a.α))
      (val K (apply p a.α)) := by
  have ht := TreeIterLocal.eval_order (hξ := a.hα) hK
    (csIter_le_restrict a.S a.hi a.top hc) (post_active ha) (by rwa [post_prev])
  rw [TreeIteration.eval, post_apply hc.mem_right ha, post_apply hc.mem_left (active hc ha)] at ht
  exact ht

/-- Lift any refinement of the tree at an active coordinate to the
successor prefix, staying in the same generic fibre. -/
theorem lift_post (hK : IsGeneric a.P K) (hp : p ∈ a.R.P) (ha : a.α ∈ dom p)
    (hg : restrict p a.α ∈ K) {T : ZFSet.{u}}
    (ht : (millerPoset (a.M.extend _ hK).carrier).Le T (val K (apply p a.α))) :
    ∃ w, a.Q.Le w (restrict p a.δ) ∧ restrict w a.α ∈ K ∧ val K (apply w a.α) = T := by
  refine TreeIterLocal.lift_tree (hξ := a.hα) hK (post_mem hp) (post_active ha)
    (by rwa [post_prev]) ?_
  rw [TreeIteration.eval, post_apply hp ha]
  exact ht

/-- A splice using a successor condition keeps the prescribed tree
at the chosen coordinate. -/
theorem splice_post (hp : p ∈ a.R.P) (ha : a.α ∈ dom p)
    (hw : a.Q.Le w (restrict p a.δ)) :
    a.R.Le (csIterConcat w a.δ p) p ∧
      restrict (csIterConcat w a.δ p) a.α = restrict w a.α ∧
      apply (csIterConcat w a.δ p) a.α = apply w a.α := by
  obtain ⟨hv, hres, hvp, _⟩ := csIterConcat_props a.S a.hi a.top a.upper hw.mem_left hp hw
  refine ⟨hvp, ?_, ?_⟩
  · exact (post_prev a _).symm.trans (congrArg (fun q ↦ restrict q a.α) hres)
  · exact (post_apply hv (active hvp ha)).symm.trans (congrArg (fun q ↦ apply q a.α) hres)

end Site

end TopologyByExample.Forcing.MillerApprox
