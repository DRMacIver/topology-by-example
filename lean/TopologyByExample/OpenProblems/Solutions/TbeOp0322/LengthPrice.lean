/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.LengthBasic

/-!
# Escape time from a compact neighborhood

For a symmetric compact neighborhood containing no nontrivial subgroup, the first
finitely many powers test membership in any prescribed identity neighborhood.
We price a letter by the reciprocal of its escape time, taking infima to allow
an infinite escape time at the identity. See Tao, *Hilbert's Fifth Problem and
Related Topics*, §1.5, for the escape argument.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

namespace NssLength

variable {G : Type} [Group G] {U : Set G}

/-- The possible reciprocal bounds for a letter. -/
def offers (U : Set G) (x : G) : Set ℝ :=
  {r | ∃ n : ℕ, (∀ j ≤ n, x ^ j ∈ U) ∧ 1 / ((n : ℝ) + 1) = r}

/-- Infimum of the prices offered for powers remaining in the neighborhood. -/
noncomputable def price (U : Set G) (x : G) :=
  sInf (offers U x)

private theorem offers_nonempty (hU : 1 ∈ U) (x : G) : (offers U x).Nonempty :=
  ⟨_, 0, by simpa, rfl⟩

private theorem offers_nonneg (U : Set G) (x : G) : 0 ∈ lowerBounds (offers U x) := by
  rintro _ ⟨n, _, rfl⟩
  positivity

/-- All prices are nonnegative. -/
theorem nonneg (hU : 1 ∈ U) (x : G) : 0 ≤ price U x :=
  le_csInf (offers_nonempty hU x) (fun _ ha ↦ offers_nonneg U x ha)

/-- Symmetric neighborhoods give symmetric prices. -/
theorem inv (hs : U⁻¹ = U) (x : G) : price U x⁻¹ = price U x := by
  have he (y : G) : y⁻¹ ∈ U ↔ y ∈ U := by rw [← Set.mem_inv, hs]
  simp only [price, offers, inv_pow, he]

/-- Any initial segment of powers inside the neighborhood bounds the price. -/
theorem le (x : G) (n : ℕ) (h : ∀ j ≤ n, x ^ j ∈ U) :
    price U x ≤ 1 / ((n : ℝ) + 1) :=
  csInf_le (show BddBelow (offers U x) from ⟨0, offers_nonneg U x⟩) ⟨n, h, rfl⟩

/-- A power of total cost strictly below one has not escaped. -/
theorem pow_mem (hU : 1 ∈ U) (x : G) (j : ℕ) (h : j * price U x < 1) :
    x ^ j ∈ U := by
  by_cases hj : j = 0
  · simpa [hj]
  have hp : 0 < (j : ℝ) := by positivity
  obtain ⟨_, ⟨n, hn, rfl⟩, ht⟩ := exists_lt_of_csInf_lt (offers_nonempty hU x)
    ((lt_div_iff₀' hp).mpr h)
  have he := (one_div_lt_one_div (show 0 < (n : ℝ) + 1 by positivity) hp).mp ht
  have : j < n + 1 := by exact_mod_cast he
  exact hn j (Nat.le_of_lt_succ this)

variable [TopologicalSpace G] [IsTopologicalGroup G]

/-- Symmetric compact neighborhoods with any prescribed power small. -/
theorem exists_compact_power_subset [T2Space G] [LocallyCompactSpace G] (n : ℕ) (hU : U ∈ 𝓝 1) :
    ∃ V ∈ 𝓝 (1 : G), IsCompact V ∧ V⁻¹ = V ∧ V ^ n ⊆ U := by
  have hs (n : ℕ) {A : Set G} (ha : A ∈ 𝓝 1) : ∃ B ∈ 𝓝 (1 : G), B ^ n ⊆ A := by
    induction n generalizing A with
    | zero =>
      refine ⟨univ, univ_mem, ?_⟩
      simpa using (singleton_subset_iff.mpr (mem_of_mem_nhds ha))
    | succ n ih =>
      obtain ⟨D, ho, hd, hl⟩ := exists_open_nhds_one_mul_subset ha
      obtain ⟨B, hb, he⟩ := ih (ho.mem_nhds hd)
      refine ⟨B ∩ D, inter_mem hb (ho.mem_nhds hd), ?_⟩
      rw [pow_succ]
      exact (Set.mul_subset_mul ((Set.pow_subset_pow_left inter_subset_left).trans he)
        inter_subset_right).trans hl
  obtain ⟨B, hb, he⟩ := hs n hU
  obtain ⟨K, hk, hi, hkb⟩ :=
    exists_compact_subset isOpen_interior (mem_interior_iff_mem_nhds.mpr hb)
  have hn := mem_interior_iff_mem_nhds.mp hi
  refine ⟨K ∩ K⁻¹, inter_mem hn (inv_mem_nhds_one G hn), hk.inter_right hk.inv.isClosed,
    ?_, (Set.pow_subset_pow_left (inter_subset_left.trans
      (hkb.trans interior_subset))).trans he⟩
  ext x
  simp [Set.mem_inv, and_comm]

/-- A finite power test for each neighborhood of the identity. -/
def Detect (U : Set G) : Prop :=
  ∀ V ∈ 𝓝 (1 : G), ∃ n : ℕ, 0 < n ∧ ∀ x : G, (∀ j ≤ n, x ^ j ∈ U) → x ∈ V

/-- In an NSS group one symmetric compact neighborhood suffices for all tests. -/
theorem exists_detect [T2Space G] [LocallyCompactSpace G]
    (h : RecentProgress3Part1.IsNssGroup G) : ∃ U ∈ 𝓝 (1 : G), U⁻¹ = U ∧ Detect U := by
  obtain ⟨W, ho, hw, hW⟩ := h
  obtain ⟨U, hu, hc, hs, huW⟩ := exists_compact_power_subset 1 (ho.mem_nhds hw)
  rw [pow_one] at huW
  refine ⟨U, hu, hs, fun V hv ↦ ?_⟩
  by_contra! he
  let A (n : ℕ) := {x : G | x ^ n ∈ U}
  have hA (n) : IsClosed (A n) := hc.isClosed.preimage (continuous_id.pow n)
  obtain ⟨x, ⟨_, hx⟩, ha⟩ := (hc.diff isOpen_interior).inter_iInter_nonempty
      (s := U \ interior V) A hA (by
        intro t
        obtain ⟨x, hp, hx⟩ := he (t.sup id + 1) (Nat.succ_pos _)
        refine ⟨x, ⟨by simpa using hp 1 (by omega), fun h ↦ hx (interior_subset h)⟩, ?_⟩
        exact mem_iInter₂.mpr fun i hi ↦ hp i ((Finset.le_sup (f := id) hi).trans
          (Nat.le_succ _)))
  have hpow (j : ℕ) : x ^ j ∈ U := mem_iInter.mp ha j
  have hsub : (Subgroup.zpowers x : Set G) ⊆ W := by
    intro y hy
    obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    apply huW
    cases j with
    | ofNat n =>
      change x ^ (n : ℤ) ∈ U
      rw [zpow_natCast]
      exact hpow n
    | negSucc n =>
      rw [zpow_negSucc, ← Set.mem_inv, hs]
      exact hpow _
  have heq : x = 1 := by
    have hm : x ∈ (Subgroup.zpowers x : Set G) := Subgroup.mem_zpowers x
    rwa [hW _ hsub, Set.mem_singleton_iff] at hm
  exact hx (heq.symm ▸ mem_interior_iff_mem_nhds.mpr hv)

end NssLength

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
