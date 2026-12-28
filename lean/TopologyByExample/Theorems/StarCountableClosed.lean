/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarClosedSets
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Operators.CocountableRefinement
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Point stars avoiding countable sets

A closed discrete set of size continuum can index all countable sequences
in a space of size at most continuum, with room to repeat each one
uncountably often. If countable sets are closed this prevents any countable
set from meeting a prescribed neighbourhood of each point in that set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Function Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Closed countable sets allow the neighbourhoods of a large discrete set
to rule out every countable star selection. -/
theorem StarCover.StronglyStarLindelof.no_closedDiscreteContinuum
    (h : StarCover.StronglyStarLindelof X) [hc : CountableSetsClosed X] (hx : #X ≤ 𝔠) :
    ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, hd, hi, hu⟩
  have : Uncountable D := aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le hu)
  have : Nonempty X := Nonempty.map Subtype.val (inferInstance : Nonempty D)
  have he : #((ℕ → X) × D) ≤ #D := by
    simp only [mk_prod, mk_arrow, mk_nat, lift_aleph0, lift_id, lift_uzero]
    refine le_trans (mul_le_mul ((power_le_power_right hx).trans_eq continuum_power_aleph0)
      ((mk_set_le D).trans hx) (by simp) (by simp)) ?_
    rwa [mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := he
  let f : (ℕ → X) × D → X := Subtype.val ∘ e
  let U (i : (ℕ → X) × D) := (range i.1 \ {f i})ᶜ
  have ho (i) : IsOpen (U i) :=
    (hc.out _ ((countable_range i.1).mono sdiff_subset)).isOpen_compl
  obtain ⟨A, ha, hm⟩ := StarCover.PointStar.hit_discrete h hd hi
    (f := f) (Subtype.val_injective.comp e.injective) (fun i ↦ (e i).property)
    U ho (fun i h ↦ h.2 rfl)
  have hA : A.Countable := ha
  obtain ⟨s, hs⟩ := countable_iff_exists_subset_range.mp hA
  have hf (d : D) : f (s, d) ∈ A := by
    obtain ⟨x, hxa, hxu⟩ := hm (s, d)
    have : x = f (s, d) := by_contra fun hn ↦ hxu ⟨hs hxa, hn⟩
    exact this ▸ hxa
  have hi' : Injective f := Subtype.val_injective.comp e.injective
  have hfi : Injective (fun d : D ↦ f (s, d)) :=
    fun _ _ h ↦ (Prod.mk.inj (hi' h)).2
  exact not_countable (countable_univ_iff.mp ((hA.preimage hfi).mono fun d _ ↦ hf d))

/-- A cocountable refinement preserves closed discrete subsets, with their cardinalities. -/
theorem CocountableRefinement.closedDiscreteContinuum
    (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) :
    ∃ D : Set (CocountableRefinement X), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨D, hd, hi, hu⟩ := h
  refine ⟨toOrig ⁻¹' D, hd.preimage continuous_toOrig,
    hi.preimage continuous_toOrig.continuousOn toOrig_injective, hu.trans ?_⟩
  exact mk_le_of_injective (f := fun x : D ↦ (⟨ofOrig x.val, x.property⟩ : toOrig ⁻¹' D))
    fun _ _ h ↦ Subtype.ext (congrArg (toOrig ∘ Subtype.val) h)

end TopologyByExample
