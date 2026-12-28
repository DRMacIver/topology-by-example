/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.CohenSymmetry.Statement
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Covering the reals by small initial segments

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {I i j : ZFSet.{u}}

/-- The inclusion order on the elements of an ordinal. -/
def ordOrder (I : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i ∈ I, ∃ j ∈ I, z = ZFSet.pair i j ∧ i ⊆ j) (ZFSet.prod I I)

/-- The order relation is internal to the model. -/
theorem ordOrder_mem (hi : I ∈ N) : ordOrder I ∈ N := by
  have ht := trans (M := N)
  have hn := nonempty (M := N)
  apply sep_mem_of_definable _ (prod_mem hi hi)
  exact DefinablePred.bex_const ht hi (DefinablePred.bex_const ht hi
    ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and (Delta0Pred.subset ht hn 1 0).toDefinable))

/-- Comparison of indices in the inclusion order. -/
theorem mem_ordOrder (hi : i ∈ I) (hj : j ∈ I) : ZFSet.pair i j ∈ ordOrder I ↔ i ⊆ j := by
  constructor
  · intro h
    obtain ⟨_, _, _, _, _, he, hs⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hs
  exact fun h ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, _, hi, _, hj, rfl, h⟩

/-- Inclusion is a linear order on any ordinal. -/
theorem ordOrder_linear (h : I.IsOrdinal) : OrderOn I (ordOrder I) := by
  refine ⟨fun i hi j hj ↦ ?_, fun i hi j hj ↦ ?_, fun i hi j hj k hk ↦ ?_⟩
  · rw [mem_ordOrder hi hj, mem_ordOrder hj hi]
    exact (h.mem hi).subset_total (h.mem hj)
  · rw [mem_ordOrder hi hj, mem_ordOrder hj hi]
    exact fun h₁ h₂ ↦ ZFSet.ext fun _ ↦ ⟨fun hx ↦ h₁ hx, fun hx ↦ h₂ hx⟩
  rw [mem_ordOrder hi hj, mem_ordOrder hj hk, mem_ordOrder hi hk]
  exact fun h₁ h₂ _ hx ↦ h₂ (h₁ hx)

/-- Enumerate the reals by ω₂ and take initial segments. Each has size at
most ℵ₁, so its power set injects into the reals under the second hypothesis. -/
theorem initial_segments (hc : ContinuumEqAleph2In N) (hp : PowerAleph1EqContinuumIn N) :
    ∃ D ∈ N, CoverIn N (powersetIn N ZFSet.omega) (aleph2In N) (ordOrder (aleph2In N)) D := by
  let V := powersetIn N ZFSet.omega
  have hv : V ∈ N := powersetIn_mem omega_mem
  have hk : aleph2In N ∈ N := aleph2In_mem
  have he : (∅ : ZFSet.{u}) ∈ V :=
    (mem_powersetIn omega_mem).mpr ⟨empty_mem N, by simp⟩
  obtain ⟨f, hf, hff, hs⟩ := hasSurjectionIn_of_hasInjectionIn hv hk he hc.2
  have hr := Internal.range.comp (Internal.restriction hf)
  have hsub (i : ZFSet.{u}) : ran (restrict f i) ⊆ V := by
    intro y hy
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hff.1 (pair_mem_restrict.mp hx).1)).2
  obtain ⟨D, hd, hdf, hd'⟩ := hr.graph_on hk (powersetIn_mem hv) fun i hi ↦
    (mem_powersetIn hv).mpr ⟨hr.mem i (trans hk hi), hsub i⟩
  refine ⟨D, hd, hc.1, fun i hi ↦ ?_, fun E hE ↦ ?_⟩
  · have hiN := trans hk hi
    have hri := hr.mem i hiN
    have hsm := smallIn_ran (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hi)
      hiN (restrict_mem hf hiN)
      (isFunc_restrict_of_subset hff (isOrdinal_aleph2In.subset_of_mem hi))
    refine ⟨_, hri, ?_, hsub i, hasInjectionIn_trans (powersetIn_mem hri)
      (powersetIn_mem aleph1In_mem) hv (hasInjectionIn_powersetIn_of_hasInjectionIn hri
        aleph1In_mem hsm) hp⟩
    rw [← hd' i hi]
    exact pair_apply_mem_of_isFunc hdf hi
  obtain ⟨i, hi, hie⟩ := hs E hE
  have hi' := isLimitOrdinal_aleph2In.2.2 _ hi
  refine ⟨_, hi', fun j hj hij U _ hu ↦ ?_⟩
  have h := (mem_ordOrder hi' hj).mp hij (ZFSet.mem_insert i i)
  rw [← apply_eq_of_mem (isFunction_of_isFunc hdf) hu, hd' j hj]
  exact mem_ran.mpr ⟨i, pair_mem_restrict.mpr ⟨hie, h⟩⟩

end TopologyByExample.Forcing.CohenSymmetry
