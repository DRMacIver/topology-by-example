/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Keep
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Internal sequence of the Miller fusion orders

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The relation at index n as a set of ordered pairs. -/
def millerLeAtSet (M : Set ZFSet.{u}) [TransitiveModel M] (n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (MillerLeAt M n) (millerP M) (millerP M)

theorem millerLeAtSet_mem {n : ZFSet.{u}} (hn : n ∈ M) : millerLeAtSet M n ∈ M := by
  refine pairSep_mem ?_ millerP_mem millerP_mem
  exact (DefinablePred.millerLeAt 0 1 2).spec hn

theorem millerLeAtSet_subset (n : ZFSet.{u}) :
    millerLeAtSet M n ⊆ ZFSet.prod (millerP M) (millerP M) := by
  intro x hx
  obtain ⟨R, hr, T, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
  exact ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩

theorem pair_mem_millerLeAtSet {R T n : ZFSet.{u}} :
    ZFSet.pair R T ∈ millerLeAtSet M n ↔ MillerLeAt M n R T := by
  constructor
  · intro h
    obtain ⟨S, -, U, -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · intro h
    exact ZFSet.mem_pairSep.mpr ⟨R, h.le.mem_left, T, h.le.mem_right, rfl, h⟩

theorem definable_millerLeAtSet : Definable2 M (fun n S ↦ S = millerLeAtSet M n) := by
  have hP : millerP M ∈ M := millerP_mem
  refine (DefinablePred.all ((DefinablePred.mem nonempty 0 2).iff
    (DefinablePred.bex_const trans hP (DefinablePred.bex_const trans hP
      ((PureDelta0.isPair 1 0 2).toDefinablePred.and
        (DefinablePred.millerLeAt 3 1 0)))))).of_iff fun ρ hρ ↦ ?_
  change (∀ x ∈ M, x ∈ ρ 1 ↔ ∃ R ∈ millerP M, ∃ T ∈ millerP M,
    x = ZFSet.pair R T ∧ MillerLeAt M (ρ 0) R T) ↔ _
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_pairSep.mpr ((h x (trans (hρ 1) hx)).mp hx),
      fun hx ↦ (h x (trans (millerLeAtSet_mem (hρ 0)) hx)).mpr (ZFSet.mem_pairSep.mp hx)⟩
  · intro he x _
    rw [he]
    exact ZFSet.mem_pairSep

/-- All the fusion relations are available as one sequence in the model. -/
theorem exists_millerLeSeq :
    ∃ s ∈ M, IsFunction s ∧ dom s = ZFSet.omega ∧
      ∀ n ∈ ZFSet.omega, apply s n = millerLeAtSet M n := by
  have hp : ZFSet.prod (millerP M) (millerP M) ∈ M := prod_mem millerP_mem millerP_mem
  obtain ⟨s, hs, hf, he⟩ := exists_selector_of_definable omega_mem (powersetIn_mem hp)
    definable_millerLeAtSet fun n hn ↦ ⟨_, (mem_powersetIn hp).mpr
      ⟨millerLeAtSet_mem (trans omega_mem hn), millerLeAtSet_subset n⟩, rfl⟩
  exact ⟨s, hs, isFunction_of_isFunc hf, dom_eq_of_isFunc hf, he⟩

end TopologyByExample.Forcing
