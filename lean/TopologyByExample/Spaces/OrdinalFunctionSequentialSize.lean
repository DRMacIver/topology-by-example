/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionPiBase

/-!
# A bound from convergent sequences

A Hausdorff Fréchet–Urysohn space of density at most κ has at
most κ to the power ℵ₀ points, by coding each point as a limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal Cardinals

/-- Sequences in a fixed dense subset suffice to code all points. -/
theorem sequential_bound {X : Type} [TopologicalSpace X] [T2Space X]
    [FrechetUrysohnSpace X] {κ : Cardinal} (hd : density X ≤ κ) :
    #X ≤ κ ^ ℵ₀ := by
  obtain ⟨D, hD, hs⟩ := exists_dense_mk_le_density X
  choose v hv ht using fun x ↦ mem_closure_iff_seq_limit.mp (hD x)
  let e (x : X) (n : ℕ) : D := ⟨v x n, hv x n⟩
  have hi : Function.Injective e := by
    intro x y h
    have he : v x = v y := funext fun n ↦ congrArg Subtype.val (congrFun h n)
    exact tendsto_nhds_unique (ht x) (he.symm ▸ ht y)
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact power_le_power_right (hs.trans hd)

theorem size_upper (α : Ordinal.{0}) (G : Type) [TopologicalSpace G] [MetrizableSpace G]
    [Nontrivial G] [SeparableSpace G] : #(Space α G) ≤ aleph α ^ ℵ₀ := by
  have := game α G
  have : FrechetUrysohnSpace (Space α G) := WSpace.frechet
  have := tychonoff α G
  exact sequential_bound (density_eq α G).le

end TopologyByExample.OrdinalFunction
