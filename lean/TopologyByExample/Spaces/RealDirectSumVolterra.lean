/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Two dense Gδ sets in the direct sum of real lines

The sign of the last nonzero coordinate separates two disjoint dense Gδ sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.RealDirectSum

private noncomputable def lastIn (A : Set ℝ) : Set RealDirectSum :=
  {0}ᶜ ∩ ⋂ n : ℕ, ((range (embedN (n + 1)))ᶜ ∪ (fun x : RealDirectSum ↦ x n) ⁻¹' A)

private theorem isGδ_lastIn {A : Set ℝ} (ha : IsClosed A) : IsGδ (lastIn A) :=
  isClosed_singleton.isOpen_compl.isGδ.inter (IsGδ.iInter fun n ↦
    (isClosed_range_embedN (n + 1)).isOpen_compl.isGδ.union (ha.isGδ.preimage (continuous_eval n)))

private theorem dense_lastIn {A : Set ℝ} (ha : 0 ∈ A)
    (hs : ∀ ε : ℝ, 0 < ε → ∃ t ∈ A, t ≠ 0 ∧ |t| < ε) : Dense (lastIn A) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨x, hx⟩
  obtain ⟨ε, hp, he⟩ := exists_openBox_subset hu hx
  obtain ⟨n, hn⟩ : ∃ n, x ∈ range (embedN n) := exists_embedN x
  obtain ⟨t, ht, hne, hlt⟩ := hs (ε n) (hp n)
  let y := x + single n t
  have hy : y n = t := by
    dsimp only [y]
    rw [add_apply, single_apply, ite_eq_left rfl,
      mem_range_embedN_iff.mp hn n le_rfl, zero_add]
  refine ⟨y, he ?_, ?_, mem_iInter.mpr fun k ↦ ?_⟩
  · intro k
    dsimp only [y]
    rw [add_apply, add_sub_cancel_left, single_apply]
    split_ifs with h
    · exact h ▸ hlt
    rw [abs_zero]
    exact hp k
  · intro hz
    exact hne (hy.symm.trans (congrArg (fun z : RealDirectSum ↦ z n)
      (mem_singleton_iff.mp hz)))
  rcases lt_trichotomy k n with h | rfl | h
  · exact Or.inl fun hm ↦ hne (hy.symm.trans (mem_range_embedN_iff.mp hm n h))
  · exact Or.inr (show y k ∈ A from hy.symm ▸ ht)
  right
  change y k ∈ A
  dsimp only [y]
  rw [add_apply, mem_range_embedN_iff.mp hn k h.le, single_apply,
    ite_eq_right h.ne, add_zero]
  exact ha

/-- The countable direct sum of real lines fails even the weak Volterra property. -/
theorem not_weaklyVolterra : ¬ WeaklyVolterraSpace RealDirectSum := by
  intro hw
  have hpos : Dense (lastIn (Ici 0)) := dense_lastIn self_mem_Ici fun ε h ↦
    ⟨ε / 2, (half_pos h).le, (half_pos h).ne', by
      rw [abs_of_pos (half_pos h)]
      exact half_lt_self h⟩
  have hneg : Dense (lastIn (Iic 0)) := dense_lastIn self_mem_Iic fun ε h ↦
    ⟨-(ε / 2), neg_nonpos.mpr (half_pos h).le, neg_ne_zero.mpr (half_pos h).ne', by
      rw [abs_neg, abs_of_pos (half_pos h)]
      exact half_lt_self h⟩
  obtain ⟨x, ⟨hne, hp⟩, -, hn⟩ :=
    hw _ _ hpos (isGδ_lastIn isClosed_Ici) hneg (isGδ_lastIn isClosed_Iic)
  obtain ⟨n, hnx⟩ : ∃ n, x ∈ range (embedN n) := exists_embedN x
  apply hne
  induction n with
  | zero => exact ext fun k ↦ mem_range_embedN_iff.mp hnx k (Nat.zero_le k)
  | succ n ih =>
    apply ih
    refine mem_range_embedN_iff.mpr fun k hk ↦ ?_
    rcases hk.eq_or_lt with rfl | h
    · exact le_antisymm ((mem_iInter.mp hn _).resolve_left (not_not.mpr hnx))
        ((mem_iInter.mp hp _).resolve_left (not_not.mpr hnx))
    exact mem_range_embedN_iff.mp hnx _ h

end TopologyByExample.RealDirectSum
