/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Kernel
public import TopologyByExample.Theorems.MinimalPowers.Product

/-!
# A closed copy of the universal solenoid missing the countable power

Each rational appears at some stage. If a rescaled diagonal point belongs to the power,
its character vanishes at that rational and hence at all rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {I : Type} (u : Ultrafilter I)

open OpenProblems.Solutions.TbeOp0898

/-- Evaluate after rational rescaling in each row. -/
def diagonal (I : Type) (q : ℕ → ℚ) : solenoid →* (ℕ → I → solenoid) where
  toFun z n _ := ⟨fun a ↦ z.val (q n * a), fun a b ↦ by
    dsimp only
    rw [mul_add]
    exact z.property _ _⟩
  map_one' := rfl
  map_mul' _ _ := rfl

theorem continuous_diagonal (I : Type) (q : ℕ → ℚ) : Continuous (diagonal I q) :=
  continuous_pi fun n ↦ continuous_pi fun _ ↦ Continuous.subtype_mk
    (continuous_pi fun a ↦ (atRat (q n * a)).continuous) _

theorem not_essential_kernel_power : ¬Essential (power (kernel u) ℕ) := by
  intro h
  obtain ⟨q, hq⟩ := exists_surjective_nat ℚ
  let f := diagonal I q
  have hclosed : IsClosed (f.range : Set (ℕ → I → solenoid)) :=
    (isCompact_range (continuous_diagonal I q)).isClosed
  have hh (z : solenoid) (n : ℕ) (i : I) : atRat 1 (f z n i) = atRat (q n) z := by
    change z.val (q n * 1) = z.val (q n)
    rw [mul_one]
  have hne : f.range ≠ ⊥ := by
    obtain ⟨z, hz⟩ := solenoid_nontrivial
    obtain ⟨i, _⟩ := u.nonempty_of_mem (show univ ∈ u from univ_mem)
    obtain ⟨n, hn⟩ := hq 1
    apply Subgroup.ne_bot_iff_exists_ne_one.mpr
    refine ⟨⟨f z, z, rfl⟩, fun he ↦ hz ?_⟩
    have h' : f z = 1 := congrArg Subtype.val he
    rw [← hn, ← hh _ _ i, h']
    exact map_one _
  obtain ⟨_, ⟨z, rfl⟩, hmem, hz⟩ := h _ inferInstance hclosed hne
  have : z = 1 := by
    apply solenoid_ext
    intro a
    obtain ⟨n, rfl⟩ := hq a
    obtain ⟨i, hi⟩ := ((in_kernel _).mp ((in_power.mp hmem) n)).exists
    rw [← hh z _ i, hi, map_one]
  exact hz (this ▸ f.map_one)

end TopologyByExample.MinimalPowers
