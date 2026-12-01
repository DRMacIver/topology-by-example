/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinClosedSequence
public import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Finite strata and coordinate bounds in Rudin's space

The stratum with index `n` has its first `n` coordinates equal to their top
endpoints, and its remaining coordinates strictly below those endpoints. These
are Rudin's sets `C_(n+1)`, with the positive-integer indexing shifted to naturals.
The tail coordinates need not have the same cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The first `n` coordinates are at their top endpoints, and all later ones are below them. -/
def stratum (n : ℕ) : Set Space :=
  {x | (∀ k < n, x.coord k = top k) ∧ (∀ k, n ≤ k → x.coord k < top k)}

/-- Coordinatewise strict inequality on a tail. -/
def TailLT (n : ℕ) (x y : Ambient) : Prop := ∀ k, n ≤ k → x k < y k

/-- A small enough family of ordinal bounds on a tail admits a simultaneous
strict upper bound in the corresponding stratum. -/
theorem exists_stratum_above {n : ℕ} (hn : 1 ≤ n) {ι : Type}
    (hι : Cardinal.mk ι < Cardinal.aleph (n + 1))
    (a : ι → ℕ → Ordinal.{0})
    (ha : ∀ i k, n ≤ k → a i k < Ordinal.omega (k + 1)) :
    ∃ x ∈ stratum n, ∀ i k, n ≤ k → a i k < ordinal (x.coord k) := by
  classical
  let b : ℕ → Ordinal := fun k ↦ (⨆ i, a i k) + ω₁
  have hb : ∀ k, n ≤ k → b k < Ordinal.omega (k + 1) := by
    intro k hk
    apply Ordinal.isPrincipal_add_omega
    · apply Ordinal.iSup_lt_of_lt_cof
      · rw [Cardinal.cof_omega_add_one]
        exact hι.trans_le (Cardinal.aleph.monotone (by exact_mod_cast Nat.add_le_add_right hk 1))
      · exact fun i ↦ ha i k hk
    · apply Ordinal.omega_strictMono
      exact_mod_cast (show 1 < k + 1 by omega)
  let f : Ambient := fun k ↦ if hk : k < n then top k
    else coordinate k (b k) ((hb k (Nat.le_of_not_gt hk)).le)
  have hfearly : ∀ k, k < n → f k = top k := by
    intro k hk
    simp only [f, dite_eq_left hk]
  have hflate : ∀ k, n ≤ k → ordinal (f k) = b k := by
    intro k hk
    simp only [f, dite_eq_right (Nat.not_lt.2 hk), ordinal_coordinate]
  have hfc : ∀ k, n ≤ k → (ordinal (f k)).cof = Cardinal.aleph 1 := by
    intro k hk
    rw [hflate k hk]
    dsimp only [b]
    rw [Ordinal.cof_add _ (Ordinal.omega_pos _).ne', Cardinal.cof_omega_one]
  have hpoint : ∃ i : ℕ, ∀ k, ℵ₀ < (ordinal (f k)).cof ∧
      (ordinal (f k)).cof < Cardinal.aleph i := by
    refine ⟨n + 2, fun k ↦ ?_⟩
    by_cases hk : k < n
    · rw [hfearly k hk, cof_top]
      exact ⟨Cardinal.aleph0_lt_aleph.2 (by positivity),
        Cardinal.aleph.strictMono (by exact_mod_cast (show k + 1 < n + 2 by omega))⟩
    · rw [hfc k (Nat.le_of_not_gt hk)]
      exact ⟨Cardinal.aleph0_lt_aleph_one,
        Cardinal.aleph.strictMono (by exact_mod_cast (show 1 < n + 2 by omega))⟩
  refine ⟨⟨f, hpoint⟩, ⟨hfearly, ?_⟩, ?_⟩
  · intro k hk
    apply ordinal_lt_ordinal.1
    simpa only [hflate k hk, top, ordinal_coordinate] using hb k hk
  · intro i k hk
    change a i k < ordinal (f k)
    rw [hflate k hk]
    exact (Ordinal.le_iSup (fun i ↦ a i k) i).trans_lt
      (lt_add_of_pos_right _ (Ordinal.omega_pos _))

/-- Every positive-index stratum is nonempty. -/
theorem stratum_nonempty {n : ℕ} (hn : 1 ≤ n) : (stratum n).Nonempty := by
  obtain ⟨x, hx, -⟩ := exists_stratum_above hn
    (ι := PEmpty) (by simpa using Cardinal.aleph_pos (n + 1))
    (fun i ↦ PEmpty.elim i) (fun i ↦ PEmpty.elim i)
  exact ⟨x, hx⟩

/-- The next stratum is contained in the preceding closed tail. -/
theorem stratum_succ_subset_closedTail (n : ℕ) : stratum (n + 1) ⊆ closedTail n := by
  intro x hx
  exact ⟨n, le_rfl, hx.1 n (Nat.lt_succ_self n)⟩

end TopologyByExample.RudinDowker
