/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0562.Shells
public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals

/-!
# Enumerating all predecessors at countable stages

Choose an injection of each countable ordinal into the natural numbers, simultaneously
within the transitive model. Restricting one of these injections to the inverse
image of a natural number gives a certificate of internal finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal

variable {M : Set ZFSet.{0}} [TransitiveModel M]

/-- The choice of an injection at each countable stage can be made in the model. -/
theorem exists_enum : ∃ E ∈ M, ∀ α ∈ aleph1In M, ∃ e ∈ M,
    ZFSet.pair α e ∈ E ∧ IsInjection α ZFSet.omega e ∧ ∀ e', ZFSet.pair α e' ∈ E → e' = e := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hk := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  have hw := omega_mem (M := M)
  have hp := prod_mem hk hw
  let A := powersetIn M ((aleph1In M).prod ZFSet.omega)
  have hA : A ∈ M := powersetIn_mem hp
  have h0 : ∅ ∈ A := (mem_powersetIn hp).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  have hd : Definable3 M (fun α _ e ↦ IsInjection α ZFSet.omega e) := by
    apply Delta0Pred.toDefinable
    refine (Delta0Pred.bex_const ht (singleton_mem hw)
      (Delta0Pred.isInjection ht hn 1 0 3)).of_iff ?_
    intro ρ _
    change (∃ y ∈ ({ZFSet.omega} : ZFSet), IsInjection (ρ 0) y (ρ 2)) ↔ _
    simp
  obtain ⟨E, hE, hsteps⟩ := exists_ord_seq_of_step hk ho hA h0 hd (by
    intro α hα _ _ _ _
    obtain ⟨e, he, hi⟩ := isCountableIn_of_mem_aleph1In hα
    refine ⟨e, (mem_powersetIn hp).mpr ⟨he, ?_⟩, hi⟩
    intro p hp'
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hp')
    exact ZFSet.pair_mem_prod.mpr ⟨ho.isTransitive _ hα hx, hy⟩)
  obtain ⟨hEM, hf⟩ := (mem_funsIn hk hA).mp hE
  have h := isFunction_of_isFunc hf
  refine ⟨E, hEM, fun α hα ↦ ⟨apply E α, ht hA (apply_mem_codomain hf hα),
    pair_apply_mem h ?_, hsteps α hα, fun _ hp' ↦ (apply_eq_of_mem h hp').symm⟩⟩
  rwa [dom_eq_of_isFunc hf]

/-- Only an internally finite set of indices gets a number below the given bound. -/
theorem finite_first {α e N : ZFSet.{0}} (ha : α ∈ M) (he : e ∈ M)
    (hi : IsInjection α ZFSet.omega e) (hn : N ∈ ZFSet.omega) :
    ∃ J ∈ M, IsFiniteIn M J ∧ J ⊆ α ∧ ∀ i ∈ α, apply e i ∈ N → i ∈ J := by
  let J := ZFSet.sep (fun x ↦ ∃ y ∈ N, ZFSet.pair x y ∈ e) α
  have ht := trans (M := M)
  have hj : J ∈ M := sep_mem_of_definable
    (P := fun x ↦ ∃ y ∈ N, ZFSet.pair x y ∈ e) (Delta0Pred.bex_const ht (ht omega_mem hn)
    (Delta0Pred.pair_mem_const ht nonempty he 1 0)).toDefinable ha
  have hs : J ⊆ α := fun _ hx ↦ (ZFSet.mem_sep.mp hx).1
  refine ⟨J, hj, ?_, hs, fun i hi' hb ↦ ZFSet.mem_sep.mpr ⟨hi', apply e i, hb,
    pair_apply_mem (isFunction_of_isFunc hi.1) (by rwa [dom_eq_of_isFunc hi.1])⟩⟩
  refine (isFiniteIn_iff_exists_hasInjectionIn_omega hj).mpr
    ⟨N, hn, restrict e J, restrict_mem he hj, ⟨?_, ?_⟩, ?_⟩
  · intro p hp
    obtain ⟨hp', i, h, y, rfl⟩ := mem_restrict.mp hp
    obtain ⟨z, hz, hpair⟩ := (ZFSet.mem_sep.mp h).2
    rw [← apply_eq_of_mem (isFunction_of_isFunc hi.1) hp',
      apply_eq_of_mem (isFunction_of_isFunc hi.1) hpair]
    exact ZFSet.pair_mem_prod.mpr ⟨h, hz⟩
  · intro i h
    obtain ⟨y, hy, hu⟩ := hi.1.2 i (hs h)
    exact ⟨y, pair_mem_restrict.mpr ⟨hy, h⟩, fun z hz ↦ hu z (pair_mem_restrict.mp hz).1⟩
  · intro x hx y hy z _ hxz hyz
    have hxz' := (pair_mem_restrict.mp hxz).1
    exact hi.2 x (hs hx) y (hs hy) z (ZFSet.pair_mem_prod.mp (hi.1.1 hxz')).2
      hxz' (pair_mem_restrict.mp hyz).1

end TopologyByExample.OpenProblems.Solutions.TbeOp0562
