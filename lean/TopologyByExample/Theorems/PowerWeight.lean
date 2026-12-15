/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Weight of powers

A power of a Hausdorff space with two points has weight at least the size of the index set: with
`b`, `a` separated by disjoint open sets `U ∋ a`, and `xⁱ` the point equal to `b` except for `a` at
coordinate `i`, a basic set containing `xⁱ` inside `{z | zᵢ ∈ U}` determines `i`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.PowerWeight

universe u

variable {I Y : Type u} [TopologicalSpace Y]

/-- A power of a Hausdorff space with two points has weight at least the size of the index. -/
theorem mk_le_of_isTopologicalBasis [T2Space Y] {a b : Y} (hab : a ≠ b)
    {B : Set (Set (I → Y))} (hB : IsTopologicalBasis B) : #I ≤ #B := by
  classical
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hab
  have hx : ∀ i, ∃ s ∈ B, update (fun _ => b) i a ∈ s ∧ s ⊆ (fun z : I → Y => z i) ⁻¹' U :=
    fun i => hB.exists_subset_of_mem_open (by simpa using haU)
      (hU.preimage (continuous_apply i))
  choose s hsB hxs hsU using hx
  refine Cardinal.mk_le_of_injective (f := fun i => (⟨s i, hsB i⟩ : B)) fun i j hij => ?_
  by_contra hne
  have hs : s i = s j := congrArg Subtype.val hij
  have h := hsU i (hs ▸ hxs j)
  simp only [mem_preimage, update_of_ne hne] at h
  exact hUV.le_bot ⟨h, hbV⟩

end TopologyByExample.PowerWeight
