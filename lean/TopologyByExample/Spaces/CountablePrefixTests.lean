/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.DiscreteFamilyExpansions
import Mathlib.Analysis.Real.Cardinality

/-!
# Countable tests at binary prefixes

A test of length n is incident with countably many feet, all sharing
a prefix of length n. Short prefixes allow infinitely many incidences
at a single test and long prefixes separate any two given feet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.PrefixTests

/-- The labels of the feet. -/
abbrev Bits := ℕ → Bool

/-- The foot points and the isolated tests. -/
inductive Space where
  | foot (x : Bits)
  | test (n : ℕ) (s : ℕ → Bits)

open Space

instance : Nontrivial Space :=
  ⟨foot default, test 0 default, by simp⟩

/-- The first n bits. -/
def initial (n : ℕ) (x : Bits) (i : Fin n) : Bool := x i

/-- A foot and all incident tests of at least the given length. -/
def patch (x : Bits) (k : ℕ) : Set Space := {p | match p with
  | foot y => y = x
  | test n s => k ≤ n ∧ x ∈ range s ∧ initial n x = initial n (s 0)}

theorem patch_anti (x : Bits) : Antitone (patch x) := by
  rintro k l h (y | ⟨n, s⟩) hy
  · exact hy
  exact ⟨h.trans hy.1, hy.2⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x, foot x ∈ U → ∃ k, patch x k ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter := by
    intro U V hu hv x hx
    obtain ⟨k, hk⟩ := hu x hx.1
    obtain ⟨l, hl⟩ := hv x hx.2
    exact ⟨max k l, subset_inter ((patch_anti x (le_max_left _ _)).trans hk)
      ((patch_anti x (le_max_right _ _)).trans hl)⟩
  isOpen_sUnion := by
    intro C ho x hx
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨k, hk⟩ := ho U hu x hxu
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ x, foot x ∈ U → ∃ k, patch x k ⊆ U :=
  Iff.rfl

theorem test_open (n : ℕ) (s : ℕ → Bits) : IsOpen {test n s} :=
  isOpen_iff.mpr fun _ h ↦ by cases h

theorem test_clopen (n : ℕ) (s : ℕ → Bits) : IsClopen {test n s} := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr fun x _ ↦ ⟨n+1, ?_⟩), test_open _ _⟩
  rintro _ h rfl
  exact Nat.not_succ_le_self n h.1

theorem patch_clopen (x : Bits) (k : ℕ) : IsClopen (patch x k) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr fun y hy ↦ ?_), isOpen_iff.mpr fun y h ↦ ?_⟩
  · obtain ⟨i, hi⟩ := Function.ne_iff.mp (show y ≠ x from hy)
    refine ⟨i+1, ?_⟩
    rintro (z | ⟨n, s⟩) hz hw
    · exact hy ((show z = y from hz).symm.trans hw)
    exact hi (congrFun (hz.2.2.trans hw.2.2.symm) ⟨i, hz.1⟩)
  · exact ⟨k, (show y = x from h) ▸ Subset.rfl⟩

theorem zeroDimensional : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) ?_
  rintro (x | ⟨n, s⟩) U hx hu
  · obtain ⟨k, hk⟩ := isOpen_iff.mp hu _ hx
    exact ⟨_, patch_clopen x k, rfl, hk⟩
  exact ⟨_, test_clopen n s, rfl, singleton_subset_iff.mpr hx⟩

private theorem feet_closed {F : Set Space} (h : F ⊆ range foot) : IsClosed F := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun x hx ↦ ⟨0, ?_⟩)
  intro p hp hpf
  obtain ⟨y, rfl⟩ := h hpf
  exact hx ((show y = x from hp) ▸ hpf)

theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace Space := by
  let E : ℕ → Set Space
    | 0 => range foot
    | n + 1 => range (test n)
  refine ⟨E, eq_univ_of_forall ?_, ?_⟩
  · rintro (x | ⟨n, s⟩)
    · exact mem_iUnion.mpr ⟨0, x, rfl⟩
    exact mem_iUnion.mpr ⟨n+1, s, rfl⟩
  · rintro (_ | n)
    · refine ⟨feet_closed Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr ?_⟩
      exact fun S hs ↦ ⟨_, feet_closed hs, inter_eq_self_of_subset_left hs⟩
    refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr fun x _ ↦ ⟨n+1, ?_⟩),
      isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
    · rintro _ h ⟨s, rfl⟩
      exact Nat.not_succ_le_self n h.1
    · rintro _ ⟨s, rfl⟩
      exact ⟨_, test_open _ _, inter_eq_self_of_subset_left (singleton_subset_iff.mpr
        (mem_range_self s))⟩

/-- The range of the sequence in a test bounds the possible feet. -/
theorem pointCountable : HasPointCountableBase Space := by
  let A := ⋃ x, range (patch x)
  let B := ⋃ n, range (fun s ↦ ({test n s} : Set Space))
  refine ⟨A ∪ B, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, fun p ↦ ?_⟩
  · rintro U (hu | hu)
    · obtain ⟨x, k, rfl⟩ := mem_iUnion.mp hu
      exact (patch_clopen _ _).2
    obtain ⟨n, s, rfl⟩ := mem_iUnion.mp hu
    exact test_open _ _
  · rintro (x | ⟨n, s⟩) U hx hu
    · obtain ⟨k, hk⟩ := isOpen_iff.mp hu _ hx
      exact ⟨_, .inl (mem_iUnion.mpr ⟨x, k, rfl⟩), rfl, hk⟩
    exact ⟨_, .inr (mem_iUnion.mpr ⟨n, s, rfl⟩), rfl, singleton_subset_iff.mpr hx⟩
  let L : Space → Set Bits
    | foot x => {x}
    | test _ s => range s
  have hl : (L p).Countable := by
    cases p
    · exact countable_singleton _
    · exact countable_range _
  refine ((hl.biUnion fun x _ ↦ countable_range (patch x)).insert {p}).mono ?_
  rintro U ⟨(hu | hu), hp⟩
  · obtain ⟨x, k, rfl⟩ := mem_iUnion.mp hu
    refine .inr (mem_iUnion₂.mpr ⟨x, ?_, k, rfl⟩)
    cases p with
    | foot y => exact (show y = x from hp).symm
    | test n s => exact hp.2.1
  obtain ⟨n, s, rfl⟩ := mem_iUnion.mp hu
  exact .inl (congrArg singleton (show p = test n s from hp).symm)

private theorem common_initial (k : Bits → ℕ) :
    ∃ (n : ℕ) (s : ℕ → Bits), Function.Injective s ∧
      ∀ i, k (s i) = n ∧ initial n (s i) = initial n (s 0) := by
  have hh : Uncountable Bits := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa [Bits] using Cardinal.cantor Cardinal.aleph0
  obtain ⟨n, hn⟩ : ∃ n, ¬(k ⁻¹' {n}).Countable := by
    by_contra! h
    exact not_countable (Set.Countable.of_preimage_singleton h)
  obtain ⟨a, ha⟩ : ∃ a : Fin n → Bool, {x | k x = n ∧ initial n x = a}.Infinite := by
    by_contra! h
    refine hn ((countable_iUnion fun a ↦ (h a).countable).mono ?_)
    exact fun x hx ↦ mem_iUnion.mpr ⟨initial n x, hx, rfl⟩
  let s := ha.natEmbedding _
  exact ⟨n, fun i ↦ (s i).val, Subtype.val_injective.comp s.injective, fun i ↦
    ⟨(s i).property.1, (s i).property.2.trans (s 0).property.2.symm⟩⟩

/-- At a common length infinitely many chosen neighbourhoods share one test. -/
theorem not_metacompact : ¬ MetacompactSpace Space := by
  intro h
  have hi : Function.Injective foot := fun _ _ he ↦ foot.inj he
  obtain ⟨U, hu, hf⟩ := exists_pointFinite_expansion hi fun _ hs ↦ feet_closed hs
  choose k hk using fun x ↦ isOpen_iff.mp (hu x).1 _ (hu x).2
  obtain ⟨n, s, hs, he⟩ := common_initial k
  refine (Set.infinite_range_of_injective hs) ((hf (test n s)).subset ?_)
  rintro _ ⟨i, rfl⟩
  exact hk _ ⟨(he i).1.le, mem_range_self i, (he i).2⟩

end TopologyByExample.PrefixTests
