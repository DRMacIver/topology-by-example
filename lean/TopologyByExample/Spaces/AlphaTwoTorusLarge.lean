/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoTorusExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Cardinals.Inequalities
import all TopologyByExample.Theorems.AlphaTwoTorusTests
import all TopologyByExample.Theorems.AlphaTwoTorusMatrix

/-!
# The dense rows and countable witnesses

The rows are dense but no countable collection accumulates at
zero. A column can also be chosen to separate an arbitrary point
from all but finitely many terms of a fixed sequence of rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter Finsupp TopologicalSpace

namespace TopologyByExample.Alpha.Torus.Input

variable (b : Input)

private def origin : b.Carrier :=
  ⟨0, 0, b.zero, 0, by rw [map_zero, add_zero]; rfl⟩

private def row (i : I) : b.Carrier :=
  ⟨b.a.row i, 0, b.zero, single i 1, by
    rw [Matrix.combine, linearCombination_single, one_smul]
    exact zero_add _⟩

private theorem dense : DenseRange b.row := by
  intro x
  apply mem_closure_iff_nhds.mpr
  intro U hu
  obtain ⟨V, hv, hV⟩ := (mem_nhds_subtype _ _ _).mp hu
  obtain ⟨_, hy, ⟨i, rfl⟩⟩ := mem_closure_iff_nhds.mp
    (b.a.full.dense x.val) _ hv
  exact ⟨b.row i, hV hy, mem_range_self _⟩

private theorem label : ∃ t : T, t ≠ 0 := by
  refine ⟨(((1 : ℝ) / 2 : ℝ) : T), fun h ↦ ?_⟩
  have := AddCircle.norm_half_period_eq (1 : ℝ)
  rw [h] at this
  norm_num at this

private theorem reading (j : I) (t : T) :
    IsOpen {x : b.Carrier | x.val.2 j ≠ t} :=
  isClosed_singleton.isOpen_compl.preimage
    ((continuous_apply j).comp (continuous_snd.comp continuous_subtypeVal))

/-- No countable set of rows detects zero in their closure. -/
theorem not_countably_tight : ¬CountablyTightSpace b.Carrier := by
  intro h
  obtain ⟨C, hc, hC, hz⟩ := h.out _ _ (b.dense b.origin)
  have := hC.to_subtype
  choose i hi using fun x : C ↦ hc x.property
  obtain ⟨t, ht⟩ := label
  obtain ⟨_, ⟨j, rfl⟩, -, he⟩ := b.a.full _ (countable_range i) (0, fun _ ↦ t)
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hz _ (b.reading j t) (Ne.symm ht)
  let p : C := ⟨x, hx'⟩
  have h' : (b.row (i p)).val.2 j = t := (b.a.symm _ _).trans (he (mem_range_self p))
  rw [hi p] at h'
  exact hx h'

private theorem separated (p : b.Carrier) (f : ℕ → I) (hf : Injective f) :
    ∃ U ∈ 𝓝 p, ∀ᶠ n in atTop, b.row (f n) ∉ U := by
  classical
  obtain ⟨x, _, w, hw⟩ := p.property
  obtain ⟨t, ht⟩ := label
  let z (i : I) := if i ∈ w.support then (0 : T) else t
  obtain ⟨_, ⟨j, rfl⟩, -, he⟩ := b.a.full _
    ((countable_range f).union w.support.countable_toSet) (0, z)
  have hp : p.val.2 j = 0 := by
    rw [← hw]
    change ((0 : K) + (b.a.combine w).2) j = _
    rw [zero_add, b.a.column]
    simp only [value, linearCombination_apply, Finsupp.sum]
    apply Finset.sum_eq_zero
    intro i hi
    rw [he (show i ∈ range f ∪ (w.support : Set I) from .inr hi)]
    simp only [z, ite_eq_left hi, smul_zero]
  refine ⟨_, (b.reading j t).mem_nhds (show p.val.2 j ≠ t from hp ▸ ht.symm), ?_⟩
  have hfin := w.support.finite_toSet.preimage hf.injOn
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [hfin.eventually_cofinite_notMem] with n hn
  intro hx
  apply hx
  change (b.a.row (f n)).2 j = t
  rw [b.a.symm, he (show f n ∈ range f ∪ (w.support : Set I) from .inl (mem_range_self n))]
  exact ite_eq_right hn

/-- An injective sequence of row indices gives a sequence with no cluster point. -/
theorem not_countably_compact : ¬CountablyCompactSpace b.Carrier := by
  intro h
  let f := Infinite.natEmbedding I
  obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n ↦ b.row (f n)) (by simp)
  obtain ⟨U, hu, hn⟩ := b.separated x f f.injective
  exact hx.frequently hu hn

private theorem separable_pair : SeparableSpace Pair := by
  have := sep
  exact surjective_project.denseRange.separableSpace continuous_project

/-- The extension is dense in a separable space. -/
theorem ccc : ∀ U : Set (Set b.Carrier), (∀ u ∈ U, IsOpen u ∧ u.Nonempty) →
    U.PairwiseDisjoint id → U.Countable := by
  have := separable_pair
  have hd := (b.a.full_extension b.S ⟨0, b.zero⟩).dense
  exact ccc_of_isDenseInducing ⟨IsInducing.subtypeVal, hd.denseRange_subtypeVal⟩
    countableChainCondition_of_separableSpace

/-- The ambient weight bound passes to the extension. -/
theorem weight : WeightAtMostContinuum b.Carrier := by
  have := separable_pair
  exact Cardinals.weight_le_continuum_iff.mp ((Cardinals.weight_subtype_le _).trans
    (Cardinals.weight_le_continuum_iff.mpr
      CompactHausdorff.separable_regular_weightAtMostContinuum))

/-- A column vanishes on the supports used by a given countable set,
but takes a nonzero value on some row. -/
theorem not_separable : ¬SeparableSpace b.Carrier := by
  intro h
  obtain ⟨C, hc, hd⟩ := exists_countable_dense b.Carrier
  have := hc.to_subtype
  choose x _ w hw using fun p : C ↦ p.val.property
  let J := ⋃ p : C, ((w p).support : Set I)
  have hj : J.Countable := countable_iUnion fun _ ↦ Finset.countable_toSet _
  obtain ⟨_, ⟨j, rfl⟩, -, he⟩ := b.a.full J hj 0
  obtain ⟨t, ht⟩ := label
  obtain ⟨_, ⟨i, rfl⟩, -, hi⟩ := b.a.full {j} (countable_singleton _) (0, fun _ ↦ t)
  have hn : (b.row i).val.2 j ≠ 0 := (hi (mem_singleton j)).trans_ne ht
  obtain ⟨p, hp, hp'⟩ := mem_closure_iff.mp (hd (b.row i)) _ (b.reading j 0) hn
  let q : C := ⟨p, hp'⟩
  apply hp
  change q.val.val.2 j = 0
  rw [← hw]
  change ((0 : K) + (b.a.combine (w q)).2) j = 0
  rw [zero_add, b.a.column]
  simp only [value, linearCombination_apply, Finsupp.sum]
  apply Finset.sum_eq_zero
  intro k hk
  rw [he (mem_iUnion.mpr ⟨q, hk⟩)]
  exact smul_zero _

end TopologyByExample.Alpha.Torus.Input
