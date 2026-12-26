/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Size

/-!
# Regular cardinals closed under the preceding powers

For any infinite cardinal ρ take the successor of its power set cardinal.
A ρ-sequence of elements of that successor is bounded. Below any given
bound there are at most 2^ρ such sequences. In particular, arbitrarily
long finite chains with the desired closure are available in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal Order Set

namespace TopologyByExample.Forcing.Thinning

variable {κ ρ : Cardinal.{u}}

/-- Taking this step leaves a gap for all powers up to the old cardinal. -/
def jump (ρ : Cardinal.{u}) : Cardinal.{u} := succ (2 ^ ρ)

theorem jump_gt (ρ : Cardinal.{u}) : ρ < jump ρ :=
  (cantor ρ).trans (lt_succ _)

theorem jump_regular (hρ : ℵ₀ ≤ ρ) : (jump ρ).IsRegular :=
  isRegular_succ (hρ.trans (cantor ρ).le)

theorem initial_lt (i : κ.ord.ToType) : #(Iio i) < κ := by
  simpa only [mk_ord_toType] using mk_Iio_lt i (by simp)

/-- Powers below a successor can be bounded by counting sequences in each
proper initial segment. -/
theorem succ_power_bound (hρ : ℵ₀ ≤ ρ) (hκ : κ ≤ ρ) (hp : ρ ^ κ ≤ ρ) :
    succ ρ ^ κ ≤ succ ρ := by
  let δ := succ ρ
  let A (i : δ.ord.ToType) :=
    range (fun f : κ.ord.ToType → Iio i => fun k => (f k).val)
  have hA (i : δ.ord.ToType) : #(A i) ≤ δ := by
    refine mk_range_le.trans ?_
    rw [← Cardinal.power_def, mk_ord_toType]
    have hi : #(Iio i) ≤ ρ := le_of_lt_succ (initial_lt i)
    exact (power_le_power_right hi).trans (hp.trans (le_succ _))
  have hs : Set.univ ⊆ ⋃ i, A i := by
    intro f _
    obtain ⟨i, hi⟩ := Size.upper (isRegular_succ hρ)
      ((mk_ord_toType κ).trans_lt (hκ.trans_lt (lt_succ _))) f
    exact mem_iUnion.mpr ⟨i, fun k => ⟨f k, hi k⟩, rfl⟩
  have h := (mk_le_mk_of_subset hs).trans
    (Size.indexed (isRegular_succ hρ).aleph0_le (mk_ord_toType δ).le hA)
  rwa [mk_univ, ← Cardinal.power_def, mk_ord_toType, mk_ord_toType] at h

/-- A power at most the previous size leaves the new cardinal unchanged. -/
theorem jump_power (hρ : ℵ₀ ≤ ρ) : jump ρ ^ ρ ≤ jump ρ :=
  succ_power_bound (hρ.trans (cantor ρ).le) (cantor ρ).le
    (by rw [← Cardinal.power_mul, mul_eq_self hρ])

theorem jump_power_le (hρ : ℵ₀ ≤ ρ) (h : κ ≤ ρ) : jump ρ ^ κ ≤ jump ρ :=
  (power_le_power_left (jump_regular hρ).ne_zero h).trans (jump_power hρ)

theorem jump_powerlt (hρ : ℵ₀ ≤ ρ) (h : κ ≤ ρ) : jump ρ ^< κ ≤ jump ρ :=
  powerlt_le.mpr fun _ hx => jump_power_le hρ (hx.le.trans h)

end TopologyByExample.Forcing.Thinning
