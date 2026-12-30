/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.Hindman
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# An idempotent ultrafilter on finite sums of positive integers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.PlanarLipschitz

attribute [local instance] Ultrafilter.add

/-- A finite sum of positive integers is positive. -/
private theorem positive_sum {a : Stream' ℕ} (ha : ∀ i, 0 < a i)
    {n : ℕ} (hn : Hindman.FS a n) : 0 < n := by
  induction hn with
  | head a => exact ha 0
  | of_tail _ _ _ ih => exact ih fun i ↦ ha (i + 1)
  | cons _ _ _ _ => exact Nat.add_pos_left (ha 0) _

/-- An idempotent ultrafilter concentrating on the positive integers
contains every tail. -/
theorem idempotent_atTop {U : Ultrafilter ℕ} (hu : U + U = U)
    (hp : ∀ᶠ n in (U : Filter ℕ), 0 < n) : (U : Filter ℕ) ≤ atTop := by
  refine le_iInf fun k ↦ le_principal_iff.mpr ?_
  change ∀ᶠ n in (U : Filter ℕ), k ≤ n
  induction k with
  | zero => exact Eventually.of_forall fun _ ↦ Nat.zero_le _
  | succ k ih =>
    have h : ∀ᶠ n in ((U + U : Ultrafilter ℕ) : Filter ℕ), k + 1 ≤ n := by
      rw [Ultrafilter.eventually_add]
      exact ih.mono fun i hi ↦ hp.mono fun j hj ↦ Nat.add_le_add hi hj
    rwa [hu] at h

/-- For every sequence of positive integers there is a free idempotent
ultrafilter concentrating on sums of nonempty finite subsequences. -/
theorem idempotent_finite_sums {a : Stream' ℕ} (ha : ∀ i, 0 < a i) :
    ∃ U : Ultrafilter ℕ, U + U = U ∧ (U : Filter ℕ) ≤ atTop ∧
      ∀ᶠ n in (U : Filter ℕ), Hindman.FS a n := by
  obtain ⟨U, hu, hs⟩ := Hindman.exists_idempotent_ultrafilter_le_FS a
  exact ⟨U, hu, idempotent_atTop hu (hs.mono fun _ h ↦ positive_sum ha h), hs⟩

end TopologyByExample.PlanarLipschitz
