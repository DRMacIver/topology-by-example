/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.PowerCriterion
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Parameters

/-!
# Reachability of central elements of order seven

The logarithm furnished by zero winding has integral simple-root
coordinates. The chain criterion yields a reachable power, then
Bézout's identity removes the exponent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

namespace Lie.Model

variable {ι : Type} [Fintype ι] [DecidableEq ι]
  {H : Type} [TopologicalSpace H] [Group H] [IsTopologicalGroup H]
  [CompactSpace H] [ConnectedSpace H] (R : Model H ι) {c : H}

include R

theorem power_reachable (hc : ∀ g, c * g = g * c) (hw : NoWinding c) :
    ∃ k : ℕ, ¬ 7 ∣ k ∧ c ^ k ∈ K.reachable H := by
  obtain ⟨T, I, hI, F, a, hf, hi, he⟩ := R.parameters hc hw
  have ha : F.Integral (F.sum a) := by
    intro i
    rw [← F.mulVec]
    exact hi i
  obtain ⟨k, hk, x, hx, e⟩ := Cartan.Family.reduce R.period_criterion R.divide_criterion
    R.add_criterion (R.chain_criterion T) (Fintype.card I) F le_rfl
      (F.detects hf R.connected) a ha
  rw [he, ← map_pow] at e
  exact ⟨k, hk, (R.inj e) ▸ hx⟩

theorem reachable (hp : c ^ 7 = 1) (hc : ∀ g, c * g = g * c) (hw : NoWinding c) :
    c ∈ K.reachable H := by
  obtain ⟨k, hk, h⟩ := R.power_reachable hc hw
  have hn := (by decide : Nat.Prime 7).coprime_iff_not_dvd.mpr hk
  have he := congrArg (c ^ ·) (Nat.gcd_eq_gcd_ab 7 k)
  rw [zpow_add, zpow_mul, zpow_mul, zpow_natCast, zpow_natCast, zpow_natCast,
    hn.gcd_eq_one, pow_one, hp, one_zpow, one_mul] at he
  exact he.symm ▸ (K.reachable H).zpow_mem h ((7 : ℕ).gcdB k)

end Lie.Model

end TopologyByExample.MaltsevCompact
