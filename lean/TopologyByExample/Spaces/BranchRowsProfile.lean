/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchRows
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.ProjectiveProperties
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff

/-!
# Covering and selection properties on the tree of rows

Deleting longer and longer initial segments witnesses a failure of
countable fan tightness. Reading off bits maps onto Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BranchRows

open Space

instance : SigmaClosedDiscreteSpace Space := by
  have : Nonempty Address := ⟨⟨⟨0, fun _ ↦ false⟩, 0⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Address
  let D : ℕ → Set Space := fun i ↦ Nat.casesOn i (range tip) (fun n ↦ {dot (e n)})
  refine ⟨D, eq_univ_of_forall ?_, ?_⟩
  · rintro (x | a)
    · exact mem_iUnion.mpr ⟨0, mem_range_self _⟩
    · obtain ⟨n, rfl⟩ := he a
      exact mem_iUnion.mpr ⟨n + 1, rfl⟩
  · rintro (_ | n)
    · exact tips
    · exact ⟨isClosed_singleton, subsingleton_singleton.isDiscrete⟩

/-- Selecting finitely many points from each successive tail leaves
only finitely many points in each fixed row. -/
theorem not_fanTightness : ¬ FanTightness .fin Space := by
  intro h
  let x : ℕ → Bool := fun _ ↦ false
  let A (i : ℕ) := ⋃ n ≥ i, range (row x n)
  have hx (i) : tip x ∉ A i := by simp [A, row]
  have hc (i) : tip x ∈ closure (A i) := by
    refine (tip_mem_closure_iff (hx i)).mpr fun N ↦ ⟨max N i, le_max_left _ _, ?_⟩
    exact infinite_univ.mono fun k _ ↦ mem_iUnion₂.mpr ⟨max N i, le_max_right _ _,
      mem_range_self k⟩
  obtain ⟨B, hB, hf, hb⟩ := h.out _ _ hc
  have hn : tip x ∉ ⋃ i, B i := fun ht ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp ht
    exact hx i (hB i hi)
  obtain ⟨n, _, hi⟩ := (tip_mem_closure_iff hn).mp hb 0
  have hfin : (⋃ i ≤ n, B i).Finite := (finite_Iic n).biUnion fun i _ ↦ hf i
  apply hi
  refine (hfin.preimage (row_injective x n).injOn).subset fun k hk ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp hk
  obtain ⟨m, hm, j, he⟩ := mem_iUnion₂.mp (hB i hi)
  have e : m = n := congrArg (fun a : Address ↦ a.1.1) (dot.inj he)
  exact mem_iUnion₂.mpr ⟨i, hm.trans_eq e, hi⟩

/-- The bits give a continuous surjection onto Cantor space. -/
theorem cantor_image : Continuous bit ∧ Function.Surjective bit := by
  refine ⟨continuous_pi fun i ↦ ?_, fun x ↦ ⟨tip x, rfl⟩⟩
  exact (continuous_apply (Sum.inl i)).comp continuous_code

/-- Cantor space is a separable metrizable image which fails Rothberger's
selection principle. -/
theorem not_projectivelyRothberger : ¬ ProjectivelyRothberger Space := by
  intro h
  have : Nonempty (Icc (0 : ℝ) 5) := ⟨⟨0, le_rfl, by norm_num⟩⟩
  obtain ⟨f, hf, hs⟩ := exists_nat_bool_continuous_surjective_of_compact (Icc (0 : ℝ) 5)
  refine CoverGames.not_rothberger_of_interval (continuous_subtypeVal.comp hf) ?_
    (h _ _ cantor_image.1 cantor_image.2)
  intro y hy
  obtain ⟨z, hz⟩ := hs ⟨y, hy⟩
  exact ⟨z, congrArg Subtype.val hz⟩

end TopologyByExample.BranchRows
