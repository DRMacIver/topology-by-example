/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanThinning.Spec

/-!
# Choosing the auxiliary cardinals

An arbitrarily high finite string of successor cardinals supplies all the
parameters needed by the thinning argument under GCH. The separation of
`Heights` from its existence proof lets one choose the large construction
after the heights have been fixed.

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
  | n + 1 => succ (tower κ n)

private theorem tower_strict (κ : Cardinal.{u}) : StrictMono (tower κ) := by
  apply strictMono_nat_of_lt_succ
  intro n
  exact lt_succ (tower κ n)

variable {n : ℕ}

/-- A regular predecessor for each cardinal at which a preparatory escape
sequence is needed. This suffices for the successor hypotheses of Theorem 2.4
of Goldstern, Kellner, Mejía and Shelah. -/
def Successors {p : Targets.{u} n} (h : Heights p) : Prop :=
  (∀ i, ∃ κ : Cardinal.{u}, κ.IsRegular ∧ h.hi i = succ κ) ∧
    (∃ κ : Cardinal.{u}, κ.IsRegular ∧ h.top = succ κ)

/-- The heights can be chosen above any specified cardinal. -/
theorem exists_heights_above (p : Targets.{u} n) (gch : GCH.{u}) (κ : Cardinal.{u}) :
    ∃ h : Heights p, Successors h ∧ (∀ i, κ < h.lo i) ∧ κ < h.top := by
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
      lo_regular := fun i ↦ isRegular_succ (hω (2 * i.val))
      hi_regular := fun i ↦ isRegular_succ (hω (2 * i.val + 1))
      top_regular := isRegular_succ (hω (2 * n + 1))
      lo_power := fun i ↦ gch.succ_power (hω (2 * i.val))
      hi_power := fun i ↦ gch.succ_power (hω (2 * i.val + 1)) }
  refine ⟨h, ⟨fun i ↦ ?_, ?_⟩, fun i ↦ hκ.trans_lt (hlt (2 * i.val)),
    hκ.trans_lt (hlt (2 * n + 1))⟩
  · exact ⟨_, h.lo_regular i, rfl⟩
  · exact ⟨_, isRegular_succ (hω (2 * n)), rfl⟩

/-- GCH supplies the auxiliary heights before choosing any forcing or names. -/
theorem exists_heights (p : Targets.{u} n) (gch : GCH.{u}) :
    ∃ h : Heights p, Successors h := by
  obtain ⟨h, hs, -⟩ := exists_heights_above p gch p.c
  exact ⟨h, hs⟩

end TopologyByExample.Forcing.Thinning
