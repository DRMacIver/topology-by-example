/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesChainValues
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
import TopologyByExample.Theorems.TinyBundle010

/-!
# Size, isolated points and cellularity of the chains over Vaughan's space

A Jones chain over an infinite space has the cardinality of this space, and so has its upper half.
If uncountably many points outside the two glued sets are isolated, then neither the chain nor its
upper half satisfies the countable chain condition. We apply this to Vaughan's space, which has
cardinality `ℵ₁` and is scattered.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal Order

namespace TopologyByExample

namespace DoubleJones.Data

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-- A Jones chain over an infinite space has the cardinality of the space. -/
theorem mk_space_eq [Infinite Y] : #(Space d) = #Y := by
  refine le_antisymm ?_ (mk_le_of_injective (d.closedEmbedding_chart 0).injective)
  let f : Space d → Option (Option (ℤ × Y))
    | .neg => none
    | .pos => some none
    | .point k z => some (some (k, z))
  have hf : Function.Injective f := by
    rintro (_ | _ | ⟨k, z⟩) (_ | _ | ⟨l, w⟩) h' <;> simp_all [f]
  have h0 : ℵ₀ ≤ #Y := aleph0_le_mk Y
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_option, mk_option, mk_prod, mk_int, lift_aleph0, lift_uzero, aleph0_mul_eq h0,
    add_one_eq h0, add_one_eq h0]

/-- The upper half of a Jones chain over an infinite space has the cardinality of the space. -/
theorem mk_half_eq [Infinite Y] : #d.Half = #Y := by
  refine le_antisymm ((mk_subtype_le _).trans d.mk_space_eq.le) ?_
  refine mk_le_of_injective (f := fun y ↦ (⟨d.chart 0 y, d.chart_mem_half le_rfl y⟩ : d.Half))
    fun y z h ↦ (d.closedEmbedding_chart 0).injective (congrArg Subtype.val h)

/-- A Jones chain over an infinite space and its upper half have the cardinality of the space. -/
theorem mk_space_and_half [Infinite Y] : #(Space d) = #Y ∧ #d.Half = #Y :=
  ⟨d.mk_space_eq, d.mk_half_eq⟩

/-- Uncountably many isolated points refute the countable chain condition. -/
private theorem not_ccc_of_isolated {Z : Type*} [TopologicalSpace Z] {A : Set Z}
    (hA : ¬ A.Countable) (h : ∀ z ∈ A, IsOpen ({z} : Set Z)) :
    ¬ ∀ S : Set (Set Z), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := fun hc ↦ by
  refine hA (countable_of_injective_of_countable_image singleton_injective.injOn
    (hc (singleton '' A) ?_ ?_))
  · rintro _ ⟨z, hz, rfl⟩
    exact ⟨h z hz, singleton_nonempty z⟩
  · rintro _ ⟨z, _, rfl⟩ _ ⟨w, _, rfl⟩ hne
    exact disjoint_singleton.2 fun he ↦ hne (by rw [he])

/-- An isolated point outside the glued sets stays isolated in every level of the chain. -/
theorem isOpen_singleton_chart {y : Y} (hy : IsOpen ({y} : Set Y)) (hyd : y ∉ d.H ∪ d.K) (n : ℤ) :
    IsOpen ({d.chart n y} : Set (Space d)) := by
  rw [mem_union, not_or] at hyd
  rw [← image_singleton]
  exact d.isOpen_chart_image hy (disjoint_singleton_left.2 hyd.1)
    (disjoint_singleton_left.2 hyd.2) n

/-- A Jones chain does not satisfy the countable chain condition if uncountably many points outside
the glued sets are isolated. -/
theorem not_countableChainCondition {A : Set Y} (hA : ¬ A.Countable)
    (h : ∀ y ∈ A, IsOpen ({y} : Set Y) ∧ y ∉ d.H ∪ d.K) :
    ¬ ∀ S : Set (Set (Space d)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  refine not_ccc_of_isolated (A := d.chart 0 '' A) (fun hc ↦ hA
    (countable_of_injective_of_countable_image (d.closedEmbedding_chart 0).injective.injOn hc)) ?_
  rintro _ ⟨y, hy, rfl⟩
  exact d.isOpen_singleton_chart (h y hy).1 (h y hy).2 0

/-- The upper half of a Jones chain does not satisfy the countable chain condition if uncountably
many points outside the glued sets are isolated. -/
theorem not_countableChainCondition_half {A : Set Y} (hA : ¬ A.Countable)
    (h : ∀ y ∈ A, IsOpen ({y} : Set Y) ∧ y ∉ d.H ∪ d.K) :
    ¬ ∀ S : Set (Set d.Half), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  refine not_ccc_of_isolated (A := Subtype.val ⁻¹' (d.chart 0 '' A)) (fun hc ↦ hA
    (countable_of_injective_of_countable_image (d.closedEmbedding_chart 0).injective.injOn
      ((hc.image Subtype.val).mono ?_))) ?_
  · rintro _ ⟨y, hy, rfl⟩
    exact ⟨⟨d.chart 0 y, d.chart_mem_half le_rfl y⟩, ⟨y, hy, rfl⟩, rfl⟩
  · rintro ⟨_, hz⟩ ⟨y, hy, rfl⟩
    convert (d.isOpen_singleton_chart (h y hy).1 (h y hy).2 0).preimage
      (continuous_subtypeVal (p := (· ∈ d.half)))
    ext w
    simp [Subtype.ext_iff]

/-- Neither a Jones chain nor its upper half satisfies the countable chain condition if uncountably
many points outside the glued sets are isolated. -/
theorem not_countableChainCondition_and_half {A : Set Y} (hA : ¬ A.Countable)
    (h : ∀ y ∈ A, IsOpen ({y} : Set Y) ∧ y ∉ d.H ∪ d.K) :
    (¬ ∀ S : Set (Set (Space d)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧
    ¬ ∀ S : Set (Set d.Half), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  ⟨d.not_countableChainCondition hA h, d.not_countableChainCondition_half hA h⟩

end DoubleJones.Data

namespace VaughanChain

open VaughanSpace OmegaOne

/-- Uncountably many points of the columns of Vaughan's space are isolated. -/
private theorem isolated : ¬ (range fun α : OmegaOne ↦ pt (succ α) 0).Countable ∧
    ∀ y ∈ range fun α : OmegaOne ↦ pt (succ α) 0,
      IsOpen ({y} : Set VaughanSpace) ∧ y ∉ data.H ∪ data.K := by
  constructor
  · intro h
    have hf : Function.Injective fun α : OmegaOne ↦ pt (succ α) 0 := fun a b hab ↦ by
      simp only [pt.injEq, and_true] at hab
      exact succ_injective hab
    exact not_countable_univ (by simpa using h.preimage hf)
  · rintro _ ⟨α, rfl⟩
    refine ⟨?_, by rintro (h | h) <;> exact h⟩
    change IsOpen {pt (succ α) 0}
    rw [← basic_pt_of_not_isSuccLimit (not_isSuccLimit_succ α) 0 (⊥, 0)]
    exact isOpen_basic (isIndex_bot _ _)

private theorem infinite_space : Infinite VaughanSpace :=
  infinite_iff.2 (OrdinalCardinalityRemainder.vaughan ▸ aleph0_le_aleph 1)

/-- The Vaughan chain has cardinality `ℵ₁`. -/
theorem mk_eq : #VaughanChain = aleph 1 :=
  have := infinite_space
  data.mk_space_eq.trans OrdinalCardinalityRemainder.vaughan

/-- The Vaughan chain does not satisfy the countable chain condition. -/
theorem not_countableChainCondition : ¬ ∀ S : Set (Set VaughanChain),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  data.not_countableChainCondition isolated.1 isolated.2

/-- The Vaughan chain is scattered. -/
theorem scatteredSpace : ScatteredSpace VaughanChain :=
  data.scatteredSpace

end VaughanChain

namespace HalfVaughanChain

open VaughanChain

/-- The half Vaughan chain has cardinality `ℵ₁`. -/
theorem mk_eq : #HalfVaughanChain = aleph 1 :=
  have := infinite_space
  data.mk_half_eq.trans OrdinalCardinalityRemainder.vaughan

/-- The half Vaughan chain does not satisfy the countable chain condition. -/
theorem not_countableChainCondition : ¬ ∀ S : Set (Set HalfVaughanChain),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  data.not_countableChainCondition_half isolated.1 isolated.2

/-- The half Vaughan chain is scattered. -/
theorem scatteredSpace : ScatteredSpace HalfVaughanChain :=
  have := VaughanChain.scatteredSpace
  .of_injective Subtype.val_injective continuous_subtypeVal

end HalfVaughanChain

end TopologyByExample
