/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Theorems.SparseTwin009

/-!
# `TopologyByExample.Theorems.SparseTwin022`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BernsteinRecursion
section _Consolidated_001

/-!
# Paired Bernstein recursion of length continuum

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal Ordinal
namespace TopologyByExample.BernsteinRecursion

/-- The initial ordinal of cardinality continuum, represented in the base universe. -/
abbrev Index := continuum.{0}.ord.ToType

/-- There are continuum many stages. -/
theorem cardinal_index : #Index = continuum := Cardinal.mk_ord_toType _

/-- Every proper initial segment has cardinality strictly below continuum. -/
theorem cardinal_initial (a : Index) : #(Iio a) < continuum := by
  have h : Cardinal.ord #Index = typeLT Index := by
    rw [cardinal_index, Ordinal.type_toType]
  simpa only [cardinal_index] using Cardinal.mk_Iio_lt a h

variable {X : Type}

/-- A continuum-sized set has a point outside any set smaller than continuum. -/
theorem exists_outside {C M : Set X} (hC : #C = continuum) (hM : #M < continuum) :
    ∃ x ∈ C, x ∉ M := by
  classical
  by_contra hn
  have hs : C ⊆ M := by
    intro x hx
    by_contra hm
    exact hn ⟨x, hx, hm⟩
  have hle := mk_le_mk_of_subset hs
  rw [hC] at hle
  exact hM.not_ge hle

/-- One stage selects two fresh points of the prescribed continuum-sized set. -/
theorem exists_pair (C : Index → Set X) (hC : ∀ a, #(C a) = continuum)
    (a : Index) (old : ∀ b, b < a → X × X) :
    ∃ p : X × X, p.1 ∈ C a ∧ p.2 ∈ C a ∧ p.1 ≠ p.2 ∧
      ∀ b (hb : b < a), p.1 ≠ (old b hb).1 ∧ p.1 ≠ (old b hb).2 ∧
        p.2 ≠ (old b hb).1 ∧ p.2 ≠ (old b hb).2 := by
  let M : Set X := range (fun b : Iio a ↦ (old b b.property).1) ∪
    range (fun b : Iio a ↦ (old b b.property).2)
  have hm : #M < continuum := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le
      (mk_range_le.trans_lt (cardinal_initial a))
      (mk_range_le.trans_lt (cardinal_initial a)))
  obtain ⟨x, hx, hxm⟩ := exists_outside (hC a) hm
  have hm' : #(insert x M : Set X) < continuum := mk_insert_le.trans_lt
    (add_one_lt_of_lt aleph0_lt_continuum.le hm)
  obtain ⟨y, hy, hym⟩ := exists_outside (hC a) hm'
  refine ⟨(x, y), hx, hy, ?_, ?_⟩
  · intro he
    exact hym (Or.inl he.symm)
  · intro b hb
    exact ⟨fun he ↦ hxm (Or.inl ⟨⟨b, hb⟩, he.symm⟩),
      fun he ↦ hxm (Or.inr ⟨⟨b, hb⟩, he.symm⟩),
      fun he ↦ hym (Or.inr (Or.inl ⟨⟨b, hb⟩, he.symm⟩)),
      fun he ↦ hym (Or.inr (Or.inr ⟨⟨b, hb⟩, he.symm⟩))⟩

/-- The paired transfinite recursion for prescribed continuum-sized subsets. -/
def pairs (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) : Index → X × X :=
  wellFounded_lt.fix fun a old ↦ (exists_pair C hC a old).choose

/-- Every chosen pair lies in its prescribed set and avoids both coordinates of earlier pairs. -/
theorem pairs_spec (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) (a : Index) :
    (pairs C hC a).1 ∈ C a ∧ (pairs C hC a).2 ∈ C a ∧
    (pairs C hC a).1 ≠ (pairs C hC a).2 ∧
    ∀ b < a, (pairs C hC a).1 ≠ (pairs C hC b).1 ∧
      (pairs C hC a).1 ≠ (pairs C hC b).2 ∧
      (pairs C hC a).2 ≠ (pairs C hC b).1 ∧
      (pairs C hC a).2 ≠ (pairs C hC b).2 := by
  rw [pairs, WellFounded.fix_eq]
  exact (exists_pair C hC a (fun b _ ↦ pairs C hC b)).choose_spec

/-- The first coordinate sequence is injective. -/
theorem first_injective (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) :
    Function.Injective (fun a ↦ (pairs C hC a).1) := by
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (((pairs_spec C hC b).2.2.2 a h).1 he.symm)
  · exact h
  · exact False.elim (((pairs_spec C hC a).2.2.2 b h).1 he)

/-- No first-coordinate point equals any second-coordinate point. -/
theorem disjoint_ranges (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) :
    Disjoint (range (fun a ↦ (pairs C hC a).1)) (range (fun a ↦ (pairs C hC a).2)) := by
  apply disjoint_left.mpr
  rintro x ⟨a, rfl⟩ ⟨b, he⟩
  rcases lt_trichotomy a b with h | rfl | h
  · exact ((pairs_spec C hC b).2.2.2 a h).2.2.1 he
  · exact (pairs_spec C hC a).2.2.1 he.symm
  · exact ((pairs_spec C hC a).2.2.2 b h).2.1 he.symm

end TopologyByExample.BernsteinRecursion

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CardinalityBounds
section _Consolidated_002

/-!
# Cardinal bounds from countability and separation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Cardinal Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- A second countable T0 space has cardinality at most continuum. -/
theorem cardinal_mk_le_continuum_of_secondCountable_t0
    [SecondCountableTopology X] [T0Space X] : #X ≤ 𝔠 := by
  obtain ⟨b, hbc, _, hb⟩ := TopologicalSpace.exists_countable_basis X
  let : Countable b := hbc.to_subtype
  let f : X → Set b := fun x => {s | x ∈ (s : Set X)}
  have hf : Function.Injective f := by
    intro x y hxy
    apply hb.eq_iff.mpr
    intro s hs
    exact Set.ext_iff.mp hxy ⟨s, hs⟩
  calc
    #X ≤ #(Set b) := mk_le_of_injective hf
    _ = 2 ^ #b := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- A separable Hausdorff space has cardinality at most two to continuum. -/
theorem cardinalityAtMostTwoToContinuum_of_separable_t2
    [TopologicalSpace.SeparableSpace X] [T2Space X] : CardinalityAtMostTwoToContinuum X := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  let : Countable D := hDc.to_subtype
  let f : X → Set (Set D) := fun x => {s | x ∈ closure (Subtype.val '' s)}
  have hf : Function.Injective f := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
    let s : Set D := Subtype.val ⁻¹' U
    have hs : Subtype.val '' s = U ∩ D := by ext z; simp [s, and_comm]
    have hx : s ∈ f x := by
      change x ∈ closure (Subtype.val '' s)
      rw [hs]
      exact hDd.open_subset_closure_inter hU hxU
    have hy : y ∈ closure (Subtype.val '' s) := (Set.ext_iff.mp hxy s).mp hx
    obtain ⟨z, hzV, hz⟩ := mem_closure_iff.mp hy V hV hyV
    rw [hs] at hz
    exact Set.disjoint_left.mp hUV hz.1 hzV
  change #X ≤ 2 ^ 𝔠
  calc
    #X ≤ #(Set (Set D)) := mk_le_of_injective hf
    _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ #D) := by rw [mk_set, mk_set]
    _ ≤ (2 : Cardinal) ^ ((2 : Cardinal) ^ ℵ₀) := power_le_power_left two_ne_zero
      (power_le_power_left two_ne_zero mk_le_aleph0)
    _ = 2 ^ 𝔠 := by rw [two_power_aleph0]

/-- The second countable T0 bound implies the larger chart bound. -/
theorem cardinalityAtMostTwoToContinuum_of_secondCountable_t0
    [SecondCountableTopology X] [T0Space X] : CardinalityAtMostTwoToContinuum X :=
  cardinal_mk_le_continuum_of_secondCountable_t0.trans (cantor 𝔠).le

/-- A second countable T0 space not smaller than continuum has exactly that cardinality. -/
theorem cardinalityContinuum_of_secondCountable_t0_not_less
    [SecondCountableTopology X] [T0Space X] (h : ¬ CardinalityLessThanContinuum X) :
    CardinalityContinuum X :=
  le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 (not_lt.mp h)

end TopologyByExample

end
end _Consolidated_002
