/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermFresh
public import TopologyByExample.Spaces.PointwisePermTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A convergent sequence of swaps

On pairwise disjoint pairs the transpositions are distinct and converge
to the identity. They eventually miss any given finite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

namespace Data

variable (d : Data) (e : ℕ × Bool ↪ d.I)

theorem sequence_points : Nonempty (ℕ × Bool ↪ d.I) :=
  (Cardinal.mk_le_aleph0.trans (Cardinal.aleph0_le_mk _))

/-- One swap per pair. -/
def swapping (n : ℕ) := d.transposition (e (n, false)) (e (n, true))

theorem swapped (n : ℕ) : d.act (d.swapping e n) (e (n, false)) = e (n, true) :=
  d.transposition_apply _ _

theorem swapping_inj : Function.Injective (d.swapping e) := by
  classical
  intro n m h
  have he : d.act (d.swapping e m) (e (n, false)) = e (n, true) := h ▸ d.swapped e n
  rw [swapping, act_transposition] at he
  have hm : swap (e (m, false)) (e (m, true)) (e (n, false)) ≠ e (n, false) :=
    fun hx ↦ (show (n, true) ≠ (n, false) by simp) (e.injective (he.symm.trans hx))
  rcases eq_or_eq_of_swap_apply_ne_self hm with h₁ | h₂
  · exact congrArg Prod.fst (e.injective h₁)
  exact congrArg Prod.fst (e.injective h₂)

theorem swapping_avoids (F : Finset d.I) :
    ∀ᶠ n in atTop, e (n, false) ∉ F ∧ e (n, true) ∉ F := by
  have ht (b) : ∀ᶠ n in atTop, e (n, b) ∉ F := by
    have hi : Function.Injective (fun n ↦ e (n, b)) :=
      fun _ _ h ↦ congrArg Prod.fst (e.injective h)
    rw [← Nat.cofinite_eq_atTop]
    exact hi.tendsto_cofinite (show (F : Set d.I)ᶜ ∈ cofinite from
      by simp)
  exact (ht false).and (ht true)

theorem sequence : HasNontrivialConvergentSequence d.Space := by
  obtain ⟨e⟩ := d.sequence_points
  refine ⟨d.swapping e, 1, d.swapping_inj e, tendsto_def.mpr fun U hu ↦ ?_⟩
  obtain ⟨F, hf⟩ := d.refine hu
  filter_upwards [d.swapping_avoids e F] with n hn
  have hm := d.swap_mem hn.1 hn.2 1
  rw [one_mul] at hm
  exact hf hm

end Data

end TopologyByExample.PointwisePerm
