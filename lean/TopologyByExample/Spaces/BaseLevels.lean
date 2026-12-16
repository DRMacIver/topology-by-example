/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import Mathlib.Analysis.Real.Cardinality

/-!
# Developments and countably many locally finite families

A development exhibits closed sets as countable intersections of opens.
A σ-locally finite base gives point-countable refinements of open covers.
The space of Sierpiński levels shows that local countability may fail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Each closed set is the intersection of its stars in a development. -/
theorem Develop.gDelta [h : Develop.Developable X] : GDeltaSpace X := by
  obtain ⟨V, ho, hb⟩ := h.out
  constructor
  intro F hf
  let W (n) := ⋃ x, ⋃ (_ : (V n x ∩ F).Nonempty), V n x
  refine isGδ_iff_eq_iInter_nat.mpr ⟨W, fun n ↦
    isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ (ho n x).1, ?_⟩
  ext x
  constructor
  · exact fun hx ↦ mem_iInter.mpr fun n ↦
      mem_iUnion₂.mpr ⟨x, ⟨x, (ho n x).2, hx⟩, (ho n x).2⟩
  intro hx
  by_contra he
  obtain ⟨n, hn⟩ := hb x Fᶜ (hf.isOpen_compl.mem_nhds he)
  obtain ⟨y, ⟨z, hz, hz'⟩, hy⟩ := mem_iUnion₂.mp (mem_iInter.mp hx n)
  exact hn y hy hz hz'

/-- Members of a σ-locally finite base subordinate to a cover refine it point-countably. -/
theorem SigmaLocallyFiniteBase.metaLindelof [h : SigmaLocallyFiniteBase X] :
    MetaLindelofSpace X := by
  obtain ⟨B, hb, hf⟩ := h.exists_basis
  constructor
  intro U hu hc
  let V := {v ∈ ⋃ n, B n | ∃ u ∈ U, v ⊆ u}
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨fun _ hv ↦ hb.isOpen hv.1, ?_, fun _ hv ↦ hv.2⟩, ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu', hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
    obtain ⟨v, hv, hx', hs⟩ := hb.isOpen_iff.mp (hu u hu') x hx
    exact mem_sUnion.mpr ⟨v, ⟨hv, u, hu', hs⟩, hx'⟩
  intro x
  apply (countable_iUnion fun n ↦ ((hf n).point_finite x).countable.image Subtype.val).mono
  rintro v ⟨⟨h, _⟩, hx⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact mem_iUnion.mpr ⟨n, ⟨v, hn⟩, hx, rfl⟩

namespace SierpinskiLevels

/-- An apex and a sequence of levels of Sierpiński pairs. -/
inductive Space
  | apex
  | point (n : ℕ) (x : ℝ) (generic : Bool)

open Space

instance : Nontrivial Space := ⟨apex, point 0 0 true, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ n x, point n x false ∈ U → point n x true ∈ U) ∧
    (apex ∈ U → ∃ k, ∀ n ≥ k, ∀ x, point n x true ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ trivial, fun _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun n x hx ↦ ⟨hu.1 n x hx.1, hv.1 n x hx.2⟩, fun h ↦ ?_⟩
    obtain ⟨k, hk⟩ := hu.2 h.1
    obtain ⟨l, hl⟩ := hv.2 h.2
    exact ⟨max k l, fun n hn x ↦ ⟨hk n (le_of_max_le_left hn) x, hl n (le_of_max_le_right hn) x⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · intro n x h
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp h
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).1 n x hx⟩
    intro h
    obtain ⟨U, hu, ha⟩ := mem_sUnion.mp h
    obtain ⟨k, hk⟩ := (hs U hu).2 ha
    exact ⟨k, fun n hn x ↦ mem_sUnion.mpr ⟨U, hu, hk n hn x⟩⟩

/-- The apex and generic points at or above level k. -/
def tail (k : ℕ) : Set Space :=
  {z | match z with
  | apex => True
  | point n _ b => n ≥ k ∧ b = true}

/-- A single pair. -/
def pair (n : ℕ) (x : ℝ) : Set Space := {point n x false, point n x true}

/-- The nth level of the base, including the nth basic neighbourhood of the apex. -/
def basic (n : ℕ) : Option (ℝ × Bool) → Set Space
  | none => tail n
  | some (x, false) => pair n x
  | some (x, true) => {point n x true}

private theorem tail_open (k) : IsOpen (tail k) :=
  ⟨fun _ _ h ↦ by simp [tail] at h, fun _ ↦ ⟨k, fun _ hn _ ↦ ⟨hn, rfl⟩⟩⟩

private theorem pair_open (n x) : IsOpen (pair n x) :=
  ⟨fun _ _ h ↦ by simpa [pair] using h, by simp [pair]⟩

private theorem basic_open (n i) : IsOpen (basic n i) := by
  rcases i with _ | ⟨x, _ | _⟩
  · exact tail_open _
  · exact pair_open _ _
  exact ⟨by simp [basic], by simp [basic]⟩

private theorem finite_level (n) : LocallyFinite (basic n) := by
  rintro (_ | ⟨m, x, b⟩)
  · refine ⟨tail (n + 1), (tail_open _).mem_nhds trivial, (finite_singleton none).subset ?_⟩
    rintro (_ | ⟨x, _ | _⟩) ⟨z, hz, ht⟩
    · exact rfl
    · rcases hz with rfl | rfl <;> simp [tail] at ht
    rw [show z = point n x true from hz] at ht
    simp [tail] at ht
  refine ⟨pair m x, (pair_open _ _).mem_nhds (by cases b <;> simp [pair]),
    (((finite_singleton (some (x, true))).insert (some (x, false))).insert none).subset ?_⟩
  rintro (_ | ⟨y, _ | _⟩) ⟨z, hz, ht⟩
  · exact Or.inl rfl
  · rcases hz with rfl | rfl <;> simp [pair] at ht <;> simp [ht.2]
  rw [show z = point n y true from hz] at ht
  simp [pair] at ht
  simp [ht.2]

instance : SigmaLocallyFiniteBase Space := by
  refine ⟨⟨fun k ↦ range (basic k), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    fun k ↦ (finite_level k).on_range⟩⟩
  · intro U h
    obtain ⟨k, i, rfl⟩ := mem_iUnion.mp h
    exact basic_open _ _
  rintro (_ | ⟨n, x, _ | _⟩) U h hu
  · obtain ⟨k, hk⟩ := hu.2 h
    refine ⟨_, mem_iUnion.mpr ⟨k, mem_range_self none⟩, trivial, ?_⟩
    rintro (_ | ⟨n, x, b⟩) hz
    · exact h
    rw [show b = true from hz.2]
    exact hk n hz.1 x
  · exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self (some (x, false))⟩, Or.inl rfl,
      insert_subset h (singleton_subset_iff.mpr (hu.1 n x h))⟩
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self (some (x, true))⟩, rfl, singleton_subset_iff.mpr h⟩

/-- Every refinement of the pair cover with the largest tail meets every apex
neighbourhood in uncountably many members. -/
theorem not_paraLindelof : ¬ ParaLindelofSpace Space := by
  intro h
  let U := insert (tail 0) (⋃ n, range (pair n))
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro _ (rfl | hu)
    · exact tail_open _
    obtain ⟨n, x, rfl⟩ := mem_iUnion.mp hu
    exact pair_open _ _
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (_ | ⟨n, x, b⟩)
    · exact mem_sUnion.mpr ⟨_, Or.inl rfl, trivial⟩
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_iUnion.mpr ⟨n, mem_range_self x⟩), by
      cases b <;> simp [pair]⟩
  obtain ⟨V, hv, hp⟩ := h.refineCover _ ho hc
  obtain ⟨S, hs, hc'⟩ := hp apex
  obtain ⟨W, hw, hw', ha⟩ := mem_nhds_iff.mp hs
  obtain ⟨n, hn⟩ := hw'.2 ha
  choose f hf hm using fun x ↦ mem_sUnion.mp
    ((hv 0).cover.symm ▸ mem_univ (point n x false) : point n x false ∈ ⋃₀ V 0)
  have hi : Function.Injective f := by
    intro x y hxy
    obtain ⟨_, h | h, hs⟩ := (hv 0).refines _ (hf x)
    · rw [h] at hs
      exact False.elim (by simpa [tail] using hs (hm x))
    obtain ⟨m, z, rfl⟩ := mem_iUnion.mp h
    have hx := hs (hm x)
    have hy := hs (hxy.symm ▸ hm y : point n y false ∈ f x)
    simp only [pair, mem_insert_iff, mem_singleton_iff, point.injEq,
      Bool.false_eq_true, and_false, or_false, and_true] at hx hy
    exact hx.2.trans hy.2.symm
  apply not_countable_univ (α := ℝ)
  refine Set.countable_of_injective_of_countable_image hi.injOn (hc'.mono ?_)
  rintro _ ⟨x, _, rfl⟩
  exact ⟨hf x, point n x true, ((hv 0).isOpen _ (hf x)).1 n x (hm x), hw (hn n le_rfl x)⟩

end SierpinskiLevels
end TopologyByExample
