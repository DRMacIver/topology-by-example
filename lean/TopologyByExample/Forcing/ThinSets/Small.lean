/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.OneStep
public import TopologyByExample.Forcing.ThinSets.Proper
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.PartitionForcing.SmallSets

/-!
# The conditions are small

Under CH an ideal of countable sets of reals has size at most the first
uncountable cardinal. The families in each promise can therefore be stored
in a small condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets.IsPIdeal

open TransitiveModel TreePoset PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I : ZFSet.{u}}

/-- CH bounds the hereditary size of the conditions by the first uncountable cardinal. -/
theorem small (S : IsPIdeal V X I) (hCH : CHIn V) (hX : X ⊆ realsIn V) :
    conds V X I ⊆ PartitionForcing.Small V := by
  have hs := small_subset S.space (reals_small hCH) hX
  have hi : I ∈ PartitionForcing.Small V := by
    have hc := oca_ch_cntSubsets_inj hCH S.space (hasInjectionIn_trans S.space realsIn_mem
      aleph1In_mem (hasInjectionIn_of_subset S.space hX) hCH)
    have hb : I ⊆ cntSubsetsIn V X :=
      fun _ h ↦ (mem_cntSubsetsIn S.space).mpr ⟨trans S.mem h, S.sub h, S.countable h⟩
    exact small_of_subset S.mem (fun _ h ↦ small_subset (trans S.mem h) hs (S.sub h))
      (hasInjectionIn_trans S.mem (cntSubsetsIn_mem S.space) aleph1In_mem
        (hasInjectionIn_of_subset S.mem hb) hc)
  intro p hp
  obtain ⟨ha, hY, -⟩ := mem_conds hp
  obtain ⟨hy, hsub, hc⟩ := (mem_ctbl S.base_mem).mp hY
  rw [eq_cond hp]
  refine small_pair (small_trans hi ha) (small_pair (small_countable hy hc ?_)
    (small_pair hi (small_fin hs)))
  intro z hz
  obtain ⟨b, hb, H, hH, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  obtain ⟨h, h'⟩ := (mem_powersetIn S.mem).mp hH
  exact small_pair (small_trans hi hb) (small_subset h hi h')

/-- The P-ideal forcing can be used as a totally proper iterand under CH. -/
theorem goodPoset {N : CTM.{u}} (S : IsPIdeal N.carrier X I)
    (hCH : CHIn N.carrier) (hX : X ⊆ realsIn N.carrier) :
    CompactPoints.GoodPoset N S.poset :=
  have hm := S.hasPairedMasters fun _ h ↦ PartitionForcing.real_mem_heredCardLtIn (hX h)
  ⟨S.small hCH hX, hm.isPicIn, hm.totallyProper⟩

end TopologyByExample.Forcing.ThinSets.IsPIdeal
