/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.LocalTests
public import TopologyByExample.Forcing.Boolean.Factorization.Refinement
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Evaluating row tables after the first forcing

Keep the entries whose first coordinates are in the generic filter, evaluating their
second coordinates there. This still gives a table meeting all rows. Compatibility with
one of its entries lifts to compatibility with the original entry.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel RowHitting

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}
  {G : Set ZFSet.{u}} {D e : ZFSet.{u}}

/-- Evaluating just the first step gives a table whose answers lift to the two-step order. -/
theorem exists_evaluated_table (hG : IsGeneric P G) (he : e ∈ M.carrier) (hD : D ∈ M.carrier)
    (ht : SetTable (twoStepPoset M P Q) e D) :
    ∃ D' ∈ (M.extend P hG).carrier, SetTable (Q.eval hG) e D' ∧
      ∀ p ∈ G, ∀ σ ∈ Q.B, ZFSet.pair p σ ∈ twoStepP M P Q →
        ∀ H, Answer (Q.eval hG).P (Q.eval hG).le D' H (val G σ) →
          Answer (twoStepP M P Q) (twoStepPoset M P Q).le D H (ZFSet.pair p σ) := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  have hBM := Q.B_mem
  have hB := hs hBM
  have hDs := hs hD
  have hPs := hs (twoStepP_mem M P Q)
  have hC := (twoStepPoset M P Q).P_mem
  have hL := (twoStepPoset M P Q).le_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨E, hE, hv⟩ := CSIter.valuation_graph (M := (M.extend P hG).carrier) hg
    (fun _ ↦ mem_genericSet hG.subset) hB
  let D' := ZFSet.pairSep (fun y i ↦ ∃ b ∈ genericSet P G, ∃ τ ∈ Q.B,
    ∃ z ∈ twoStepP M P Q, z = ZFSet.pair b τ ∧ ZFSet.pair z i ∈ D ∧ ZFSet.pair τ y ∈ E)
    (Q.eval hG).P ZFSet.omega
  have hD' : D' ∈ (M.extend P hG).carrier :=
    pairSep_mem (by zfdef) (Q.eval hG).P_mem omega_mem
  refine ⟨D', hD', fun y hy m hm ↦ ?_, ?_⟩
  · obtain ⟨p, hp, σ, hpσ, rfl⟩ := TwoStep.exists_pair_of_eval_mem hG hy
    have hmM := trans hw hm
    have hx := trans hC hpσ
    obtain ⟨b, hb, ⟨τ, hτ, z, hz, rfl, hl, i, hi, hmi, hzi⟩, -⟩ :=
      hG.meets_definable_denseBelow hp
        (Q := fun b ↦ ∃ τ ∈ Q.B, ∃ z ∈ (twoStepPoset M P Q).P, z = ZFSet.pair b τ ∧
          ZFSet.pair z (ZFSet.pair p σ) ∈ (twoStepPoset M P Q).le ∧
          ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ e ∧ ZFSet.pair z i ∈ D)
        (by generalize ZFSet.pair p σ = x at hx ⊢; zfdef) fun a _ hap ↦ by
          have ha := TwoStep.strengthen hpσ hap
          obtain ⟨i, hi, hmi, z, hz, hza, hzi⟩ := ht _ ha.mem_left m hm
          obtain ⟨b, τ, rfl⟩ := TwoStep.pair_of_mem hz
          obtain ⟨hb, hτ, -⟩ := mem_twoStepP.mp hz
          exact ⟨b, hb, (twoStepPoset_le_iff.mp hza).2.2.1, τ, hτ, _, hz, rfl, hza.trans ha,
            i, hi, hmi, hzi⟩
    have hle := TwoStep.eval_le (D := Q) hG hl hb
    exact ⟨i, hi, hmi, _, hle.mem_left, hle, pair_mem_pairSep.mpr ⟨hle.mem_left, hi,
      b, (mem_genericSet hG.subset).mpr hb, τ, hτ, _, hz, rfl, hzi, (hv τ hτ _).mpr rfl⟩⟩
  · rintro p hp σ _ hpσ H ⟨a, -, i, hi, hai, hc⟩
    obtain ⟨-, -, b, hb, τ, hτ, z, hz, rfl, hzi, hva⟩ := pair_mem_pairSep.mp hai
    obtain rfl := (hv τ hτ _).mp hva
    obtain ⟨d, -, ν, hdx, hdz⟩ :=
      TwoStep.lift_compat hG hpσ hp hz ((mem_genericSet hG.subset).mp hb) hc
    exact ⟨_, hz, i, hi, hzi, ZFSet.pair d ν, hdx.mem_left, hdx, hdz⟩

end TopologyByExample.Forcing.FreeBranches
