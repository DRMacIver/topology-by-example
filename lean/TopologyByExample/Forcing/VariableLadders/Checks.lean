/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Edges

/-!
# A bounded description of valid ladders

Use the two function graphs and bounded quantification over the
indices. The convergence and injectivity clauses then follow from
strict increase and cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter

namespace Edges

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}

/-- The bounded part of ladder validity. -/
def Checks (D : Edges.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  D.E ⊆ aleph1In V ∧ ZFSet.IsFunc (ZFSet.prod D.E ZFSet.omega) (aleph1In V) D.L ∧
    ZFSet.IsFunc (ZFSet.prod D.E ZFSet.omega) ZFSet.omega D.F ∧
    (∀ e ∈ D.E, ∀ i ∈ ZFSet.omega, D.tip e i ∈ e) ∧
    (∀ e ∈ D.E, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ∈ j → D.tip e i ∈ D.tip e j) ∧
    (∀ e ∈ D.E, ∀ x ∈ e, ∃ i ∈ ZFSet.omega, x ∈ D.tip e i)

theorem Valid.checks (h : D.Valid V) : D.Checks V := by
  refine ⟨h.sub, h.endpoints, h.thresholds, fun _ he _ hi ↦ h.tip_lt he hi, h.increasing,
    fun _ he _ hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := (h.cofinal he hx).exists
  exact ⟨_, zfNat_mem_omega n, hn⟩

theorem Checks.valid (h : D.Checks V) (he : D.E ∈ V) (hl : D.L ∈ V) (hf : D.F ∈ V) :
    D.Valid V := by
  obtain ⟨hs, htip, hcut, ht, hi, hp⟩ := h
  have heq {e y} {n : ℕ} (hy : LadderPoset.tri e (zfNat n) y ∈ D.L) :
      D.tip e (zfNat n) = y := apply_eq_of_mem (isFunction_of_isFunc htip) hy
  refine ⟨⟨he, hl, hs, fun e he n ↦ ?_, fun _ _ _ _ _ hy hz ↦ ?_,
    fun e he n k y hy hz ↦ ?_, fun e he β hb ↦ ?_⟩, hf, htip, hcut, hi⟩
  · exact ⟨_, ht _ he _ (zfNat_mem_omega n),
      pair_apply_mem_of_isFunc htip (ZFSet.pair_mem_prod.mpr ⟨he, zfNat_mem_omega n⟩)⟩
  · exact (heq hy).symm.trans (heq hz)
  · have eq := (heq hy).trans (heq hz).symm
    have hi' {i j : ℕ} (h : i < j) := hi _ he _ (zfNat_mem_omega i) _
      (zfNat_mem_omega j) (zfNat_mem_iff.mpr h)
    rcases lt_trichotomy n k with hlt | h | hgt
    · exact (ZFSet.mem_irrefl _ (eq ▸ hi' hlt)).elim
    · exact h
    · exact (ZFSet.mem_irrefl _ (eq ▸ hi' hgt)).elim
  · obtain ⟨i, him, hit⟩ := hp _ he _ hb
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp him
    filter_upwards [eventually_gt_atTop i] with n hn y hy
    rw [← heq hy]
    have hn' : zfNat.{u} n ∈ ZFSet.omega := zfNat_mem_omega n
    exact ((isOrdinal_aleph1In.mem (hs he)).mem (ht _ he _ hn')).subset_of_mem
      (hi _ he _ him _ hn' (zfNat_mem_iff.mpr hn)) hit

end Edges

end TopologyByExample.Forcing.VariableLadders
