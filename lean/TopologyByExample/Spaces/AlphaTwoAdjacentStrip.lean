/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactPairs

/-!
# Choosing enough pairs to capture all rows

For consecutive selected columns k < j retain the part of column j through
row k. This contains the triangle and meets every fixed row infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F)

/-- All selected pairs through the height of the preceding column. -/
def strip (b : ℕ → ℕ) : Set D := {p | ∃ n, p.1 ≤ b n ∧ p.2 = b (n + 1)}

/-- The cofinite filter restricted to these pairs. -/
def strips (b : ℕ → ℕ) : Filter D := cofinite ⊓ 𝓟 (strip b)

variable {b : ℕ → ℕ}

theorem triangle_subset_strip (hb : StrictMono b) : pairs (range b) ⊆ strip b := by
  rintro ⟨_, _⟩ ⟨⟨i, rfl⟩, ⟨j, rfl⟩, hij⟩
  have h : i < j := hb.lt_iff_lt.mp hij
  cases j with
  | zero => exact (Nat.not_lt_zero _ h).elim
  | succ j => exact ⟨j, hb.monotone (Nat.le_of_lt_succ h), rfl⟩

theorem corners_le_strips (hb : StrictMono b) : corners (range b) ≤ strips b :=
  inf_le_inf_left _ (principal_mono.mpr (triangle_subset_strip hb))

theorem strip_row (hb : StrictMono b) (i : ℕ) :
    Tendsto (fun n ↦ (i, b (n + 1))) atTop (strips b) := by
  have hi : Injective (fun n ↦ (i, b (n + 1))) :=
    fun _ _ h ↦ Nat.succ.inj (hb.injective (Prod.mk.inj h).2)
  refine tendsto_inf.mpr ⟨by rw [← Nat.cofinite_eq_atTop]; exact hi.tendsto_cofinite,
    tendsto_principal.mpr ?_⟩
  filter_upwards [hb.tendsto_atTop.eventually (eventually_ge_atTop i)] with n hn
  exact ⟨n, hn, rfl⟩

variable {X : Type} [TopologicalSpace X] {z : X} {a : D → X}

theorem tendsto_strip {U : ℕ → Set X} (hu : (𝓝 z).HasAntitoneBasis U)
    (ha : ∀ n, ∀ i ≤ b n, a (i, b (n + 1)) ∈ U n) :
    Tendsto a (strips b) (𝓝 z) := by
  intro V hv
  obtain ⟨k, hk⟩ := hu.mem_iff.mp hv
  let E := ⋃ n ∈ Iio k, Iic (b n) ×ˢ ({b (n + 1)} : Set ℕ)
  have he : E.Finite := (finite_Iio k).biUnion fun n _ ↦
    (finite_Iic _).prod (finite_singleton _)
  apply mem_inf_principal.mpr
  filter_upwards [he.compl_mem_cofinite] with p hp
  rintro ⟨n, hi, hj⟩
  have hkn : k ≤ n := le_of_not_gt fun hn ↦ hp (mem_biUnion hn ⟨hi, hj⟩)
  change a p ∈ V
  have heq : p = (p.1, b (n + 1)) := Prod.ext rfl hj
  exact hk (hu.antitone hkn (heq.symm ▸ ha n p.1 hi))

end TopologyByExample.Alpha.CompactRamsey
