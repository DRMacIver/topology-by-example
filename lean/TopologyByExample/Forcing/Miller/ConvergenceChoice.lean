/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Selector
public import TopologyByExample.Forcing.Layer006
public import Mathlib.Data.Fin.SuccPred

/-!
# Choosing one real per row of a family of bounded width

After deleting an internally chosen entry from each nonempty row,
the remaining relation is still definable and needs one fewer slot.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerConvergence

variable {I F : ZFSet.{u}} {n : ℕ} {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Select a column and decrease the width bound by one. Empty rows are allowed. -/
theorem remove_one (hI : I ∈ M) (hp : Definable2 M P)
    (hw : ∀ i ∈ I, ∃ f : Fin (n + 1) → ZFSet.{u},
      ∀ x ∈ powersetIn M ZFSet.omega, P i x → ∃ t, f t = x) :
    ∃ F ∈ M, ZFSet.IsFunc I (powersetIn M ZFSet.omega) F ∧
      Definable2 M (fun i x ↦ P i x ∧ ZFSet.pair i x ∉ F) ∧
      ∀ i ∈ I, ∃ f : Fin n → ZFSet.{u}, ∀ x ∈ powersetIn M ZFSet.omega,
        P i x ∧ ZFSet.pair i x ∉ F → ∃ t, f t = x := by
  let X := powersetIn M ZFSet.omega
  have hx : X ∈ M := powersetIn_mem omega_mem
  let S (i x) := (∃ y ∈ X, P i y) → P i x
  have hs : Definable2 M S := (DefinablePred.bex_const trans hx
    (hp.reindex (fun | 0 => 1 | _ => 0))).imp hp
  have hex : ∀ i ∈ I, ∃ x ∈ X, S i x := by
    intro i _
    by_cases h : ∃ x ∈ X, P i x
    · obtain ⟨x, hxm, hp⟩ := h
      exact ⟨x, hxm, fun _ ↦ hp⟩
    exact ⟨∅, (mem_powersetIn omega_mem).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩,
      fun h' ↦ (h h').elim⟩
  obtain ⟨F, hf, hF, hsel⟩ := exists_selector_of_definable hI hx hs hex
  refine ⟨F, hf, hF, hp.and (Delta0Pred.pair_mem_const trans nonempty hf 0 1).toDefinable.not,
    fun i hi ↦ ?_⟩
  by_cases h : ∃ x ∈ X, P i x
  · obtain ⟨f, hcov⟩ := hw i hi
    obtain ⟨s, hs⟩ := hcov _ (apply_mem_codomain hF hi) (hsel i hi h)
    refine ⟨f ∘ s.succAbove, fun x hx' hpx ↦ ?_⟩
    obtain ⟨t, ht⟩ := hcov x hx' hpx.1
    have hne : t ≠ s := by
      intro he
      subst t
      rw [hs] at ht
      exact hpx.2 (ht ▸ pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hi))
    obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hne
    exact ⟨j, ht⟩
  exact ⟨fun _ ↦ ∅, fun x hx' hpx ↦ (h ⟨x, hx', hpx.1⟩).elim⟩

/-- Read the incidence table of a relation as a table of sets. -/
def Bit (F x i : ZFSet.{u}) : Prop :=
  ∃ y, ZFSet.pair i y ∈ F ∧ x ∈ y

omit [TransitiveModel M] in
theorem bit_iff {Y : ZFSet.{u}} (hf : ZFSet.IsFunc I Y F)
    {x i : ZFSet.{u}} (hi : i ∈ I) : Bit F x i ↔ x ∈ apply F i := by
  refine ⟨fun ⟨y, hp, hy⟩ ↦ ?_, fun hx ↦ ⟨_,
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi), hx⟩⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) hp]
  exact hy

theorem delta0_bit (hf : F ∈ M) (x i : ℕ) :
    Delta0Pred M fun ρ ↦ Bit F (ρ x) (ρ i) := by
  refine (Delta0Pred.bex_const trans (ran_mem hf)
    ((Delta0Pred.pair_mem_const trans nonempty hf (i + 1) 0).and
      (Delta0Pred.mem nonempty (x + 1) 0))).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨y, _, hp⟩ ↦ ⟨y, hp⟩, fun ⟨y, hp, hy⟩ ↦ ⟨y, mem_ran.mpr ⟨_, hp⟩, hp, hy⟩⟩

end MillerConvergence

end TopologyByExample.Forcing
