/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiGenerated
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces

/-!
# Convergent play on the two uncountable chains with common top

The least point of either arm has uncountable character because of the other arm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

namespace TwoOmegaOneTopScottSpace

/-- A convergent strategy cannot supply a base at the bottom of the first arm. -/
theorem not_convergentlyStronglyChoquet :
    ¬ConvergentlyStronglyChoquetSpace TwoOmegaOneTopScottSpace := by
  intro h
  let x : TwoOmegaOneTopScottSpace := ⟨Sum.inl (⊥, false)⟩
  obtain ⟨y, hy, -, B, hb⟩ := h.approximate x (fun _ ↦ univ) (fun _ ↦ univ_mem)
  have hey : y = x := by
    rcases specLE_iff.mp (specLE_iff_specializes.mpr hy) with e | ⟨a, b, i, ey, ex, hab⟩
    · exact (Sum.inl_ne_inr e).elim
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Sum.inl.inj ex).symm
      exact TwoOmegaOneTopScottSpace.ext (ey.trans (by rw [le_bot_iff.mp hab]))
  subst y
  have meet (n : ℕ) : ∃ a : OmegaOne, (⟨Sum.inl (a, true)⟩ : TwoOmegaOneTopScottSpace) ∈ B n := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (hb.mem n)
    rcases isOpen_iff.mp ho with rfl | ⟨a, b, -, -, rfl⟩
    · exact (notMem_empty _ hx).elim
    · exact ⟨b, hu (show b ≤ b from le_rfl)⟩
  choose f hf using meet
  obtain ⟨b, hbound⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  have ho : IsOpen (basicOpen ⊥ (Order.succ b)) :=
    isOpen_iff.mpr (.inr ⟨_, _, .inl rfl, .inr ⟨b, rfl⟩, rfl⟩)
  obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp (ho.mem_nhds (show (⊥ : OmegaOne) ≤ ⊥ from le_rfl))
  exact (Order.lt_succ b).not_ge ((show Order.succ b ≤ f n from hn (hf n)).trans
    (hbound (mem_range_self n)))

end TwoOmegaOneTopScottSpace

end TopologyByExample
