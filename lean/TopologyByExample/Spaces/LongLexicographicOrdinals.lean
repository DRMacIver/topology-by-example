/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle009
import TopologyByExample.Theorems.SparseTwin012

/-!
# `TopologyByExample.Spaces.LongLexicographicOrdinals`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.LongLexicographicPaths
section _Consolidated_001

/-!
# Constant paths in the long lexicographic sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Function
open Prod.Lex

namespace TopologyByExample
namespace LongLexicographicRay

/-- Collapse all earlier blocks to the minimum and all later blocks to the maximum. -/
noncomputable def blockClamp (α : OmegaOne) (p : LongLexicographicRay) : LexicographicHilbertCube :=
  if (ofLex p).1 < α then ⊥ else
    if (ofLex p).1 = α then (ofLex p).2.val else ⊤

/-- The block collapse preserves the order. -/
theorem monotone_blockClamp (α : OmegaOne) : Monotone (blockClamp α) := by
  intro p q hpq
  have hfst := monotone_fst _ _ hpq
  by_cases hp : (ofLex p).1 < α
  · simp only [blockClamp, hp, ↓reduceIte]
    exact bot_le
  by_cases hq : (ofLex q).1 < α
  · exact (hp (hfst.trans_lt hq)).elim
  by_cases hp' : (ofLex p).1 = α
  · by_cases hq' : (ofLex q).1 = α
    · simp only [blockClamp, hp', hq', lt_self_iff_false, ↓reduceIte]
      rcases toLex_le_toLex.1 hpq with h | ⟨_, h⟩
      · change (ofLex p).1 < (ofLex q).1 at h
        rw [hp', hq'] at h
        exact (lt_irrefl _ h).elim
      · exact h
    · simp only [blockClamp, hq, hp', hq', lt_self_iff_false, ↓reduceIte]
      exact le_top
  · have hq' : (ofLex q).1 ≠ α := fun h =>
      hp' (le_antisymm (hfst.trans_eq h) (le_of_not_gt hp))
    simp only [blockClamp, hp, hq, hp', hq', ↓reduceIte]
    exact le_rfl

/-- Every point of the compact cube is attained by a block collapse. -/
theorem surjective_blockClamp (α : OmegaOne) : Surjective (blockClamp α) := by
  intro x
  by_cases hx : x = ⊤
  · subst x
    exact ⟨toLex (Order.succ α, blockMin), by
      simp [blockClamp, not_lt_of_ge (Order.lt_succ α).le, (Order.lt_succ α).ne']⟩
  · exact ⟨toLex (α, ⟨x, lt_top_iff_ne_top.mpr hx⟩), by simp [blockClamp]⟩

/-- The block collapse is continuous because it is a monotone surjection onto a dense order. -/
theorem continuous_blockClamp (α : OmegaOne) : Continuous (blockClamp α) :=
  (monotone_blockClamp α).continuous_of_surjective (surjective_blockClamp α)

/-- The block containing the smaller point distinguishes any ordered pair of points. -/
theorem blockClamp_lt_of_lt {p q : LongLexicographicRay} (hpq : p < q) :
    blockClamp (ofLex p).1 p < blockClamp (ofLex p).1 q := by
  obtain ⟨⟨α, a⟩, rfl⟩ := toLex.surjective p
  obtain ⟨⟨β, b⟩, rfl⟩ := toLex.surjective q
  rcases toLex_lt_toLex.1 hpq with h | ⟨rfl, h⟩
  · simpa [blockClamp, not_lt_of_ge h.le, h.ne'] using a.property
  · simpa [blockClamp] using
      (show (a : LexicographicHilbertCube) < b from h)

/-- Every path in the long sum is constant. -/
instance : TotallyPathDisconnectedSpace LongLexicographicRay := by
  constructor
  intro p q hpq
  rcases lt_trichotomy p q with h | rfl | h
  · exact ((blockClamp_lt_of_lt h).ne (TotallyPathDisconnectedSpace.eq_of_joined _ _
      (hpq.map (continuous_blockClamp _)))).elim
  · rfl
  · exact ((blockClamp_lt_of_lt h).ne (TotallyPathDisconnectedSpace.eq_of_joined _ _
      (hpq.symm.map (continuous_blockClamp _)))).elim

end LongLexicographicRay
namespace LongLexicographicClosedRay

/-- Extend a block collapse by sending the final endpoint to the cube's maximum. -/
noncomputable def blockClamp (α : OmegaOne) :
    LongLexicographicClosedRay → LexicographicHilbertCube :=
  WithTop.recTopCoe ⊤ (LongLexicographicRay.blockClamp α)

/-- The extended block collapse preserves the order. -/
theorem monotone_blockClamp (α : OmegaOne) : Monotone (blockClamp α) := by
  intro p q hpq
  induction p using WithTop.recTopCoe with
  | top =>
    have hq : q = ⊤ := top_le_iff.mp hpq
    subst q
    exact le_rfl
  | coe p =>
    induction q using WithTop.recTopCoe with
    | top => exact le_top
    | coe q => exact LongLexicographicRay.monotone_blockClamp α (WithTop.coe_le_coe.mp hpq)

/-- The extended collapse still attains every point of the cube. -/
theorem surjective_blockClamp (α : OmegaOne) : Surjective (blockClamp α) := by
  intro x
  obtain ⟨p, hp⟩ := LongLexicographicRay.surjective_blockClamp α x
  exact ⟨(p : WithTop LongLexicographicRay), hp⟩

/-- The extended block collapse is continuous. -/
theorem continuous_blockClamp (α : OmegaOne) : Continuous (blockClamp α) :=
  (monotone_blockClamp α).continuous_of_surjective (surjective_blockClamp α)

/-- Every path in the long sum with its final endpoint is constant. -/
instance : TotallyPathDisconnectedSpace LongLexicographicClosedRay := by
  constructor
  suffices h : ∀ p q : LongLexicographicClosedRay, p < q → ¬ Joined p q by
    intro p q hpq
    rcases lt_trichotomy p q with hp | rfl | hq
    · exact (h p q hp hpq).elim
    · rfl
    · exact (h q p hq hpq.symm).elim
  intro p q hpq hj
  induction p using WithTop.recTopCoe with
  | top => exact (not_lt_of_ge le_top hpq).elim
  | coe p =>
    have he := TotallyPathDisconnectedSpace.eq_of_joined _ _
      (hj.map (continuous_blockClamp (ofLex p).1))
    induction q using WithTop.recTopCoe with
    | top =>
      have hne : blockClamp (ofLex p).1 (p : WithTop LongLexicographicRay) <
          blockClamp (ofLex p).1 ⊤ := by
        simp only [blockClamp, WithTop.recTopCoe_coe,
          LongLexicographicRay.blockClamp, lt_self_iff_false, ↓reduceIte]
        exact (ofLex p).2.property
      exact hne.ne he
    | coe q => exact (LongLexicographicRay.blockClamp_lt_of_lt
        (WithTop.coe_lt_coe.mp hpq)).ne he

end LongLexicographicClosedRay
end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.LongLexicographicOrdinals
section _Consolidated_002

/-!
# Closed ordinal copies in the long lexicographic sum

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Function
open Prod.Lex

namespace TopologyByExample
namespace LongLexicographicRay

/-- The map `α ↦ (α, 0)` from `ω₁` to the long ray. -/
noncomputable def ofOmegaOne (α : OmegaOne) : LongLexicographicRay := toLex (α, blockMin)

/-- The map `α ↦ (α, 0)` is strictly monotone. -/
theorem strictMono_ofOmegaOne : StrictMono ofOmegaOne := fun _ _ h ↦ toLex_lt_toLex.2 (Or.inl h)

/-- A point lies below the minimum of the block `α` exactly when its block precedes `α`. -/
theorem lt_ofOmegaOne_iff {p : LongLexicographicRay} {α : OmegaOne} :
    p < ofOmegaOne α ↔ (ofLex p).1 < α := by
  obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective p
  change (toLex (β, t) : OmegaOne ×ₗ LongLexicographicBlock) < toLex (α, blockMin) ↔ β < α
  rw [toLex_lt_toLex]
  exact ⟨fun h ↦ h.resolve_right fun h' ↦ (blockMin_le t).not_gt h'.2, Or.inl⟩

/-- A point strictly between the minima of the blocks `α` and `α + 1` lies in the block `α`. -/
theorem fst_eq_of_mem_Ioo {α : OmegaOne} {p : LongLexicographicRay}
    (hp : p ∈ Ioo (ofOmegaOne α) (ofOmegaOne (Order.succ α))) : (ofLex p).1 = α :=
  le_antisymm (Order.le_of_lt_succ (lt_ofOmegaOne_iff.1 hp.2)) (monotone_fst _ _ hp.1.le)

/-- The long sum fails the countable chain condition: the open intervals between consecutive
block minima are uncountably many pairwise disjoint nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set LongLexicographicRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_pairwise_disjoint
    (U := fun α : OmegaOne ↦ Ioo (ofOmegaOne α) (ofOmegaOne (Order.succ α)))
    (fun _ ↦ isOpen_Ioo) (fun α ↦ nonempty_Ioo.2 (strictMono_ofOmegaOne (Order.lt_succ α)))
    fun _ _ hαβ ↦ Set.disjoint_left.2 fun _ h₁ h₂ ↦
      hαβ ((fst_eq_of_mem_Ioo h₁).symm.trans (fst_eq_of_mem_Ioo h₂))

/-- The map `α ↦ (α, 0)` is continuous: the preimage of the ray above `(β, t)` is the ray above
`β`, and the preimage of the ray below `(β, t)` is `[0, β)` if `t = 0` and `[0, β]` otherwise. -/
theorem continuous_ofOmegaOne : Continuous ofOmegaOne := by
  rw [OrderTopology.topology_eq_generate_intervals (α := LongLexicographicRay),
    continuous_generateFrom_iff]
  rintro s ⟨p, rfl | rfl⟩ <;> obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective p
  · convert isOpen_Ioi (a := β) using 1
    ext α
    exact lt_ofOmegaOne_iff
  · by_cases ht : blockMin < t
    · convert OmegaOne.isOpen_Iic β using 1
      ext α
      change (toLex (α, blockMin) : OmegaOne ×ₗ LongLexicographicBlock) < toLex (β, t) ↔ α ≤ β
      rw [toLex_lt_toLex]
      refine ⟨fun h ↦ h.elim le_of_lt fun h' ↦ h'.1.le, fun h ↦ ?_⟩
      rcases h.lt_or_eq with h | h
      exacts [Or.inl h, Or.inr ⟨h, ht⟩]
    · convert isOpen_Iio (a := β) using 1
      ext α
      change (toLex (α, blockMin) : OmegaOne ×ₗ LongLexicographicBlock) < toLex (β, t) ↔ α < β
      rw [toLex_lt_toLex]
      exact ⟨fun h ↦ h.resolve_right fun h' ↦ ht h'.2, Or.inl⟩

/-- The map `α ↦ (α, 0)` is an embedding of `ω₁` in the long ray. -/
theorem isInducing_ofOmegaOne : IsInducing ofOmegaOne :=
  isInducing_of_strictMono_of_continuous strictMono_ofOmegaOne continuous_ofOmegaOne


/-- The block minima form a closed subset of the long sum. -/
theorem isClosed_range_ofOmegaOne : IsClosed (range ofOmegaOne) := by
  rw [← isOpen_compl_iff]
  have he : (range ofOmegaOne)ᶜ =
      ⋃ α : OmegaOne, Ioo (ofOmegaOne α) (ofOmegaOne (Order.succ α)) := by
    ext p
    obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective p
    constructor
    · intro hp
      have ht : blockMin < t := lt_of_le_of_ne (blockMin_le t) (by
        intro h
        exact hp ⟨β, by simp only [ofOmegaOne, h]; rfl⟩)
      exact mem_iUnion.mpr ⟨β, toLex_lt_toLex.mpr (Or.inr ⟨rfl, ht⟩),
        toLex_lt_toLex.mpr (Or.inl (Order.lt_succ β))⟩
    · rintro hp ⟨γ, hγ⟩
      obtain ⟨α, hl, hr⟩ := mem_iUnion.mp hp
      rw [← hγ] at hl hr
      have hl' : α < γ := by
        rcases toLex_lt_toLex.mp hl with h | ⟨_, h⟩
        · exact h
        · exact (lt_irrefl _ h).elim
      have hr' : γ < Order.succ α := by
        rcases toLex_lt_toLex.mp hr with h | ⟨_, h⟩
        · exact h
        · exact (lt_irrefl _ h).elim
      exact (Order.succ_le_of_lt hl').not_gt hr'
  rw [he]
  exact isOpen_iUnion fun _ => isOpen_Ioo

/-- The ordinal block minima give a closed embedding. -/
theorem isClosedEmbedding_ofOmegaOne : IsClosedEmbedding ofOmegaOne :=
  ⟨⟨isInducing_ofOmegaOne, strictMono_ofOmegaOne.injective⟩, isClosed_range_ofOmegaOne⟩

end LongLexicographicRay
namespace LongLexicographicClosedRay

/-- Map countable ordinals to block minima and the last ordinal to the final endpoint. -/
noncomputable def ofOrdinal : WithTop OmegaOne → LongLexicographicClosedRay :=
  WithTop.map LongLexicographicRay.ofOmegaOne

/-- The ordinal inclusion is strictly monotone. -/
theorem strictMono_ofOrdinal : StrictMono ofOrdinal := by
  intro a b hab
  induction a using WithTop.recTopCoe with
  | top => exact (not_lt_of_ge le_top hab).elim
  | coe a =>
    induction b using WithTop.recTopCoe with
    | top => exact WithTop.coe_lt_top _
    | coe b =>
      exact WithTop.coe_lt_coe.mpr
        (LongLexicographicRay.strictMono_ofOmegaOne (WithTop.coe_lt_coe.mp hab))

/-- The ordinal inclusion is continuous at every point, including the final endpoint. -/
theorem continuous_ofOrdinal : Continuous ofOrdinal := by
  change Continuous (WithTop.map LongLexicographicRay.ofOmegaOne)
  apply OrderTopology.continuous_iff.mpr
  intro p
  induction p using WithTop.recTopCoe with
  | top =>
    constructor
    · have he : WithTop.map LongLexicographicRay.ofOmegaOne ⁻¹'
          Ioi (⊤ : WithTop LongLexicographicRay) = ∅ := by
        ext a
        simp only [mem_preimage, mem_Ioi, mem_empty_iff_false, iff_false]
        exact not_lt_of_ge le_top
      rw [he]
      exact isOpen_empty
    · convert isOpen_Iio (a := (⊤ : WithTop OmegaOne)) using 1
      ext a
      change WithTop.map LongLexicographicRay.ofOmegaOne a <
        (⊤ : WithTop LongLexicographicRay) ↔ a < ⊤
      induction a using WithTop.recTopCoe <;> simp
  | coe p =>
    let β := (ofLex p).1
    let t := (ofLex p).2
    constructor
    · convert isOpen_Ioi (a := (β : WithTop OmegaOne)) using 1
      ext a
      induction a using WithTop.recTopCoe with
      | top =>
        change (p : WithTop LongLexicographicRay) < ⊤ ↔
          (β : WithTop OmegaOne) < ⊤
        simp
      | coe a =>
        change (p : WithTop LongLexicographicRay) <
          ↑(LongLexicographicRay.ofOmegaOne a) ↔ (β : WithTop OmegaOne) < ↑a
        rw [WithTop.coe_lt_coe, WithTop.coe_lt_coe]
        change (toLex (β, t) : OmegaOne ×ₗ LongLexicographicBlock) <
          toLex (a, LongLexicographicRay.blockMin) ↔ β < a
        rw [toLex_lt_toLex]
        exact ⟨fun h => h.resolve_right fun h' =>
          (LongLexicographicRay.blockMin_le t).not_gt h'.2, Or.inl⟩
    · by_cases ht : LongLexicographicRay.blockMin < t
      · convert isOpen_Iio (a := ((Order.succ β : OmegaOne) : WithTop OmegaOne)) using 1
        ext a
        induction a using WithTop.recTopCoe with
        | top =>
          change (⊤ : WithTop LongLexicographicRay) < (p : WithTop LongLexicographicRay) ↔
            (⊤ : WithTop OmegaOne) < ↑(Order.succ β)
          simp
        | coe a =>
          change (↑(LongLexicographicRay.ofOmegaOne a) : WithTop LongLexicographicRay) <
            (p : WithTop LongLexicographicRay) ↔ (a : WithTop OmegaOne) < ↑(Order.succ β)
          rw [WithTop.coe_lt_coe, WithTop.coe_lt_coe]
          change (toLex (a, LongLexicographicRay.blockMin) : OmegaOne ×ₗ LongLexicographicBlock) <
            toLex (β, t) ↔ a < Order.succ β
          rw [toLex_lt_toLex]
          constructor
          · rintro (h | ⟨rfl, _⟩)
            · exact h.trans (Order.lt_succ β)
            · exact Order.lt_succ _
          · intro h
            rcases (Order.le_of_lt_succ h).lt_or_eq with h | h
            · exact Or.inl h
            · exact Or.inr ⟨h, ht⟩
      · convert isOpen_Iio (a := (β : WithTop OmegaOne)) using 1
        ext a
        induction a using WithTop.recTopCoe with
        | top =>
          change (⊤ : WithTop LongLexicographicRay) < (p : WithTop LongLexicographicRay) ↔
            (⊤ : WithTop OmegaOne) < ↑β
          simp
        | coe a =>
          change (↑(LongLexicographicRay.ofOmegaOne a) : WithTop LongLexicographicRay) <
            (p : WithTop LongLexicographicRay) ↔ (a : WithTop OmegaOne) < ↑β
          rw [WithTop.coe_lt_coe, WithTop.coe_lt_coe]
          change (toLex (a, LongLexicographicRay.blockMin) : OmegaOne ×ₗ LongLexicographicBlock) <
            toLex (β, t) ↔ a < β
          rw [toLex_lt_toLex]
          exact ⟨fun h => h.resolve_right fun h' => ht h'.2, Or.inl⟩

/-- The compact ordinal interval embeds as a closed subset. -/
theorem isClosedEmbedding_ofOrdinal : IsClosedEmbedding ofOrdinal :=
  continuous_ofOrdinal.isClosedEmbedding strictMono_ofOrdinal.injective

end LongLexicographicClosedRay
end TopologyByExample

end
end _Consolidated_002
