/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPSparseCovers
public import TopologyByExample.Spaces.RankedPTopology
public import TopologyByExample.Theorems.Refinements

/-!
# Regular P-spaces of Lindelöf degree at most ℵ₁

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open OpenProblems

variable {X : Type} [TopologicalSpace X]

theorem omega_card : #OmegaOne = ℵ₁ := by
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = _
  rw [mk_toType, Ordinal.card_omega]

/-- Subtract earlier elements of a clopen subcover of order type at most ω₁. -/
theorem ultra_of_degree [PSpace X] [RegularSpace X] (h : topLindelofDegree X ≤ ℵ₁) :
    UltraparacompactSpace X := by
  have : ZeroDimensionalSpace X := PSpace.zeroDimensionalSpace
  constructor
  intro U ho hc
  have hcl (x : X) : ∃ V, IsClopen V ∧ x ∈ V ∧ ∃ u ∈ U, V ⊆ u := by
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hc]; trivial)
    obtain ⟨V, hv, hV, hs⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp ‹_›).exists_subset_of_mem_open
        hx (ho u hu)
    exact ⟨V, hv, hV, u, hu, hs⟩
  choose V hv hx hs using hcl
  obtain ⟨C, hC, ht⟩ :=
    coverBound_iff.mpr h V (fun x ↦ (hv x).isOpen) fun x ↦ ⟨x, hx x⟩
  obtain ⟨e⟩ := (Cardinal.le_def C OmegaOne).mp (hC.trans_eq omega_card.symm)
  let W (i : C) := V i.val ∩ ⋂ j : {j : C | e j < e i}, (V j.val.val)ᶜ
  refine ⟨fun _ ↦ range W, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    have : Countable {j : C | e j < e i} :=
      ((OmegaOne.countable_Iio (e i)).preimage e.injective).to_subtype
    exact (hv _).isOpen.inter (PSpace.isOpen_iInter _ fun j ↦
      (hv _).isClosed.isOpen_compl)
  · apply eq_univ_of_forall
    intro x
    let S := {r | ∃ i : C, e i = r ∧ x ∈ V i.val}
    obtain ⟨u, hu, hm⟩ := ht x
    have hn : S.Nonempty := ⟨_, ⟨u, hu⟩, rfl, hm⟩
    obtain ⟨i, hi, hx⟩ := (wellFounded_lt.min_mem S hn :
      ∃ i : C, e i = wellFounded_lt.min S hn ∧ x ∈ V i.val)
    exact mem_sUnion.mpr ⟨W i, mem_range_self _, hx, mem_iInter.mpr fun j hj ↦
      wellFounded_lt.not_lt_min S ⟨j.val, rfl, hj⟩ (j.property.trans_eq hi)⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨u, hu, hsub⟩ := hs i.val
    exact ⟨u, hu, inter_subset_left.trans hsub⟩
  rintro x _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩
  rcases lt_trichotomy (e i) (e j) with hlt | he | hgt
  · exact (mem_iInter.mp hj.2 ⟨i, hlt⟩ hi.1).elim
  · exact congrArg W (e.injective he)
  exact (mem_iInter.mp hi.2 ⟨j, hgt⟩ hj.1).elim

theorem ultra_sparse (A : Type) (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    UltraparacompactSpace (Space A .sparse) :=
  ultra_of_degree ((sparse_degree_le A).trans_eq hc)

end TopologyByExample.RankedP
