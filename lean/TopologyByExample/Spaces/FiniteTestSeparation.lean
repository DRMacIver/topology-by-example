/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestRefinement
public import TopologyByExample.Spaces.FiniteTestTips
public import TopologyByExample.Theorems.Refinements

/-!
# Disjoint refinements and simultaneous separation

The simultaneous test criterion is equivalent to ultraparacompactness.
Indeed it can be incorporated into the refinement of any cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

theorem fill_disjoint {P : D.Y → Set D.Space}
    (h : Pairwise fun y z ↦ Disjoint (P y) (P z)) (x) :
    {v ∈ D.fill P | x ∈ v}.Subsingleton := by
  rintro _ ⟨⟨y, rfl⟩ | ⟨a, ha, rfl⟩, hx⟩ _ ⟨⟨z, rfl⟩ | ⟨b, hb, rfl⟩, hy⟩
  · by_cases he : y = z
    · exact congrArg P he
    exact (disjoint_left.mp (h he) hx hy).elim
  · have e : x = b := hy
    exact (hb (e ▸ mem_iUnion.mpr ⟨y, hx⟩)).elim
  · have e : x = a := hx
    exact (ha (e ▸ mem_iUnion.mpr ⟨z, hy⟩)).elim
  exact congrArg singleton ((show x = a from hx).symm.trans hy)

theorem ultra_of_separates (h : D.Separates) : UltraparacompactSpace D.Space := by
  obtain ⟨g, hg⟩ := h
  refine ⟨fun U hu hc ↦ ?_⟩
  obtain ⟨h, k, he⟩ := D.refine_cover hu hc g
  let P (y) := D.patch y (h y) (k y)
  obtain ⟨ho, hm, hs⟩ := D.fill_cover hc (P := P) (fun y ↦ D.patch_open y (h y) (k y))
    (fun y ↦ D.mem_patch _ _ _) (fun y ↦ (he y).2.2)
  refine ⟨fun _ ↦ D.fill P, fun _ ↦ ⟨ho, hm, hs⟩, D.fill_disjoint ?_⟩
  intro y z hn
  obtain ⟨i, hi, hj, hne⟩ := hg y z hn
  exact D.disjoint_iff.mpr ⟨i, (he y).1 hi, (he z).1 hj, hne⟩

theorem separates_of_para (h : ParacompactSpace D.Space) : D.Separates := by
  have := D.t2
  have := collectionwiseNormalSpace_of_paracompactSpace (X := D.Space)
  exact D.separates_of_cwh collectionwiseHausdorff_of_collectionwise

theorem paracompact_iff : ParacompactSpace D.Space ↔ D.Separates := by
  refine ⟨D.separates_of_para, fun h ↦ ?_⟩
  have := D.ultra_of_separates h
  have := strong_of_ultra (X := D.Space)
  exact paracompact_of_strong

theorem separates_of_countable (h : Countable D.Y) : D.Separates := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D.Y
  choose g hg using D.distinguish
  have hf (y : D.Y) : {z | e z ≤ e y}.Finite :=
    (finite_Iic (e y)).preimage he.injOn
  let J (y) := (hf y).toFinset.biUnion g
  have hJ {y z} (h : e z ≤ e y) : g z ⊆ J y :=
    fun _ hi ↦ Finset.mem_biUnion.mpr ⟨z, (hf y).mem_toFinset.mpr h, hi⟩
  refine ⟨J, fun y z hn ↦ ?_⟩
  rcases le_total (e y) (e z) with h | h
  · obtain ⟨i, hi, he⟩ := hg y z hn
    exact ⟨i, hJ le_rfl hi, hJ h hi, he⟩
  obtain ⟨i, hi, he⟩ := hg z y hn.symm
  exact ⟨i, hJ h hi, hJ le_rfl hi, he.symm⟩

end TopologyByExample.FiniteTests.Data
