/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LambdaNaturalGDelta

/-!
# The remainder of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- The real line is open in its Stone–Čech compactification. -/
theorem isOpen_range_real_unit : IsOpen (range (stoneCechUnit : ℝ → StoneCech ℝ)) :=
  isOpen_range_of_real_embedding isEmbedding_stoneCechUnit denseRange_stoneCechUnit

/-- The deleted natural-number remainder is the part of its closed hull outside the real line. -/
theorem deleted_eq_hull_inter_remainder :
    closure (range lambdaNat) \ range lambdaNat =
      closure (range lambdaNat) ∩ (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  ext p
  constructor
  · rintro ⟨hp, hn⟩
    refine ⟨hp, ?_⟩
    rintro ⟨x, rfl⟩
    exact real_mem x ⟨hp, hn⟩
  · rintro ⟨hp, hn⟩
    refine ⟨hp, ?_⟩
    rintro ⟨n, rfl⟩
    exact hn ⟨(n : ℝ), rfl⟩

/-- The natural-number remainder deleted from βℝ is closed. -/
theorem isClosed_deleted : IsClosed (closure (range lambdaNat) \ range lambdaNat) := by
  rw [deleted_eq_hull_inter_remainder]
  exact isClosed_closure.inter isOpen_range_real_unit.isClosed_compl

/-- The ambient inclusion identifies Λ with the open complement of the deleted remainder. -/
theorem isOpenEmbedding_inclusion : IsOpenEmbedding inclusion := by
  refine ⟨isEmbedding_inclusion, ?_⟩
  have he : range inclusion = (closure (range lambdaNat) \ range lambdaNat)ᶜ := by
    ext p
    constructor
    · rintro ⟨x, rfl⟩
      exact x.property
    · intro hp
      exact ⟨⟨p, hp⟩, rfl⟩
  rw [he]
  exact isClosed_deleted.isOpen_compl

instance : LocallyCompactSpace GillmanJerisonLambda :=
  isOpenEmbedding_inclusion.locallyCompactSpace

/-- The real image is a countable union of compact interval images. -/
theorem range_real_unit_eq_iUnion :
    range (stoneCechUnit : ℝ → StoneCech ℝ) =
      ⋃ n : ℕ, stoneCechUnit '' Icc (-(n : ℝ)) n := by
  ext p
  constructor
  · rintro ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := exists_nat_gt |x|
    exact mem_iUnion.2 ⟨n, x, abs_le.1 hn.le, rfl⟩
  · intro hp
    obtain ⟨n, x, _, rfl⟩ := mem_iUnion.1 hp
    exact mem_range_self x

/-- The Stone–Čech remainder of the real line is Gδ in the compactification. -/
theorem isGδ_real_remainder : IsGδ (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  rw [range_real_unit_eq_iUnion, compl_iUnion]
  exact IsGδ.iInter_of_isOpen fun n ↦
    (isCompact_Icc.image continuous_stoneCechUnit).isClosed.isOpen_compl

/-- The real Stone–Čech remainder is a continuous real zero-set. -/
theorem exists_real_remainder_zeroSet :
    ∃ f : StoneCech ℝ → ℝ, Continuous f ∧
      f ⁻¹' {0} = (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  obtain ⟨g, hg, _, _, _⟩ := exists_continuous_one_zero_of_isCompact_of_isGδ
    isOpen_range_real_unit.isClosed_compl.isCompact isGδ_real_remainder
    isClosed_empty (disjoint_empty _)
  refine ⟨fun p ↦ 1 - g p, continuous_const.sub g.continuous, ?_⟩
  rw [hg]
  ext p
  simp only [mem_preimage, mem_singleton_iff]
  constructor <;> intro h <;> linarith

/-- Pulling back the real unit image along the ambient inclusion recovers the real subspace of Λ. -/
theorem preimage_range_real_unit :
    inclusion ⁻¹' range (stoneCechUnit : ℝ → StoneCech ℝ) = range real := by
  have he : range (stoneCechUnit : ℝ → StoneCech ℝ) = inclusion '' range real :=
    range_comp inclusion real
  rw [he, preimage_image_eq _ isEmbedding_inclusion.injective]

/-- The part of Λ outside its real subspace is a continuous real zero-set. -/
theorem exists_remainder_zeroSet :
    ∃ f : GillmanJerisonLambda → ℝ, Continuous f ∧ f ⁻¹' {0} = (range real)ᶜ := by
  obtain ⟨f, hf, he⟩ := exists_real_remainder_zeroSet
  refine ⟨f ∘ inclusion, hf.comp isEmbedding_inclusion.continuous, ?_⟩
  rw [preimage_comp, he, preimage_compl, preimage_range_real_unit]

end TopologyByExample.GillmanJerisonLambda
