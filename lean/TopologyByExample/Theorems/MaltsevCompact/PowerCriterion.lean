/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.ScalarTransfer
public import TopologyByExample.Theorems.MaltsevCompact.Lie.ChainLift

/-!
# The prime-to-seven criterion for central logarithms

For each parameter ask whether some power prime to seven of its
exponential is reachable. This property passes the chain test and is
preserved by addition and division by factors prime to seven.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

namespace Lie.Model

variable {ι : Type} [Fintype ι] [DecidableEq ι]
  {H : Type} [TopologicalSpace H] [Group H] [IsTopologicalGroup H]
  [CompactSpace H] (R : Model H ι) {T : Cartan R.group}

/-- Some power coprime to seven has a reachable lift. -/
def Criterion (X : T.space) : Prop :=
  ∃ k : ℕ, ¬ 7 ∣ k ∧ ∃ c ∈ K.reachable H, R.ρ c = rotation X.val ^ k

theorem period_criterion (X : T.space) (hx : rotation X.val = 1) : R.Criterion X := by
  exact ⟨1, by decide, 1, (K.reachable H).one_mem, by rw [map_one, hx, one_pow]⟩

private theorem coprime_mul {k l : ℕ} (hk : ¬ 7 ∣ k) (hl : ¬ 7 ∣ l) : ¬ 7 ∣ k * l :=
  fun e ↦ ((by decide : Nat.Prime 7).dvd_or_dvd e).elim hk hl

theorem divide_criterion (X : T.space) (k : ℕ) (hk : ¬ 7 ∣ k)
    (hx : R.Criterion (k • X)) : R.Criterion X := by
  obtain ⟨l, hl, c, hc, he⟩ := hx
  refine ⟨k * l, coprime_mul hk hl, c, hc, ?_⟩
  rw [pow_mul, ← rotation_nsmul]
  exact he

theorem add_criterion (X Y : T.space) (hx : R.Criterion X) (hy : R.Criterion Y) :
    R.Criterion (X + Y) := by
  obtain ⟨k, hk, c, hc, he⟩ := hx
  obtain ⟨l, hl, d, hd, hf⟩ := hy
  refine ⟨k * l, coprime_mul hk hl, c ^ l * d ^ k, (K.reachable H).mul_mem
    ((K.reachable H).pow_mem hc _) ((K.reachable H).pow_mem hd _), ?_⟩
  have h : Commute (rotation X.val) (rotation Y.val) := by
    rw [Commute, SemiconjBy, ← rotation_add (T.commute X Y),
      ← rotation_add (T.commute Y X), add_comm]
  rw [map_mul, map_pow, map_pow, he, hf, Submodule.coe_add, rotation_add (T.commute X Y),
    h.mul_pow, ← pow_mul, ← pow_mul, mul_comm l k]

theorem chain_criterion (T : Cartan R.group) :
    Cartan.Family.OnChains (R.Criterion (T := T)) := by
  intro m F hc a ha hcent
  obtain ⟨z, c, b, hz, he, h, hb, hs⟩ := R.chain_lift F hc a ha hcent
  obtain ⟨k, hk, hr⟩ := K.Intertwines.power_reachable hs (Nat.succ_pos m) hz hb h
  exact ⟨k, hk, c ^ k, hr, by rw [map_pow, he]⟩

end Lie.Model

end TopologyByExample.MaltsevCompact
