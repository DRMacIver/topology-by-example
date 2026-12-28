/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointClosure

/-!
# Orthogonal sets and convergence in one-point spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

/-- Membership in the ideal orthogonal to the given one. -/
def Orthogonal (B : Set D) : Prop := ∀ A, I.Small A → (B ∩ A).Finite

/-- Every infinite subset admits an infinite small subset. -/
def Tall : Prop := ∀ B : Set D, B.Infinite → ∃ A ⊆ B, A.Infinite ∧ I.Small A

/-- Convergence forces an infinite orthogonal range. -/
theorem orthogonal_range {x : ℕ → D} (h : Tendsto (I.point ∘ x) atTop (𝓝 I.star)) :
    (range x).Infinite ∧ I.Orthogonal (range x) := by
  have he := I.converges.mp h
  have ht (A) (ha : I.Small A) : (range x ∩ A).Finite := by
    obtain ⟨m, hm⟩ := eventually_atTop.mp (he A ha)
    apply ((finite_Iio m).image x).subset
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, mem_Iio.mpr (lt_of_not_ge fun h ↦ hm j h hj), rfl⟩
  refine ⟨fun hf ↦ ?_, ht⟩
  have hfin := (eventually_all_finite hf).mpr fun a _ ↦ he _ (I.single a)
  obtain ⟨n, hn⟩ := hfin.exists
  exact hn _ (mem_range_self n) rfl

theorem tendsto_iff {x : ℕ → D} (hx : Injective x) :
    Tendsto (I.point ∘ x) atTop (𝓝 I.star) ↔ I.Orthogonal (range x) := by
  refine ⟨fun h ↦ (I.orthogonal_range h).2, fun h ↦ I.converges.mpr fun A ha ↦ ?_⟩
  have hf := ((h A ha).preimage hx.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at hf
  exact hf.mono fun n hn hm ↦ hn ⟨mem_range_self n, hm⟩

theorem tall_iff : I.Tall ↔ ∀ B, I.Orthogonal B → B.Finite := by
  refine ⟨fun h B hb ↦ by_contra fun hn ↦ ?_, fun h B hb ↦ ?_⟩
  · obtain ⟨A, hs, hi, ha⟩ := h B hn
    exact hi ((hb A ha).subset (subset_inter hs Subset.rfl))
  by_contra hn
  exact hb (h B fun A ha ↦ by_contra fun h' ↦
    hn ⟨_, inter_subset_left, h', I.mono inter_subset_right ha⟩)

end System

end TopologyByExample.IdealPoint
