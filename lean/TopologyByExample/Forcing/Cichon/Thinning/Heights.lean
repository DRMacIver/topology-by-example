/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Jump

/-!
# Choosing the auxiliary cardinals

The smaller the family of bounds that each stage needs to retain, the
less arithmetic we need at the auxiliary cardinals. Here only powers
up to the preceding threshold enter the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Cardinal Order

namespace TopologyByExample.Forcing.Thinning

/-- Under GCH the successor of an infinite cardinal is closed under smaller powers. -/
theorem GCH.succ_power (gch : GCH.{u}) {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    (succ κ) ^< (succ κ) ≤ succ κ := by
  rw [powerlt_succ (isRegular_succ hκ).ne_zero, ← gch κ hκ, ← Cardinal.power_mul,
    mul_eq_self hκ]

private noncomputable def tower (κ : Cardinal.{u}) : ℕ → Cardinal.{u}
  | 0 => κ
  | n + 1 => jump (tower κ n)

private theorem tower_strict (κ : Cardinal.{u}) : StrictMono (tower κ) := by
  apply strictMono_nat_of_lt_succ
  intro n
  exact jump_gt (tower κ n)

variable {n : ℕ}

/-- All entries can take the same regular value closed under countable powers. -/
def Targets.constant (κ : Cardinal.{u}) (hκ : κ.IsRegular) (hu : ℵ₀ < κ) (hp : κ ^ ℵ₀ ≤ κ) :
    Targets.{u} n where
  b _ := κ
  d _ := κ
  c := κ
  uncountable _ := hu
  le _ := le_rfl
  le_c _ := le_rfl
  b_mono _ _ _ := le_rfl
  d_anti _ _ _ := le_rfl
  b_regular _ := hκ
  d_regular _ := hκ
  c_power := hp.antisymm (self_le_power _ one_lt_aleph0.le)
  c_uncountable := hu

/-- Choose heights above an arbitrary bound. Only powers of the preceding
cardinals have to fit, as in Remark 3.5 of Goldstern, Kellner, Mejía and
Shelah. Taking large enough jumps achieves this without assuming GCH. -/
theorem exists_heights_above (p : Targets.{u} n) (κ : Cardinal.{u}) :
    ∃ h : Heights p, (∀ i, κ < h.lo i) ∧ κ < h.top := by
  let ρ := max p.c κ
  have hp : p.c ≤ ρ := le_max_left _ _
  have hκ : κ ≤ ρ := le_max_right _ _
  have hω (k : ℕ) : ℵ₀ ≤ tower ρ k :=
    (p.c_uncountable.le.trans hp).trans ((tower_strict ρ).monotone (Nat.zero_le k))
  have hlt (k : ℕ) : ρ < tower ρ (k + 1) :=
    tower_strict ρ (Nat.succ_pos k)
  let h : Heights p :=
    { lo := fun i ↦ tower ρ (2 * i.val + 1)
      hi := fun i ↦ tower ρ (2 * i.val + 2)
      top := tower ρ (2 * n + 2)
      above := fun _ ↦ hp.trans_lt (hlt _)
      lt := fun _ ↦ tower_strict ρ (Nat.lt_succ_self _)
      gap := fun i j hij ↦ tower_strict ρ (by omega)
      below := fun i ↦ tower_strict ρ (by omega)
      lo_regular := fun i ↦ jump_regular (hω (2 * i.val))
      hi_regular := fun i ↦ jump_regular (hω (2 * i.val + 1))
      top_regular := jump_regular (hω (2 * n + 1))
      lo_power := fun i ↦ jump_power_le (hω (2 * i.val)) (hω _)
      hi_power := fun i ↦ jump_power_le (hω (2 * i.val + 1)) (hω _)
      lo_below := fun i j hj ↦ jump_powerlt (hω (2 * i.val))
        ((tower_strict ρ).monotone (by omega))
      hi_below := fun i j hj ↦ jump_powerlt (hω (2 * i.val + 1))
        ((tower_strict ρ).monotone (by omega)) }
  exact ⟨h, fun i ↦ hκ.trans_lt (hlt (2 * i.val)), hκ.trans_lt (hlt (2 * n + 1))⟩

/-- Every admissible tuple admits auxiliary heights. -/
theorem exists_heights (p : Targets.{u} n) : Nonempty (Heights p) := by
  obtain ⟨h, -⟩ := exists_heights_above p p.c
  exact ⟨h⟩

end TopologyByExample.Forcing.Thinning
