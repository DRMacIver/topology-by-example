/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Combinatorics.Hindman
public import Mathlib.Data.ZMod.Basic

/-!
# Free idempotent ultrafilters on the integers

The Ellis–Numakura argument behind Hindman's theorem gives an idempotent ultrafilter on `ℤ`
containing the finite sums of the constant sequence `1`. Such an ultrafilter is free, since all
those sums are positive. An idempotent ultrafilter on `ℤ` contains every subgroup `nℤ` with
`n ≠ 0`: its image in `ℤ/n` is an idempotent ultrafilter on a finite group, hence the point mass
at `0`.

## Main results

* `exists_free_idempotent_ultrafilter_int`: there is a free idempotent ultrafilter on `ℤ`.
* `eventually_intCast_zmod_eq_zero_of_add_self`: an idempotent ultrafilter on `ℤ` contains `nℤ`
  for every `n ≠ 0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter

namespace TopologyByExample

attribute [local instance] Ultrafilter.add Ultrafilter.addSemigroup

/-- A finite sum of a sequence of positive integers is positive. -/
private theorem pos_of_FS {a : Stream' ℤ} (ha : ∀ n, 0 < a.get n) {m : ℤ}
    (hm : Hindman.FS a m) : 0 < m := by
  induction hm with
  | head a => exact ha 0
  | of_tail a m _ ih => exact ih fun n ↦ ha (n + 1)
  | cons a m _ ih => exact add_pos (ha 0) (ih fun n ↦ ha (n + 1))

/-- There is a free idempotent ultrafilter on `ℤ`. -/
theorem exists_free_idempotent_ultrafilter_int :
    ∃ p : Ultrafilter ℤ, p + p = p ∧ ∀ k : ℤ, ∀ᶠ x in (p : Filter ℤ), x ≠ k := by
  obtain ⟨U, hU, hFS⟩ := Hindman.exists_idempotent_ultrafilter_le_FS (Stream'.const (1 : ℤ))
  refine ⟨U, hU, fun k ↦ ?_⟩
  by_contra h
  have hk : ∀ᶠ x in (U : Filter ℤ), x = k := by
    simpa using Ultrafilter.eventually_not.2 h
  have h2 : ∀ᶠ x in (U : Filter ℤ), ∀ᶠ y in (U : Filter ℤ), x + y = k :=
    (Ultrafilter.eventually_add U U fun m ↦ m = k).1 (by rw [hU]; exact hk)
  obtain ⟨x, hx, hxk, hFSx⟩ := (h2.and (hk.and hFS)).exists
  obtain ⟨y, hy, hyk⟩ := (hx.and hk).exists
  have := pos_of_FS (fun _ ↦ one_pos) hFSx
  omega

/-- An idempotent ultrafilter on `ℤ` contains every subgroup `nℤ` with `n ≠ 0`: its image in
`ℤ/n` is an idempotent ultrafilter on a finite group, hence the point mass at `0`. -/
theorem eventually_intCast_zmod_eq_zero_of_add_self {U : Ultrafilter ℤ} (hU : U + U = U)
    (n : ℕ) [NeZero n] : ∀ᶠ x in (U : Filter ℤ), ((x : ℤ) : ZMod n) = 0 := by
  obtain ⟨r, hr⟩ := (U.map ((↑) : ℤ → ZMod n)).eq_pure_of_finite
  have h : ∀ᶠ x in (U : Filter ℤ), ((x : ℤ) : ZMod n) = r := by
    have : {r} ∈ U.map ((↑) : ℤ → ZMod n) := by
      rw [hr]
      exact Ultrafilter.mem_pure.2 rfl
    exact Ultrafilter.mem_map.1 this
  have hidem : ∀ᶠ x in (U : Filter ℤ), ∀ᶠ y in (U : Filter ℤ), ((x + y : ℤ) : ZMod n) = r :=
    (Ultrafilter.eventually_add U U _).1 (by rw [hU]; exact h)
  filter_upwards [hidem] with x hx
  obtain ⟨y, hxy, hy⟩ := (hx.and h).exists
  push_cast at hxy
  rw [hy] at hxy
  simpa using hxy

end TopologyByExample
