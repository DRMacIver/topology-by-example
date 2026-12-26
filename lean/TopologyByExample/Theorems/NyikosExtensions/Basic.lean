/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin024

/-!
# Weight bounds for first countable extensions

A first countable space of cardinality below the continuum has weight below
the continuum. A first countable T₀ space of weight at most the continuum has
cardinality at most the continuum, by coding points with sequences of basic sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open OpenProblems

variable {X : Type} [TopologicalSpace X]

/-- Choose a basis realizing the weight. -/
theorem exists_basis (X : Type) [TopologicalSpace X] :
    ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = topWeight X := by
  have h : {κ : Cardinal | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  exact csInf_mem h

/-- Any basis gives an upper bound on the weight. -/
theorem topWeight_le {B : Set (Set X)} (hB : IsTopologicalBasis B) : topWeight X ≤ #B :=
  csInf_le' (s := {κ : Cardinal | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ})
    ⟨B, hB, rfl⟩

/-- A space with weight strictly below ℵ₁ is second countable. -/
theorem secondCountableTopology (h : topWeight X < ℵ₁) : SecondCountableTopology X := by
  obtain ⟨B, hB, hcard⟩ := exists_basis X
  exact hB.secondCountableTopology (le_aleph0_iff_set_countable.mp
    (hcard.le.trans (lt_aleph_one_iff.mp h)))

/-- Every infinite upper bound on the cardinality of a first countable space
also bounds its weight. -/
theorem topWeight_le_of_mk_le [FirstCountableTopology X]
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (h : #X ≤ κ) : topWeight X ≤ κ := by
  choose V hV using fun x : X ↦ (𝓝 x).exists_antitone_basis
  let B (p : X × ℕ) := interior (V p.1 p.2)
  have hb : IsTopologicalBasis (range B) := by
    refine isTopologicalBasis_of_isOpen_of_nhds (by rintro _ ⟨_, rfl⟩; exact isOpen_interior) ?_
    intro x U hx hU
    obtain ⟨n, hn⟩ := (hV x).mem_iff.mp (hU.mem_nhds hx)
    exact ⟨_, mem_range_self (x, n), mem_interior_iff_mem_nhds.mpr ((hV x).mem n),
      interior_subset.trans hn⟩
  refine (topWeight_le hb).trans (mk_range_le.trans ?_)
  simp only [mk_prod, lift_id, mk_nat]
  exact mul_le_of_le hκ h hκ

/-- Cardinality below the continuum implies weight below the continuum
in the first countable case. -/
theorem topWeight_lt_of_mk_lt [FirstCountableTopology X] (h : #X < 𝔠) :
    topWeight X < 𝔠 :=
  (topWeight_le_of_mk_le (le_max_left ℵ₀ (#X)) (le_max_right _ _)).trans_lt
    (max_lt aleph0_lt_continuum h)

/-- A first countable T₀ space with a basis of cardinality at most the continuum
has at most continuum many points. -/
theorem mk_le_continuum [FirstCountableTopology X] [T0Space X]
    (h : topWeight X ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨B, hB, hcard⟩ := exists_basis X
  choose V hV using fun x : X ↦ (𝓝 x).exists_antitone_basis
  have he (x : X) (n : ℕ) : ∃ U : B, x ∈ U.val ∧ U.val ⊆ V x n := by
    obtain ⟨U, hU, hx, hu⟩ := hB.mem_nhds_iff.mp ((hV x).mem n)
    exact ⟨⟨U, hU⟩, hx, hu⟩
  choose W hW using he
  have hb (x : X) (U : Set X) : U ∈ 𝓝 x ↔ ∃ n, (W x n).val ⊆ U := by
    refine ⟨fun hU ↦ ?_, ?_⟩
    · obtain ⟨n, hn⟩ := (hV x).mem_iff.mp hU
      exact ⟨n, (hW x n).2.trans hn⟩
    · rintro ⟨n, hn⟩
      exact hB.mem_nhds_iff.mpr ⟨_, (W x n).property, (hW x n).1, hn⟩
  have hinj : Function.Injective W := by
    intro x y heq
    refine nhds_injective (Filter.ext fun U ↦ ?_)
    rw [hb, hb, heq]
  refine (mk_le_of_injective hinj).trans ?_
  simp only [mk_arrow, lift_id, mk_nat, hcard]
  exact (power_le_power_right h).trans_eq continuum_power_aleph0

end TopologyByExample.Nyikos
