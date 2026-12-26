/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A finite partition by normalized local weights

For each of the N places record one of three tags and the interval of
length 1 / (10(N+1)) containing a normalized local weight in [0,3].
An infinite class with constant code contains two points of widely
separated heights as soon as bounded height implies finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.UnitEquation

private noncomputable def slot (N : ℕ) (u : ℝ) (hu : u ≤ 3) :
    Fin (30 * (N + 1) + 1) := by
  refine ⟨⌊u * (10 * ((N : ℝ) + 1))⌋₊, (Nat.floor_lt' (by positivity)).mpr ?_⟩
  push_cast
  linarith only [mul_le_mul_of_nonneg_right hu
    (show (0 : ℝ) ≤ 10 * ((N : ℝ) + 1) by positivity)]

private theorem same_slot {N : ℕ} {u v : ℝ} {hu : u ≤ 3} {hv : v ≤ 3} (hv' : 0 ≤ v)
    (h : slot N u hu = slot N v hv) :
    u ≤ v + 1 / (10 * ((N : ℝ) + 1)) := by
  let k : ℝ := 10 * ((N : ℝ) + 1)
  have hk : 0 < k := by unfold k; positivity
  have he : ⌊u * k⌋₊ = ⌊v * k⌋₊ := congrArg Fin.val h
  have ht := Nat.lt_floor_add_one (u * k)
  rw [he] at ht
  have h' : u - v ≤ 1 / k :=
    (le_div_iff₀ hk).mpr (by linarith only [ht, Nat.floor_le (mul_nonneg hv' hk.le)])
  exact sub_le_iff_le_add'.mp h'

/-- Two points of widely separated heights with common tags and close
normalized weights at each place. -/
public theorem exists_separated_pair {α : Type*} {S : Set α} {N : ℕ}
    (hs : S.Infinite) (H : α → ℝ) (t : α → Fin N → Fin 3) (w : α → Fin N → ℝ)
    (hf : ∀ B : ℝ, {x ∈ S | H x ≤ B}.Finite)
    (hw : ∀ x ∈ S, ∀ i, 0 ≤ w x i / H x ∧ w x i / H x ≤ 3) :
    ∃ x ∈ S, ∃ y ∈ S, 100 * ((N : ℝ) + 1) < H x ∧ 100 * H x < H y ∧
      (∀ i, t x i = t y i) ∧ ∀ i, w x i / H x ≤ w y i / H y + 1 / (10 * ((N : ℝ) + 1)) := by
  let code (x : S) (i : Fin N) :=
    (t x i, slot N (w x i / H x) (hw _ x.property i).2)
  have : Infinite S := Set.infinite_coe_iff.mpr hs
  obtain ⟨c, hc⟩ := Finite.exists_infinite_fiber code
  have large (B : ℝ) : ∃ x : S, code x = c ∧ B < H x := by
    have hpre := (hf B).preimage (f := (Subtype.val : S → α)) Subtype.val_injective.injOn
    obtain ⟨x, hx, hgt⟩ := (Set.infinite_coe_iff.mp hc).exists_notMem_finite hpre
    exact ⟨x, hx, lt_of_not_ge fun h ↦ hgt ⟨x.property, h⟩⟩
  obtain ⟨x, hx, hX⟩ := large (100 * ((N : ℝ) + 1))
  obtain ⟨y, hy, hY⟩ := large (100 * H x)
  have he (i : Fin N) := Prod.mk.inj (congrFun (hx.trans hy.symm) i)
  exact ⟨x, x.property, y, y.property, hX, hY, fun i ↦ (he i).1,
    fun i ↦ same_slot (hw _ y.property i).1 (he i).2⟩

end TopologyByExample.UnitEquation
