/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0769.Codes
public import TopologyByExample.OpenProblems.Solutions.TbeOp0769.Fibres

/-!
# TBE-OP-0769. A nonproper join of proper ideal forcings

We refute the proposition as formulated with Borel hulls and no descriptive
complexity hypothesis on the family of small sets. Both ideals have small
singletons and every positive condition splits. The space is the product
of Cantor space and the real line. The metric bridge follows TbeOp0573.

The catalogue attributes the question to J. Zapletal, *Forcing Idealized*.
The argument here concerns the stated hypotheses, without any additional
definability conventions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0769

open Set Function Filter Topology
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OrdinalCombinatorics

open TopologicalSpace

private theorem polish (X : Type) [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
    [SecondCountableTopology X] : IsPolishSpace X := by
  let := completelyMetrizableMetric X
  have := complete_completelyMetrizableMetric X
  refine ⟨inferInstance, dist, fun _ _ => dist_nonneg, fun _ _ => dist_eq_zero,
    dist_comm, dist_triangle, ?_, ?_⟩
  · intro U
    rw [Metric.isOpen_iff]
    refine forall₂_congr fun x _ => ?_
    constructor
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, fun y hy => h (by rwa [Metric.mem_ball, dist_comm])⟩
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, fun {y} hy => h y (by rwa [Metric.mem_ball, dist_comm] at hy)⟩
  · intro u hu
    obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff.mpr hu)
    exact ⟨x, Metric.tendsto_atTop.mp hx⟩

/-- A positive set splits into two positive pieces along an open set.
In particular each condition admits incompatible refinements. -/
theorem splits {X : Type} [TopologicalSpace X] [T1Space X] [SecondCountableTopology X]
    {I : Set (Set X)} (hi : IsSigmaIdealOn I) (hs : ∀ x : X, {x} ∈ I)
    (p : IdealPoset X I) : ∃ U, IsOpen U ∧ p.val ∩ U ∉ I ∧ p.val \ U ∉ I := by
  classical
  by_contra h
  obtain ⟨u, hu⟩ := ((countable_countableBasis X).insert ∅).exists_eq_range
    (insert_nonempty _ _)
  let f := fun n => if p.val ∩ u n ∈ I then p.val ∩ u n else p.val \ u n
  have hsmall (n) : f n ∈ I := by
    have hb : u n ∈ insert ∅ (countableBasis X) := hu.symm ▸ mem_range_self n
    have ho : IsOpen (u n) := by
      rcases hb with hn | hn
      · rw [hn]
        exact isOpen_empty
      · exact isOpen_of_mem_countableBasis hn
    unfold f
    split
    · assumption
    · exact Classical.byContradiction fun hn => h ⟨_, ho, by assumption, hn⟩
  have hU := hi.2.2.2 f hsmall
  have hex : ∃ x ∈ p.val, x ∉ ⋃ n, f n := by
    by_contra! hn
    exact p.property.2 (hi.2.2.1 _ _ hU fun x hx => hn x hx)
  obtain ⟨x, hx, hx'⟩ := hex
  apply p.property.2
  refine hi.2.2.1 _ _ (small_union hi (hs x) hU) ?_
  intro y hy
  by_cases hxy : x = y
  · exact Or.inl hxy.symm
  obtain ⟨V, hv, hxv, hsub⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    (show x ∈ ({y} : Set X)ᶜ from hxy) isOpen_compl_singleton
  obtain ⟨n, rfl⟩ := (show V ∈ range u from hu ▸ mem_insert_of_mem ∅ hv)
  apply Or.inr
  apply mem_iUnion_of_mem n
  unfold f
  split
  next hmem =>
    apply (hx' (mem_iUnion.mpr ⟨n, ?_⟩)).elim
    unfold f
    rw [ite_eq_left hmem]
    exact ⟨hx, hxv⟩
  · exact ⟨hy, fun hmem => hsub hmem rfl⟩

/-- The concrete pair of Borel-generated σ-ideals. Both contain all singletons,
both force properly, and their nontrivial join fails properness. -/
theorem counterexample :
    ∃ I J : Set (Set (Base × ℝ)), IsBorelSigmaIdeal I ∧ IsBorelSigmaIdeal J ∧
      (∀ x, {x} ∈ I) ∧ (∀ x, {x} ∈ J) ∧
      IsProperIdealForcing (Base × ℝ) I ∧ IsProperIdealForcing (Base × ℝ) J ∧
      univ ∉ generated I J ∧ ¬IsProperIdealForcing (Base × ℝ) (generated I J) := by
  have hnt := nontrivial_generated inseparable
  have hi := fibres_ideal left_nonempty
  have hj := fibres_ideal right_nonempty
  refine ⟨fibres left, fibres right, hi, hj, singleton_small _, singleton_small _,
    fibres_proper left_nonempty, fibres_proper right_nonempty, hnt, ?_⟩
  refine not_proper_of_events (generated_sigma hi.1 hj.1 hnt)
    (fun s a => Prod.fst ⁻¹' event s a)
    (fun s a => (event_borel s a).preimage measurable_fst)
    (fun s a b x => event_unique s a b x.1) ?_
  intro a
  obtain ⟨C, hc, hleft, hright⟩ := separator a
  rw [← preimage_iUnion, ← preimage_compl]
  exact cylinder_small (MeasurableSet.iUnion fun s => event_borel s a).compl hc hleft hright

/-- TBE-OP-0769 is false for Borel-generated ideals as in the given statement. -/
theorem disproved : ¬UnionOfTwoProperIdealsGeneratesProperForcing := by
  intro h
  obtain ⟨I, J, hi, hj, _, _, hpi, hpj, hnt, hnp⟩ := counterexample
  exact hnp (h (Base × ℝ) I J (polish _) hi hj hpi hpj hnt)

end TopologyByExample.OpenProblems.Solutions.TbeOp0769
