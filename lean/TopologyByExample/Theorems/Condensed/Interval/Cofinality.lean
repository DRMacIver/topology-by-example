/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Cofinal
public import TopologyByExample.Theorems.Condensed.Interval.Stages
public import TopologyByExample.Theorems.Condensed.Interval.Compactness

/-!
# Countable cofinality of the interval stages

On the usual interval a countably cofinal family of stages must have a finite subcover.
Otherwise a sequence escaping the stages would give a closed discrete infinite subset.
Thus only the full family gives a countably cofinal poset of quasicompact quasiseparated
subobjects among the compactologies generating the interval topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Topology unitInterval

namespace TopologyByExample.CondensedTopology.Interval

namespace Compactology

variable {F : Compactology}

private theorem no_escaping_sequence (hF : IsCoherentWith F.stages) (x : ℕ → I)
    (hx : ∀ A ∈ F.stages, ∃ m, ∀ n > m, x n ∉ A) : False := by
  obtain ⟨a, φ, hφ, h⟩ := CompactSpace.tendsto_subseq x
  have hc : IsClosed (range x \ {a}) := by
    refine hF.isClosed_iff.mpr fun A hA ↦ ?_
    obtain ⟨m, hm⟩ := hx A hA
    have hfin := ((finite_Iic m).image x).preimage
      (Subtype.val_injective (p := fun y ↦ y ∈ A)).injOn
    apply Set.Finite.isClosed (hfin.subset ?_)
    rintro y ⟨⟨n, hn⟩, -⟩
    exact ⟨n, le_of_not_gt (fun hnm ↦ hm n hnm (hn.symm ▸ y.property)), hn⟩
  obtain ⟨m, hm⟩ := hx _ (F.singleton a)
  have ha : a ∈ range x \ {a} := hc.mem_of_tendsto h <|
    (hφ.tendsto_atTop.eventually (eventually_gt_atTop m)).mono fun n hn ↦
      ⟨mem_range_self _, hm _ hn⟩
  exact ha.2 rfl

/-- If the stages generate the usual topology, countable cofinality forces all compact
subsets to be stages. Conversely, the full family has a largest stage. -/
theorem countable_cofinal_iff (hF : IsCoherentWith F.stages) :
    (∃ S : Set F.stages, S.Countable ∧ IsCofinal S) ↔ F = allCompacts := by
  constructor
  · rintro ⟨S, hS, hc⟩
    have : Nonempty F.stages := ⟨⟨{0}, F.singleton 0⟩⟩
    obtain ⟨A, rfl⟩ := hS.exists_eq_range hc.nonempty
    apply eq_allCompacts_of_univ_mem
    by_contra h
    have hmiss (n : ℕ) : ∃ x, x ∉ ⋃ i ∈ Finset.range n, (A i).val := by
      by_contra! hu
      apply h
      rw [← Set.eq_univ_of_forall hu]
      exact F.biUnion_mem (fun i _ ↦ (A i).property)
    choose x hx using hmiss
    apply no_escaping_sequence hF x
    intro B hB
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := hc ⟨B, hB⟩
    exact ⟨m, fun n hn hxB ↦ hx n (mem_iUnion₂.mpr
      ⟨m, Finset.mem_range.mpr hn, (show B ⊆ (A m).val from hm) hxB⟩)⟩
  · rintro rfl
    let A : allCompacts.stages := ⟨univ, isCompact_univ⟩
    exact ⟨{A}, countable_singleton A, fun B ↦ ⟨A, rfl, subset_univ B.val⟩⟩

/-- For compactologies generating the usual interval topology, the poset of quasicompact
quasiseparated subobjects has a countable cofinal family exactly in the quasicompact case. -/
theorem countable_cofinal_qcqs_iff (hF : IsCoherentWith F.stages) :
    (∃ S : Set (Ordinary.QcqsSubobject F.condensed), S.Countable ∧ IsCofinal S) ↔
      Ordinary.Quasicompact F.condensed := by
  rw [F.quasicompact_iff, ← countable_cofinal_iff hF]
  constructor
  · rintro ⟨S, hs, h⟩
    exact ⟨_, hs.image _, F.stagesOrderIso.symm.map_isCofinal h⟩
  · rintro ⟨S, hs, h⟩
    exact ⟨_, hs.image _, F.stagesOrderIso.map_isCofinal h⟩

end Compactology

/-- The countable compact subsets have no countable cofinal family. -/
theorem no_countable_cofinal_countableCompacts :
    ¬∃ S : Set countableCompacts.stages, S.Countable ∧ IsCofinal S :=
  fun h ↦ not_quasicompact_countableCompacts (countableCompacts.quasicompact_iff.mpr
    ((Compactology.countable_cofinal_iff isCoherentWith_countableCompacts).mp h))

/-- The nowhere dense compact subsets have no countable cofinal family. -/
theorem no_countable_cofinal_nowhereDenseCompacts :
    ¬∃ S : Set nowhereDenseCompacts.stages, S.Countable ∧ IsCofinal S :=
  fun h ↦ not_quasicompact_nowhereDenseCompacts (nowhereDenseCompacts.quasicompact_iff.mpr
    ((Compactology.countable_cofinal_iff isCoherentWith_nowhereDenseCompacts).mp h))

end TopologyByExample.CondensedTopology.Interval
