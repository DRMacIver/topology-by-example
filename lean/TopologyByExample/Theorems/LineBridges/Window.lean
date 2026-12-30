/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Topology

/-!
# Real charts at the added points

Hausdorff separation in the original space makes a sufficiently
short crossing injective, even when the two full charts overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

/-- A small interval crosses a bridge injectively. -/
theorem window (b : I × ℕ) :
    ∃ a c : ℝ, a < 0 ∧ 0 < c ∧ InjOn (D.cross b) (Ioo a c) := by
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := t2_separation
    (show D.chart b 0 ≠ D.chart (step b) 0 from D.distinct.ne (step_ne b).symm)
  have ha := ((D.opened b).continuous.tendsto _ (hu.mem_nhds hU))
  have hc := ((D.opened (step b)).continuous.tendsto _ (hv.mem_nhds hV))
  obtain ⟨a, c, hz, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (inter_mem ha hc)
  refine ⟨a, c, hz.1, hz.2, ?_⟩
  intro t ht s hs' he
  rcases lt_trichotomy t 0 with h | rfl | h <;> rcases lt_trichotomy s 0 with k | rfl | k
  · rw [D.left b h, D.left b k] at he
    exact (D.opened b).injective (D.base_injective he)
  · rw [D.left b h, D.cross_zero] at he
    exact (D.apart _ _ he).elim
  · rw [D.left b h, D.right b k] at he
    exact (disjoint_left.mp hd (hs ht).1 ((D.base_injective he).symm ▸ (hs hs').2)).elim
  · rw [D.cross_zero, D.left b k] at he
    exact (D.apart _ _ he.symm).elim
  · rfl
  · rw [D.cross_zero, D.right b k] at he
    exact (D.apart _ _ he.symm).elim
  · rw [D.right b h, D.left b k] at he
    exact (disjoint_left.mp hd (hs hs').1 (D.base_injective he ▸ (hs ht).2)).elim
  · rw [D.right b h, D.cross_zero] at he
    exact (D.apart _ _ he).elim
  rw [D.right b h, D.right b k] at he
  exact (D.opened _).injective (D.base_injective he)

omit [T2Space Y] in
/-- Restriction to an injective window gives an open embedding. -/
theorem window_open (b : I × ℕ) {a c : ℝ} (hi : InjOn (D.cross b) (Ioo a c)) :
    IsOpenEmbedding (D.cross b ∘ ((↑) : Ioo a c → ℝ)) :=
  .of_continuous_injective_isOpenMap ((D.cross_continuous b).comp continuous_subtypeVal)
    (fun x y h ↦ Subtype.ext (hi x.property y.property h))
    ((D.cross_open b).comp isOpen_Ioo.isOpenEmbedding_subtypeVal.isOpenMap)

end Rows

end TopologyByExample.LineBridges
