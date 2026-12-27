/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinInitial
public import TopologyByExample.Spaces.LeptinObstructions
public import TopologyByExample.Spaces.LeptinFinite

/-!
# The transitions at infinitely many rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

variable {I J : Type} [Uncountable I]

theorem sequence [Infinite J] : HasNontrivialConvergentSequence (Power I J) := by
  let e := Infinite.natEmbedding J
  let i := Classical.arbitrary I
  let f (n : ℕ) : Power I J := impulse (e n, i)
  refine ⟨f, 1, ?_, ?_⟩
  · intro m n he
    have h : i ∈ (f n (e m)).val := he ▸ (show i ∈ (f m (e m)).val from rfl)
    exact e.injective (congrArg Prod.fst (show (e m, i) = (e n, i) from h))
  rw [← Nat.cofinite_eq_atTop]
  apply tendsto_pi_nhds.mpr
  intro j
  have hf : {n | e n = j}.Finite := (finite_singleton _).preimage e.injective.injOn
  apply tendsto_const_nhds.congr'
  filter_upwards [hf.compl_mem_cofinite] with n hn
  apply RankedP.Row.ext
  exact (Set.eq_empty_iff_forall_notMem.mpr (fun k h ↦ hn
    (congrArg Prod.fst (show (j, k) = (e n, i) from h).symm))).symm

theorem p_iff : PSpace (Power I J) ↔ Finite J := by
  refine ⟨fun h ↦ ?_, fun _ ↦ finite_p⟩
  by_contra! hi
  obtain ⟨f, x, hf, ht⟩ := (sequence (I := I) (J := J)).out
  rw [← Nat.cofinite_eq_atTop] at ht
  have : CompactSpace (↥(insert x (range f))) :=
    isCompact_iff_compactSpace.mp ht.isCompact_insert_range_of_cofinite
  have hfin : (insert x (range f)).Finite :=
    Set.finite_coe_iff.mp PSpace.finite_of_countablyCompactSpace
  exact (infinite_range_of_injective hf) (hfin.subset (subset_insert x _))

variable [Nonempty J]

theorem complete_iff : CompletelyNormalSpace (Power I J) ↔ Finite J ∧ #I = ℵ₁ := by
  constructor
  · intro h
    refine ⟨?_, (le_of_not_gt (fun hi ↦ not_complete_columns hi h)).antisymm
      (aleph_one_le_iff.mpr aleph0_lt_mk)⟩
    by_contra! hi
    exact not_complete_rows h
  rintro ⟨hf, hi⟩
  have : MonotonicallyNormalSpace (Power I J) := monotone hi
  have : HereditarilyCollectionwiseNormalSpace (Power I J) :=
    hereditaryCollectionwise_of_monotoneNormal
  exact completelyNormal_of_hereditaryCollectionwise

end TopologyByExample.Leptin
