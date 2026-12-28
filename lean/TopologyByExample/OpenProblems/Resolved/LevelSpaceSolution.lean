/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.FiniteMatchFaithful
public import TopologyByExample.OpenProblems.Resolved.FiniteMatchSyntax
public import TopologyByExample.OpenProblems.Resolved.LevelSpaceInvariants

/-!
# Consistently, spaces with small `i`-weight have function spaces which are not `d`-separable

Relative to a supercompact cardinal it is consistent that there is a Tychonoff space whose
`i`-weight is at most its spread, but whose function space is not `d`-separable. In the extension
of a model with a supercompact cardinal `κ` by `κ` Cohen reals, the continuum `κ` is a regular
limit cardinal, and a well-ordered set of type `κ` has finite matches, which is all that the
construction of the space needs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal Set

namespace TopologyByExample.OpenProblems.Resolved.LevelSpace

open Forcing FiniteMatch

/-- It is consistent relative to a supercompact cardinal that the continuum is a regular limit
cardinal and families of sequences of pairwise disjoint finite partial functions on small sets have
common matches. -/
@[expose] noncomputable def regularLimitMatchingConsistent :
    ConsistentRelativeToSupercompact RegularLimitMatching where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := (exists_sentence.choose_spec.2 Set.univ).trans faithful
  model M _ h := by
    obtain ⟨N, hN⟩ := exists_model M h
    exact ⟨N, (exists_sentence.choose_spec.2 N.carrier).mpr hN⟩

/-- The principle provides a well-ordered set as in the construction of the space. -/
theorem exists_index (h : RegularLimitMatching) : ∃ (I : Type) (_ : LinearOrder I),
    WellFoundedLT I ∧ #I = 𝔠 ∧ IsLimitIndex I ∧ HasFiniteMatches I := by
  classical
  obtain ⟨I, r, hr, hI, hsmall, hlim, hbd, hmatch⟩ := h
  let _ : LinearOrder I := linearOrderOfSTO r
  have hwf : WellFoundedLT I := ⟨fun a ↦ hr.wf.apply a⟩
  refine ⟨I, inferInstance, hwf, hI, ⟨⟨hI ▸ aleph0_le_continuum, ?_⟩, hI ▸ aleph0_lt_continuum,
    fun a ↦ hI ▸ hsmall a, hlim⟩, hmatch⟩
  have hc : (#I).ord = Ordinal.type (α := I) (· < ·) := by
    refine le_antisymm (ord_le.mpr (Ordinal.card_type _).ge) (not_lt.mp fun h ↦ ?_)
    obtain ⟨a, ha⟩ := Ordinal.typein_surj (α := I) (· < ·) h
    refine (hsmall a).ne ?_
    change (Ordinal.typein (α := I) (· < ·) a).card = 𝔠
    rw [ha, card_ord, hI]
  rw [hc, Ordinal.cof_type, Order.le_cof_iff]
  intro S hS
  by_contra hlt
  obtain ⟨a, ha⟩ := IsLimitIndex.exists_level (not_le.mp hlt)
  obtain ⟨e⟩ := Cardinal.eq.mp ha
  obtain ⟨b, hb⟩ := hbd a fun x ↦ (e x).val
  obtain ⟨s, hs, hbs⟩ := hS b
  have h := hb (e.symm ⟨s, hs⟩)
  rw [e.apply_symm_apply] at h
  exact not_lt_of_ge hbs h

/-- If the continuum is a regular limit cardinal with finite matches, then there is a Tychonoff
space whose `i`-weight is at most its spread and whose function space is not `d`-separable. -/
theorem op3512 (h : RegularLimitMatching) :
    ¬ QagtPartQ2.TkachukIWeightLeSpreadImpliesCpDSeparable := by
  obtain ⟨I, _, _, hc, hI, hm⟩ := exists_index h
  exact hI.not_implies hc hm

end TopologyByExample.OpenProblems.Resolved.LevelSpace
