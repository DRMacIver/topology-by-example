/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BridgedSum.Definition

/-!
# Reversing the bridge

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BridgeAt

open Set Topology Function

universe u v
variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
  {x₀ : X} {y₀ : Y}

/-- Reverse the bridge, exchanging its two summands. -/
@[expose] def reverse : BridgeAt x₀ y₀ → BridgeAt y₀ x₀ :=
  WedgeAt.paste (WedgeAt.paste east (edge ∘ unitInterval.symm)) west

omit [TopologicalSpace X] [TopologicalSpace Y] in
@[simp] theorem reverse_west (a : X) :
    reverse (x₀ := x₀) (y₀ := y₀) (west a) = east a := by
  rw [reverse, west, WedgeAt.paste_inl, WedgeAt.paste_inl]

omit [TopologicalSpace X] [TopologicalSpace Y] in
@[simp] theorem reverse_edge (t : unitInterval) :
    reverse (x₀ := x₀) (y₀ := y₀) (edge t) = edge (unitInterval.symm t) := by
  unfold reverse
  change WedgeAt.paste _ _ (WedgeAt.inl (WedgeAt.inr t)) = _
  rw [WedgeAt.paste_inl, WedgeAt.paste_inr]
  · rfl
  · simp

omit [TopologicalSpace X] [TopologicalSpace Y] in
@[simp] theorem reverse_east (a : Y) :
    reverse (x₀ := x₀) (y₀ := y₀) (east a) = west a := by
  unfold reverse east
  rw [WedgeAt.paste_inr]
  rw [WedgeAt.paste_inr]
  · simp
  · change east _ = _
    simp

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem reverse_reverse (z : BridgeAt x₀ y₀) : reverse (reverse z) = z := by
  have h (s) (t) (a : WedgeAt X unitInterval s t) :
      a ∈ range WedgeAt.inl ∪ range WedgeAt.inr :=
    WedgeAt.range_inl_union_range_inr.ge (mem_univ a)
  have hz : z ∈ range WedgeAt.inl ∪ range WedgeAt.inr :=
    WedgeAt.range_inl_union_range_inr.ge (mem_univ z)
  rcases hz with ⟨a,rfl⟩ | ⟨b,rfl⟩
  · rcases h _ _ a with ⟨b,rfl⟩ | ⟨b,rfl⟩
    · change reverse (reverse (west b)) = west b
      rw [reverse_west, reverse_east]
    · change reverse (reverse (edge b)) = edge b
      rw [reverse_edge, reverse_edge, unitInterval.symm_symm]
  · change reverse (reverse (east b)) = east b
    rw [reverse_east, reverse_west]

theorem continuous_reverse : Continuous (reverse (x₀ := x₀) (y₀ := y₀)) := by
  apply WedgeAt.continuous_paste
  · exact WedgeAt.continuous_paste embedding_east.continuous
      (embedding_edge.continuous.comp unitInterval.continuous_symm) (by simp)
  · exact embedding_west.continuous
  · rw [WedgeAt.paste_inr] <;> simp

/-- Exchanging the inputs gives a homeomorphic bridge. -/
def exchange (x₀ : X) (y₀ : Y) : BridgeAt x₀ y₀ ≃ₜ BridgeAt y₀ x₀ where
  toFun := reverse
  invFun := reverse
  left_inv := reverse_reverse
  right_inv := reverse_reverse
  continuous_toFun := continuous_reverse
  continuous_invFun := continuous_reverse

end TopologyByExample.BridgeAt
