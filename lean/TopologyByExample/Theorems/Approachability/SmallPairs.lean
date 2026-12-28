/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.SmallStage

/-!
# Graphs of functions between small ordinals

A family of Kuratowski pairs of elements of a transitive set can be included
in a transitive set of the same infinite size bound by adding three ranges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Cardinal Order Forcing

variable {μ : Cardinal.{0}} {X : ZFSet.{0}} {I : Type}

/-- A transitive set of size at most μ. -/
def Envelope (μ : Cardinal.{0}) (X : ZFSet.{0}) : Prop := X.IsTransitive ∧ X.card ≤ μ

theorem Envelope.add (hX : Envelope μ X) (h : ℵ₀ ≤ μ) (hi : #I ≤ μ)
    (p : I → ZFSet.{0}) (hp : ∀ i, p i ⊆ X) :
    Envelope μ (X ∪ ZFSet.range p) := by
  constructor
  · intro y hy z hz
    refine ZFSet.mem_union.mpr (.inl ?_)
    rcases ZFSet.mem_union.mp hy with hy | hy
    · exact hX.1 y hy hz
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hy
    exact hp i hz
  · have hl : (ZFSet.range p).card ≤ #I := by
      simpa using ZFSet.lift_card_range_le (f := p)
    exact ZFSet.card_union_le.trans (Cardinal.add_le_of_le h hX.2 (hl.trans hi))

theorem Envelope.subset_stage (hX : Envelope μ X)
    (hL : SatisfiesAxLProp (univ : Set ZFSet.{0})) (h : ℵ₀ ≤ μ)
    {Y : ZFSet.{0}} (hy : Y ⊆ X) : Y ∈ lStage (succ μ).ord := by
  have ht : ZFSet.IsTransitive (insert Y X) := by
    intro z hz w hw
    apply ZFSet.mem_insert_of_mem
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact hy hw
    · exact hX.1 z hz hw
  exact small_stage hL h ht (ZFSet.card_insert_le.trans
    (Cardinal.add_le_of_le h hX.2 (one_le_aleph0.trans h))) (ZFSet.mem_insert _ _)

theorem Envelope.pairs (hX : Envelope μ X)
    (hL : SatisfiesAxLProp (univ : Set ZFSet.{0})) (h : ℵ₀ ≤ μ)
    (hi : #I ≤ μ) {a b : I → ZFSet.{0}} (ha : ∀ i, a i ∈ X) (hb : ∀ i, b i ∈ X) :
    ZFSet.range (fun i ↦ ZFSet.pair (a i) (b i)) ∈ lStage (succ μ).ord := by
  have hs := hX.add h hi (fun i ↦ {a i}) (by
    intro i z hz
    rw [ZFSet.mem_singleton.mp hz]
    exact ha i)
  have hd := hs.add h hi (fun i ↦ {a i, b i}) (by
    intro i z hz
    refine ZFSet.mem_union.mpr (.inl ?_)
    rcases ZFSet.mem_pair.mp hz with rfl | rfl
    · exact ha i
    · exact hb i)
  have hp := hd.add h hi (fun i ↦ ZFSet.pair (a i) (b i)) (by
    intro i z hz
    rcases ZFSet.mem_pair.mp hz with rfl | rfl
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr (ZFSet.mem_range_self i))))
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_range_self i)))
  exact hp.subset_stage hL h (fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz))

end TopologyByExample.Approachability
