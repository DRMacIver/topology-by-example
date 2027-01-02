/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Conditions
public import TopologyByExample.Forcing.Poset.Superset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The order and size of the comparison forcing

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] (S : System V)

set_option maxHeartbeats 1600000 in
-- The comparison has six bounded quantifiers before the two delay witnesses.
theorem conditions_mem : S.conditions ∈ V := by
  have he := S.e_mem
  have hκ := aleph2In_mem (M := V)
  have h0 := zfNat_mem (M := V) 0
  have h1 := zfNat_mem (M := V) 1
  have h2 := zfNat_mem (M := V) 2
  refine sep_mem_of_definable ?_ (finSubsetsIn_mem (entries_mem hκ))
  unfold Single Delayed Protected Late Excused Outside cell
  zfdef

theorem empty_mem_conditions : ∅ ∈ S.conditions := by
  apply S.mem_conditions.mpr
  refine ⟨ZFSet.empty_subset _, ?_, ?_, ?_, ?_⟩
  · simp [ZFSet.notMem_empty]
  · intro _ _ _ _ _ _ _ _ _ _ h
    exact (ZFSet.notMem_empty _ h).elim
  · intro _ _ _ _ _ _ h
    exact (ZFSet.notMem_empty _ h).elim
  · intro _ _ _ _ _ _ _ _ _ _ _ _ h
    exact (ZFSet.notMem_empty _ h).elim

/-- The forcing is ordered by extension. -/
def poset : ForcingPoset V :=
  supersetPoset S.conditions_mem S.empty_mem_conditions fun _ _ ↦ ZFSet.empty_subset _

theorem mem_iff {p : ZFSet.{u}} : p ∈ S.poset.P ↔ Body (aleph2In V) S.e p :=
  S.mem_conditions

theorem le_iff {p q : ZFSet.{u}} :
    S.poset.Le p q ↔ p ∈ S.poset.P ∧ q ∈ S.poset.P ∧ q ⊆ p :=
  supersetPoset_le

/-- The condition set has size at most the second uncountable cardinal. -/
theorem size : HasInjectionIn V S.poset.P (aleph2In V) := by
  have hκ := aleph2In_mem (M := V)
  have hw := hasInjectionIn_of_subset (omega_mem (M := V)) (omega_sub (V := V))
  have h1 := hasInjectionIn_card_prod_self hκ isCardinalIn_aleph2In omega_sub
  have h2 := hasInjectionIn_prod_of_bounds hκ isCardinalIn_aleph2In omega_sub
    omega_mem omega_mem hw hw
  have h3 := hasInjectionIn_prod_of_bounds hκ isCardinalIn_aleph2In omega_sub
    (prod_mem hκ hκ) (prod_mem omega_mem omega_mem) h1 h2
  refine hasInjectionIn_trans S.poset.P_mem (finSubsetsIn_mem (entries_mem hκ)) hκ
    (hasInjectionIn_of_subset S.poset.P_mem ?_)
    (hasInjectionIn_finSubsetsIn (entries_mem hκ) hκ isCardinalIn_aleph2In omega_sub h3)
  intro p hp
  exact (ZFSet.mem_sep.mp (show p ∈ S.conditions from hp)).1

end System

end TopologyByExample.Forcing.RowBounds

end
