/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.CodeRows

/-!
# Decoding the bounded test

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U V B l m : ZFSet.{u}}

theorem Rows.nonempty (h : Rows U l B) (hne : l ≠ ∅) : B ≠ ∅ := by
  obtain ⟨a, ha⟩ := (ZFSet.eq_empty_or_nonempty l).resolve_left hne
  obtain ⟨y, hy, -⟩ := h a ha
  exact fun he ↦ ZFSet.notMem_empty y (he ▸ hy)

/-- Above the chosen threshold, passing the test implies agreement
with some represented row, even for a real outside the ground model. -/
theorem Rows.approx (hr : Rows U l B) (ht : Thresholds V m)
    (hm : m ∈ omegaFunsIn N) (i) (_hi : i ∈ ZFSet.omega) (k) (hk : k ∈ ZFSet.omega)
    (z) (hki : apply m k ∈ i) (h : ¬ Fault U V l i k z) :
    ∃ y ∈ B, ∀ j ∈ k, (j ∈ z ↔ j ∈ y) := by
  have hf := (mem_omegaFunsIn.mp hm).2
  have h₁ := ht k hk _ (apply_mem_codomain hf hk)
    (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hk))
  have h₂ : ∃ a ∈ l, ∀ j ∈ k, (j ∈ z ↔ ZFSet.pair a j ∈ U) := by
    by_contra hh
    exact h ⟨h₁.imp_left (fun he ↦ ⟨_, hki, he⟩), hh⟩
  obtain ⟨a, ha, he⟩ := h₂
  obtain ⟨y, hy, hyU⟩ := hr a ha
  exact ⟨y, hy, fun j hj ↦ (he j hj).trans (hyU j (isOrdinal_omega.isTransitive _ hk hj))⟩

/-- Every pair of relations determines a finite family and threshold
function adequate for the approximation test. -/
theorem decode (hu : U ∈ N) (hv : V ∈ N) (hl : l ∈ ZFSet.omega) (hne : l ≠ ∅) :
    ∃ B ∈ powersetIn N (powersetIn N ZFSet.omega), B ≠ ∅ ∧ IsFiniteIn N B ∧
      ∃ m ∈ omegaFunsIn N, ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ z, apply m k ∈ i →
        ¬ Fault U V l i k z → ∃ y ∈ B, ∀ j ∈ k, (j ∈ z ↔ j ∈ y) := by
  obtain ⟨B, hb, hf, hr⟩ := exists_rows hu hl
  obtain ⟨m, hm, ht⟩ := exists_thresholds hv
  exact ⟨B, hb, hr.nonempty hne, hf, m, hm, hr.approx ht hm⟩

end TopologyByExample.Forcing.MillerApprox
