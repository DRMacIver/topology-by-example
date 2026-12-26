/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.SectionValues
public import TopologyByExample.Forcing.Cichon.Maximum.Transfer

/-!
# Passing between the section statements and the ideals

The section formulas give the cardinalities defined using arbitrary
sets of points in the model. Any charts certified for the two section
tests suffice. The fixed tables for clopens and words supply such charts
in every generic extension of a sufficiently closed hull.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Cichon Thinning Filter

/-- The two readings of the sections admit certified charts in the model. -/
def HasCharts (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  Certified N NullTest (nullProblem N) ∧ Certified N MeagreRegion (meagreProblem N)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {v : Fin 10 → ZFSet.{u}} {e : Pattern 4}

theorem HasCharts.of_tables (hn : Sequence.table Clopen.value ∈ N) (hm : Cylinder.table ∈ N) :
    HasCharts N :=
  ⟨Clopen.certified hn, Cylinder.certified hm⟩

open ZFSet in
private theorem uncountable_of_least {K : ZFSet.{u}} {P : ZFSet.{u} → Prop}
    (h : LeastSizeIn N P K) (hp : ∀ d ∈ N, IsCountableIn N d → ¬ P d) : omega ∈ K := by
  have hn (hs : K ⊆ omega) : False := by
    obtain ⟨d, hd, hi, he⟩ := h.2.2.1
    exact hp _ hd (isCountableIn_of_hasInjectionIn hd h.1 hi (hasInjectionIn_of_subset h.1 hs)) he
  rcases IsOrdinal.mem_trichotomous isOrdinal_omega h.2.1.1 with h | he | h
  · exact h
  · exact (hn (he ▸ fun _ hx => hx)).elim
  · exact (hn (isOrdinal_omega.isTransitive _ h)).elim

open ZFSet in
theorem SigmaIdealIn.add_uncountable {X K : ZFSet.{u}} {J : ZFSet.{u} → Prop}
    (h : SigmaIdealIn N X J) (ha : LeastSizeIn N (AdditiveIn N J) K) : omega ∈ K := by
  refine uncountable_of_least ha fun F hF hc he => ?_
  obtain ⟨S, hS, hs⟩ := he.2 _ (TransitiveModel.sUnion_mem hF) (h.union hF hc he.1)
  exact hs fun _ hx => mem_sUnion.mpr ⟨S, hS, hx⟩

theorem SigmaIdealIn.non_uncountable {X K : ZFSet.{u}} {J : ZFSet.{u} → Prop}
    (h : SigmaIdealIn N X J) (hu : LeastSizeIn N (NonIn X J) K) : ZFSet.omega ∈ K :=
  uncountable_of_least hu fun _ hd hc he => he.2 (h.countable hd he.1 hc)

/-- Agreement with all twelve assertions on the actual point sets in the model. -/
theorem HasCharts.exact_iff (h : HasCharts N) :
    SectionValues N v ↔ ExactIn N v := by
  obtain ⟨hn, hm⟩ := h
  have hi := hn.internal null_syntax
  have hj := hm.internal meagre_syntax
  obtain ⟨_, hπ⟩ := exists_cantorMap (N := N)
  have ht := hπ.presentation hi
  constructor
  · rintro ⟨ho, ha, hv, hb, ham, hnm, hvm, hd, hfm, hu, hf, he, h₁, h₂, h₃, h₄⟩
    have hna := ht.add_iff.mp (hn.inclusion.dual.minimum.mpr ha)
    have hnu := ht.non_iff.mp (hn.neg.minimum.mpr hu)
    have hma := hj.add_iff.mp (hm.inclusion.dual.minimum.mpr ham)
    have hmu := hj.non_iff.mp (hm.neg.minimum.mpr hnm)
    exact ⟨firstUncountable_iff.mp ho, hi, hj, ht.sigmaIdeal hna hnu h₁ h₂,
      hj.baire.sigmaIdeal hma hmu h₃ h₄,
      hna,
      ht.cov_iff.mp (hn.swap.minimum.mpr hv),
      minimum_unbounded_iff.mp hb, hma,
      hmu, hj.cov_iff.mp (hm.swap.minimum.mpr hvm),
      minimum_dominating_iff.mp hd, hj.cof_iff.mp (hm.inclusion.minimum.mpr hfm),
      hnu, ht.cof_iff.mp (hn.inclusion.minimum.mpr hf),
      minimum_continuum_iff.mp he⟩
  · intro h
    exact ⟨firstUncountable_iff.mpr h.one,
      hn.inclusion.dual.minimum.mp (ht.add_iff.mpr h.addNull),
      hn.swap.minimum.mp (ht.cov_iff.mpr h.covNull), minimum_unbounded_iff.mpr h.bounding,
      hm.inclusion.dual.minimum.mp (hj.add_iff.mpr h.addMeagre),
      hm.neg.minimum.mp (hj.non_iff.mpr h.nonMeagre),
      hm.swap.minimum.mp (hj.cov_iff.mpr h.covMeagre), minimum_dominating_iff.mpr h.dominating,
      hm.inclusion.minimum.mp (hj.cof_iff.mpr h.cofMeagre),
      hn.neg.minimum.mp (ht.non_iff.mpr h.nonNull),
      hn.inclusion.minimum.mp (ht.cof_iff.mpr h.cofNull),
      minimum_continuum_iff.mpr h.continuum, h.nullIdeal.add_uncountable h.addNull,
      h.nullIdeal.non_uncountable h.nonNull, h.meagreIdeal.add_uncountable h.addMeagre,
      h.meagreIdeal.non_uncountable h.nonMeagre⟩

theorem HasCharts.pattern_iff (h : HasCharts N) :
    SectionPattern N e ↔ PatternIn N e :=
  exists_congr fun _ => and_congr h.exact_iff Iff.rfl

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
variable {p : Targets.{u} 4}

theorem eventually_charts (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B] :
    ∀ᶠ t in frames B, HasCharts t.N := by
  filter_upwards [Clopen.table_fixed.in_extension B, Cylinder.table_fixed.in_extension B]
    with _ hn hm using HasCharts.of_tables hn hm

theorem reflect_sections (h : Cichon.Forces B p) (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, SectionValues t.N (entries t.s p) := by
  filter_upwards [eventually_charts B, h.reflect_exact hc] with _ ht hv using ht.exact_iff.mpr hv

theorem reflect_section_pattern (h : Cichon.Forces B p) (hc : BooleanCCC B) (he : p.Matches e) :
    ∀ᶠ t in frames B, SectionPattern t.N e := by
  filter_upwards [reflect_sections h hc, eventually_frame (eventually_gaps he)] with t hv hg
  exact ⟨entries t.s p, hv, hg⟩

end TopologyByExample.Forcing.Reflection
