/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Cardinals.LocallyFiniteDegrees

/-!
# Weight bounds from multiplicities of bases

Three counts suffice. Count through a dense set, count disjoint families,
or use open neighbourhoods with dense union to count a locally countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace Cardinals

/-- Every nonempty member of a point-countable basis is counted at a dense point. -/
theorem weight_le_density_of_pointCountableBase (h : HasPointCountableBase X) :
    weight X ≤ density X := by
  obtain ⟨B, hb, h⟩ := h
  have hκ := aleph0_le_density X
  obtain ⟨D, hd, hm⟩ := (density_le_iff hκ).mp le_rfl
  have he : #(⋃ x : D, {U ∈ B | x.val ∈ U}) ≤ density X :=
    mk_iUnion_le_of_bounds hκ hm fun x ↦
      (le_aleph0_iff_set_countable.mpr (h x)).trans hκ
  refine (weight_le_iff hκ).mpr ⟨_, hb.sdiff_empty, (mk_le_mk_of_subset ?_).trans he⟩
  rintro U ⟨hu, hn⟩
  obtain ⟨x, hx, hd⟩ := hd.inter_open_nonempty _ (hb.isOpen hu) (ne_empty_iff_nonempty.mp hn)
  exact mem_iUnion.mpr ⟨⟨x, hd⟩, hu, hx⟩

/-- Each nonempty part of a disjoint open family is bounded by cellularity. -/
theorem weight_le_cellularity_of_sigmaDisjointBase (h : HasSigmaDisjointBase X) :
    weight X ≤ cellularity X := by
  obtain ⟨B, h, hb⟩ := h
  have hκ := aleph0_le_cellularity X
  have he : #(⋃ n, B n \ {∅}) ≤ cellularity X := by
    refine mk_iUnion_nat_le_of_bounds hκ fun n ↦ mk_le_cellularity ?_ ?_
    · exact fun U hu ↦ ⟨hb.isOpen (mem_iUnion.mpr ⟨n, hu.1⟩), ne_empty_iff_nonempty.mp hu.2⟩
    · exact fun _ hu _ hv hne ↦ h n hu.1 hv.1 hne
  refine (weight_le_iff hκ).mpr ⟨_, hb.sdiff_empty, (mk_le_mk_of_subset ?_).trans he⟩
  rintro U ⟨hu, hn⟩
  obtain ⟨n, hU⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨n, hU, hn⟩

/-- A locally countable family of nonempty open sets is counted on a dense subunion. -/
theorem mk_locallyCountable_le_weakLindelofDegree {B : Set (Set X)}
    (ho : ∀ U ∈ B, IsOpen U)
    (hl : ∀ x : X, ∃ V ∈ 𝓝 x, {U ∈ B | (U ∩ V).Nonempty}.Countable) :
    #(B \ {∅} : Set (Set X)) ≤ weakLindelofDegree X := by
  choose V hv hm using hl
  obtain ⟨s, hs, hd⟩ := exists_dense_union_of_weakLindelofDegree_le (X := X) le_rfl
    (U := fun x ↦ interior (V x)) (fun _ ↦ isOpen_interior)
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hv x)⟩)
  have hκ := aleph0_le_weakLindelofDegree X
  have he : #(⋃ x : s, {U ∈ B | (U ∩ V x).Nonempty}) ≤ weakLindelofDegree X :=
    mk_iUnion_le_of_bounds hκ hs fun x ↦
      (le_aleph0_iff_set_countable.mpr (hm x)).trans hκ
  refine (mk_le_mk_of_subset ?_).trans he
  rintro U ⟨hu, hn⟩
  obtain ⟨x, hx, hh⟩ := hd.inter_open_nonempty _ (ho _ hu) (ne_empty_iff_nonempty.mp hn)
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hh
  exact mem_iUnion.mpr ⟨⟨y, hy⟩, hu, x, hx, interior_subset hxy⟩

/-- A σ-locally countable basis bounds weight by the weak Lindelöf degree. -/
theorem weight_le_weakLindelofDegree_of_sigmaLocallyCountableBase
    (h : HasSigmaLocallyCountableBase X) : weight X ≤ weakLindelofDegree X := by
  obtain ⟨B, hb, h⟩ := h
  have hκ := aleph0_le_weakLindelofDegree X
  have he : #(⋃ n, B n \ {∅}) ≤ weakLindelofDegree X :=
    mk_iUnion_nat_le_of_bounds hκ fun n ↦ mk_locallyCountable_le_weakLindelofDegree
      (fun _ hu ↦ hb.isOpen (mem_iUnion.mpr ⟨n, hu⟩)) (h n)
  refine (weight_le_iff hκ).mpr ⟨_, hb.sdiff_empty, (mk_le_mk_of_subset ?_).trans he⟩
  rintro U ⟨hu, hn⟩
  obtain ⟨n, hU⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨n, hU, hn⟩

end Cardinals

open Cardinals

/-- A point-countable basis on a separable space gives second countability. -/
theorem HasPointCountableBase.secondCountable [h : SeparableSpace X]
    (hb : HasPointCountableBase X) : SecondCountableTopology X :=
  weight_eq_aleph0_iff.mp (le_antisymm
    ((weight_le_density_of_pointCountableBase hb).trans_eq (density_eq_aleph0_iff.mpr h))
    (aleph0_le_weight X))

/-- A σ-disjoint basis gives second countability under the countable chain condition. -/
theorem HasSigmaDisjointBase.secondCountable (hb : HasSigmaDisjointBase X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SecondCountableTopology X :=
  weight_eq_aleph0_iff.mp (le_antisymm
    ((weight_le_cellularity_of_sigmaDisjointBase hb).trans_eq (cellularity_eq_aleph0_iff.mpr hc))
    (aleph0_le_weight X))

/-- σ-locally countable bases suffice on weakly Lindelöf spaces. -/
theorem HasSigmaLocallyCountableBase.secondCountable [h : WeaklyLindelofSpace X]
    (hb : HasSigmaLocallyCountableBase X) : SecondCountableTopology X :=
  weight_eq_aleph0_iff.mp (le_antisymm
    ((weight_le_weakLindelofDegree_of_sigmaLocallyCountableBase hb).trans_eq
      (weakLindelofDegree_eq_aleph0_iff.mpr h))
    (aleph0_le_weight X))

/-- A point-countable base transfers the continuum bound from density to weight. -/
theorem HasPointCountableBase.weightAtMostContinuum (hb : HasPointCountableBase X)
    (hd : density X ≤ 𝔠) : WeightAtMostContinuum X :=
  weight_le_continuum_iff.mp ((weight_le_density_of_pointCountableBase hb).trans hd)

end TopologyByExample
