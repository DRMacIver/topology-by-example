/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
import Mathlib.Topology.Bases
import Mathlib.Topology.Constructions
import Mathlib.SetTheory.Cardinal.Aleph

/-!
# An open colouring for assignments of open sets

A point in a second countable space and an open set missing
it can be coded together by recording two tests on basic open
sets. Incidence of a second point is open on the space of codes.
Under the open colouring axiom at ℵ₁ this gives an uncountable
clique whenever all independent sets are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FullyClosedMaps

open Cardinal

private abbrev Code := ℕ → ℕ

private def edge : Set (Code × Code) :=
  {p | ∃ n, p.1 n = 2 ∧ p.2 n = 1}

private theorem open_edge : IsOpen edge := by
  unfold edge
  rw [ofPred_exists]
  refine isOpen_iUnion fun n ↦ ?_
  have h₁ : Continuous (fun p : Code × Code ↦ p.1 n) :=
    (continuous_apply n).comp continuous_fst
  have h₂ : Continuous (fun p : Code × Code ↦ p.2 n) :=
    (continuous_apply n).comp continuous_snd
  exact ((isOpen_discrete ({2} : Set ℕ)).preimage h₁).inter
    ((isOpen_discrete ({1} : Set ℕ)).preimage h₂)

variable {Y : Type*} [TopologicalSpace Y] [T1Space Y] [SecondCountableTopology Y]

private theorem code [Nonempty Y] (V : Y → Set Y) (ho : ∀ y, IsOpen (V y))
    (hx : ∀ y, y ∉ V y) :
    ∃ c : Y → Code, Injective c ∧ ∀ x y, (c x, c y) ∈ edge ↔ y ∈ V x := by
  classical
  have hb : (countableBasis Y).Nonempty := by
    obtain ⟨y⟩ := ‹Nonempty Y›
    obtain ⟨U, hu, -, -⟩ := (isBasis_countableBasis Y).mem_nhds_iff.mp
      (show Set.univ ∈ 𝓝 y from univ_mem)
    exact ⟨U, hu⟩
  obtain ⟨B, hB⟩ := (countable_countableBasis Y).exists_eq_range hb
  have hbase : IsTopologicalBasis (range B) := hB ▸ isBasis_countableBasis Y
  let c (x : Y) (n : ℕ) : ℕ :=
    if x ∈ B n then 1 else if B n ⊆ V x then 2 else 0
  have h₁ (x : Y) (n : ℕ) : c x n = 1 ↔ x ∈ B n := by
    by_cases h : x ∈ B n <;> by_cases h' : B n ⊆ V x <;> simp [c, h, h']
  have h₂ (x : Y) (n : ℕ) : c x n = 2 ↔ B n ⊆ V x := by
    by_cases h : x ∈ B n
    · have hn : ¬B n ⊆ V x := fun hs ↦ hx x (hs h)
      simp [c, h, hn]
    simp [c, h]
  refine ⟨c, ?_, ?_⟩
  · intro x y h
    by_contra hn
    obtain ⟨_, ⟨n, rfl⟩, hx, hs⟩ := hbase.mem_nhds_iff.mp
      (isOpen_compl_singleton.mem_nhds (show x ∈ ({y} : Set Y)ᶜ from hn))
    exact hs ((h₁ y n).mp ((congrFun h n).symm.trans ((h₁ x n).mpr hx))) rfl
  intro x y
  constructor
  · rintro ⟨n, hn, hm⟩
    exact (h₂ x n).mp hn ((h₁ y n).mp hm)
  intro h
  obtain ⟨_, ⟨n, rfl⟩, hy, hs⟩ := hbase.mem_nhds_iff.mp ((ho x).mem_nhds h)
  exact ⟨n, (h₂ _ _).mpr hs, (h₁ _ _).mpr hy⟩

/-- Extract an uncountable set where each pair has an incidence
in at least one of the two directions. -/
theorem clique (h : SetTheory.OCAAleph1) (V : Y → Set Y) (ho : ∀ y, IsOpen (V y))
    (hx : ∀ y, y ∉ V y)
    (hi : ∀ T : Set Y, (∀ x ∈ T, ∀ y ∈ T, x ≠ y → y ∉ V x) → T.Countable)
    {S : Set Y} (hs : ¬S.Countable) :
    ∃ T ⊆ S, ¬T.Countable ∧ ∀ x ∈ T, ∀ y ∈ T, x ≠ y → y ∈ V x ∨ x ∈ V y := by
  have : Nonempty Y := by
    by_contra! hn
    exact hs (Set.to_countable S)
  obtain ⟨c, hc, he⟩ := code V ho hx
  have hu : ¬(c '' S).Countable := fun h' ↦ hs
    (countable_of_injective_of_countable_image hc.injOn h')
  obtain ⟨A, ha, hA⟩ : ∃ A ⊆ c '' S, #A = ℵ₁ := le_mk_iff_exists_subset.mp
    (aleph_one_le_iff.mpr (not_le.mp fun hc ↦ hu (le_aleph0_iff_set_countable.mp hc)))
  have hn : ¬A.Countable := fun hc ↦
    (aleph0_lt_aleph_one.trans_eq hA.symm).not_ge (le_aleph0_iff_set_countable.mpr hc)
  rcases h A hA.le _ (open_edge.union (open_edge.preimage continuous_swap))
      (fun _ _ ↦ Or.symm) with ⟨H, hH, hunc, hhom⟩ | ⟨C, hcov, hhom⟩
  · refine ⟨c ⁻¹' H, ?_, ?_, ?_⟩
    · intro x hx
      obtain ⟨y, hy, he'⟩ := ha (hH hx)
      exact hc he' ▸ hy
    · intro h'
      exact hunc ((h'.image c).mono (fun z hz ↦ by
        obtain ⟨x, -, rfl⟩ := ha (hH hz)
        exact mem_image_of_mem c hz))
    intro x h₁ y h₂ hne
    exact (hhom _ h₁ _ h₂ (hc.ne hne)).imp (he x y).mp (he y x).mp
  have hC (n : ℕ) : (c ⁻¹' C n).Countable := by
    refine hi _ fun x hx y hy hne hxy ↦ ?_
    exact hhom n _ hx _ hy (hc.ne hne) (Or.inl ((he x y).mpr hxy))
  refine (hn (((countable_iUnion hC).image c).mono ?_)).elim
  intro z hz
  obtain ⟨x, -, rfl⟩ := ha hz
  exact ⟨x, by rw [← preimage_iUnion]; exact hcov hz, rfl⟩

end TopologyByExample.FullyClosedMaps
