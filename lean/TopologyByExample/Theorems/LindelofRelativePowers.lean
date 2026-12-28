/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterLindelof
public import TopologyByExample.Theorems.LindelofRelative

/-!
# Lindelöf products from σ-relative compactness

Refine a countably complete filter by one relative piece
per coordinate. Every ultrafilter extending the resulting
filter converges coordinatewise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.CoverGames.SigmaRelative

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Adjoining one inverse image of a relatively compact set
forces convergence after every ultrafilter refinement. -/
theorem refine_map [SigmaRelative X] {A : Type*} (l : Filter A) [l.NeBot]
    [CountableInterFilter l] (p : A → X) :
    ∃ m : Filter A, m ≤ l ∧ m.NeBot ∧ CountableInterFilter m ∧
      ∀ u : Ultrafilter A, (u : Filter A) ≤ m → ∃ x, Tendsto p u (𝓝 x) := by
  obtain ⟨s, he, hc⟩ := SigmaRelative.out (X := X)
  obtain ⟨n, hn⟩ : ∃ n, (l ⊓ 𝓟 (p ⁻¹' s n)).NeBot := by
    by_contra! hh
    have hmem (n) : (p ⁻¹' s n)ᶜ ∈ l :=
      inf_principal_eq_bot.mp (by simpa only [neBot_iff, not_not] using hh n)
    have h := countable_iInter_mem.mpr hmem
    rw [← compl_iUnion, ← preimage_iUnion, he, preimage_univ] at h
    exact compl_notMem univ_mem h
  refine ⟨_, inf_le_left, hn, inferInstance, fun u hu ↦ ?_⟩
  have hs : p ⁻¹' s n ∈ (u : Filter A) := le_principal_iff.mp (hu.trans inf_le_right)
  exact RelativePiece.exists_limit (hc n) (u.map p) hs

/-- A σ-relatively compact factor preserves Lindelöfness. -/
theorem prod_lindelof [SigmaRelative X] [LindelofSpace Y] : LindelofSpace (X × Y) := by
  apply lindelof_prod_of_refinement
  intro l _ _
  exact refine_map l Prod.fst

/-- σ-relatively compact spaces are productively Lindelöf. -/
theorem productive [SigmaRelative X] : ProductivelyLindelof X :=
  fun _ _ _ ↦ prod_lindelof

/-- Countable products of σ-relatively compact factors are Lindelöf. -/
theorem pi_nat {B : ℕ → Type*} [∀ n, TopologicalSpace (B n)] [∀ n, SigmaRelative (B n)] :
    LindelofSpace (∀ n, B n) := by
  apply lindelof_pi_nat_of_refinement
  intro n l _ _
  exact refine_map l (fun x ↦ x n)

/-- σ-relatively compact spaces are powerfully Lindelöf. -/
theorem powerful [SigmaRelative X] : PowerfullyLindelof X :=
  pi_nat (B := fun _ ↦ X)

end TopologyByExample.CoverGames.SigmaRelative
