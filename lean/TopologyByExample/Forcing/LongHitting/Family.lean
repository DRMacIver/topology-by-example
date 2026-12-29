/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongHitting.Bounds
public import TopologyByExample.Forcing.LongHitting.Iteration
public import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Proper.Closed
import TopologyByExample.Forcing.Proper.CountableCover

/-!
# Transferring an early ω-hitting family

A countable set of early reals in the final extension is covered by a countable set in the
earlier extension. Code the early reals by ground ordinals, apply countable covering to the
complete iteration, and take the preimage in the earlier model. This allows a family which
catches all the earlier sequences to pass the tests for any final sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open Forcing.RowHitting Forcing.ProperPreservation

namespace Schedule

variable {M : CTM.{u}} {B α R T K : ZFSet.{u}} (s : Schedule M B)
  {G : Set ZFSet.{u}} (hG : IsGeneric s.poset G)

/-- The final countable subsets of an early set are covered by early countable sets if the
early model has an injection into the ground `ω₂`. -/
theorem cover (hα : α ∈ (frame M).L) (hR : R ∈ (s.model hG hα).carrier)
    (hi : HasInjectionIn (s.model hG hα).carrier R (aleph2In M.carrier))
    (hT : T ∈ cntSubsetsIn (M.extend _ hG).carrier R) :
    ∃ C ∈ (s.model hG hα).carrier, IsCountableIn (s.model hG hα).carrier C ∧ T ⊆ C := by
  let U := (s.model hG hα).carrier
  have hUV := s.subset hG hα
  have hMU := (s.extension hG hα).subset_model
  obtain ⟨f, hf, hfi⟩ := hi
  obtain ⟨ht, htr, hc⟩ := (mem_cntSubsetsIn (hUV hR)).mp hT
  have hr := restrict_mem (hUV hf) ht
  have hrf := isFunc_restrict_of_subset hfi.1 htr
  have hrc := isCountableIn_ran ht hc hr hrf
  have hrs : ran (restrict f T) ⊆ aleph2In M.carrier := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hrf.1 hi)).2
  obtain ⟨D, hD, hd, hs⟩ := proper_countable_cover M _ (isProperIn_of_hasCCC _ s.ccc)
    hG aleph2In_mem (ran_mem hr) hrs hrc
  let C := ZFSet.sep (fun X ↦ apply f X ∈ D) R
  have hdU : D ∈ U := hMU hD
  have hC : C ∈ U := sep_mem_of_definable (by zfdef) hR
  refine ⟨C, hC, isCountableIn_of_hasInjectionIn hC hdU ?_ ?_, fun X hX ↦ ?_⟩
  · exact hasInjectionIn_of_selector (P := fun X y ↦ apply f X = y) hC hdU (by zfdef)
      (fun X hX ↦ ⟨_, (ZFSet.mem_sep.mp hX).2, rfl⟩) fun _ hx _ hy _ _ h h' ↦
        hfi.apply_inj (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hy).1 (h.trans h'.symm)
  · obtain ⟨e, he, hi⟩ := hd
    exact ⟨e, hMU he, hi⟩
  · have hx : X ∈ dom f := (dom_eq_of_isFunc hfi.1).symm ▸ htr hX
    exact ZFSet.mem_sep.mpr ⟨htr hX, hs (mem_ran.mpr ⟨X, pair_mem_restrict.mpr
      ⟨pair_apply_mem (isFunction_of_isFunc hfi.1) hx, hX⟩⟩)⟩

/-- It suffices for a family of early reals to catch the early sequences. The family itself
need only exist in the final model. -/
theorem transfer (hα : α ∈ (frame M).L)
    (hi : HasInjectionIn (s.model hG hα).carrier
      (powersetIn (s.model hG hα).carrier ZFSet.omega) (aleph2In M.carrier))
    (hs : K ⊆ powersetIn (s.model hG hα).carrier ZFSet.omega)
    (hk : CatchesRows (s.model hG hα).carrier ZFSet.omega tailRows K) :
    OmegaHittingIn (M.extend _ hG).carrier K := by
  refine omegaHittingIn_iff_catchesRows.mpr fun D hD hd ↦ ?_
  obtain ⟨T, ht, hh⟩ := (s.tested hG hα).uniform omega_mem isCountableIn_omega
    (W := natSection D) (by unfold natSection sectionIn; zfdef)
  obtain ⟨C, hC, hc, htc⟩ := s.cover hG hα (powersetIn_mem omega_mem) hi ht
  obtain ⟨X, hX, hit⟩ := hk.countable tailRows_mem nonemptyRows_tailRows hC hc
  refine ⟨X, hX, fun n hn ↦ ?_⟩
  have hinf : IsInfiniteSubOmega (natSection D n) := by
    refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
    obtain ⟨i, hi, hmi, hni⟩ := hd n hn m hm
    exact ⟨i, mem_natSection.mpr ⟨hi, hni⟩, (mem_tailRows.mp hmi).2.2⟩
  obtain ⟨i, hi, hiX⟩ := hh n hn hinf X (hs hX) fun W hW hw ↦
    hit W (htc hW) (meetsSet_tailRows.mpr hw)
  obtain ⟨hi, hni⟩ := mem_natSection.mp hi
  exact ⟨i, hi, hni, hiX⟩

end Schedule

end TopologyByExample.LongHitting
