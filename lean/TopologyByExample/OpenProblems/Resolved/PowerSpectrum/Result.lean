/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Schedule
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.OpenProblems.Resolved.ManySelective
import Mathlib.Topology.Algebra.Module.Basic

/-!
# A threshold for countable compactness of powers of a group

Under GCH, for each infinite cardinal up to `2 ^ 𝔠`, we construct a Boolean
group whose smaller powers are countably compact and whose power at that
cardinal is not. The positive part uses the schedule and the negative part
uses the matrix of evaluations on the base set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

open scoped Cardinal

variable {B J K : Type}

/-- The scheduled limits witness countable compactness. -/
theorem Plan.Ready.compact {A : Plan Time B} {a : Cardinal} (h : A.Ready a)
    (hK : #K < a) : CountablyCompactSpace (K → A.group) := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.mpr fun s _ ↦ ?_⟩
  let x (k : K) (n : ℕ) := (s n k).val
  obtain ⟨i, hi⟩ := h K hK x fun k n ↦ (s n k).property
  refine ⟨fun k ↦ ⟨_, hi k⟩, trivial, mapClusterPt_iff_ultrafilter.mpr
    ⟨A.P.p i, A.P.tails i, tendsto_pi_nhds.mpr fun k ↦ ?_⟩⟩
  exact tendsto_subtype_rng.mpr (tendsto_ulim _ (x k))

/-- The diagonal sequence of evaluations has no cluster point. -/
theorem Plan.not_compact [Infinite J] (A : Plan Time (J × ℕ))
    (hA : ∀ i, #(A.family i) < #J) : ¬ CountablyCompactSpace (J → A.group) := by
  have : Nonempty Time := time_nonempty
  intro hc
  obtain ⟨i⟩ := time_nonempty
  have hb : base (J × ℕ) ≤ A.group := (A.base_le i).trans (le_iSup A.stage i)
  let s (n : ℕ) (j : J) : A.group :=
    ⟨ev (j, n), hb (Submodule.subset_span (mem_range_self _))⟩
  obtain ⟨y, -, hy⟩ := isCountablyCompact_iff_seq_clusterPt.mp hc.isCountablyCompact_univ s
    (by simp)
  obtain ⟨p, hp, ht⟩ := mapClusterPt_iff_ultrafilter.mp hy
  refine A.rows_missing hA (hp.trans_eq Nat.cofinite_eq_atTop.symm) fun j ↦ ?_
  have he : row p j = (y j).val := tendsto_nhds_unique (tendsto_ulim _ _)
    (tendsto_subtype_rng.mp (tendsto_pi_nhds.mp ht j))
  rw [he]
  exact (y j).property

theorem labels_of_ch (h : 𝔠 = (ℵ₁ : Cardinal.{0})) : Nonempty (Labels Time) := by
  obtain ⟨D, hd, hsel, hsep⟩ := SelectiveLimits.exists_many h
  obtain ⟨e⟩ := Cardinal.eq.mp (time_size.trans hd.symm)
  exact ⟨⟨fun i ↦ (e i).val, fun i ↦ (hsel _ (e i).property).1,
    fun i ↦ (hsel _ (e i).property).2, fun {i j} he ↦ e.injective
      (Subtype.ext (hsep _ (e i).property _ (e j).property he))⟩⟩

/-- Comfort's countably compact powers question has a positive answer under
the generalized continuum hypothesis (TBE-OP-0896). -/
theorem spectrum_of_gch (h : Cardinals.GCH.{0}) :
    TopologicalGroups.ComfortCountablyCompactPowersSpectrum := by
  intro a ha ha'
  let J := a.out
  have hJ : #J = a := mk_out _
  have : Infinite J := aleph0_le_mk_iff.mp (ha.trans_eq hJ.symm)
  obtain ⟨P⟩ := labels_of_ch (Cardinals.ch_of_gch h)
  have hsmall (b : Cardinal) (hb : b < a) : b ≤ 𝔠 := by
    exact le_of_not_gt fun hc ↦ Cardinals.not_strict_between_of_gch h aleph0_le_continuum
      hc (hb.trans_le ha')
  have hB : #(J × ℕ) ≤ total := by
    rw [mk_prod, lift_id, lift_id, mk_nat, hJ]
    exact mul_le_of_le aleph0_le_total ha' aleph0_le_total
  obtain ⟨A, hA, hr⟩ := exists_plan P ha hsmall hB
  refine ⟨Multiplicative A.group, inferInstance, inferInstance, inferInstance,
    inferInstanceAs (T2Space A.group), fun K hK ↦ hr.compact hK, J, hJ, A.not_compact ?_⟩
  exact fun i ↦ (hA i).trans_eq hJ.symm

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
