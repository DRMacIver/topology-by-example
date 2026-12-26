/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.FarRelationRows.AtStages
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Copies of row preserving posets and of bounding posets

Every copy of a row preserving poset is row preserving (`IsCopy.rowPreserving`). Here the original
poset and the copy map need not belong to the submodels which contain the copy: by reflection it is
enough to consider the submodels which contain them. Bounding extensions also pass to copies, since
a poset and its copies have the same generic extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel ProperIteration NamedOrder PPointLimit RowHitting FarRelationRows
open LaverHitting (choices)
open PartitionTight (sep_mem_model)
open PartitionForcing.Different (GivesBounding)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R Q : ForcingPoset V} {π : ZFSet.{u}}

/-- **Copies of posets which preserve the rows of a relation preserve them.** -/
theorem _root_.TopologyByExample.Forcing.NamedOrder.IsCopy.rowPreservingFor {e : ZFSet.{u}}
    (C : IsCopy R Q π) (hQ : RowPreservingFor V Q e) : RowPreservingFor V R e := by
  by_cases hc : IsCountableIn V R.P
  · exact rowPreserving_of_countable hc e
  have hinj := CoherentTree.hasInjectionIn_omega_of_not_finite R.P_mem fun hf ↦
    hc (CccPrecaliber.isCountableIn_of_finite R.P_mem hf)
  have key (hme : MeetsSet e ZFSet.omega) :
      ProperPreservation.RowPreservingOn V R e ∅ := by
    refine rowPreservingOn_of_param hinj (pair_mem C.mem (pair_mem Q.P_mem (pair_mem Q.le_mem
      (powersetIn_mem Q.P_mem)))) fun θ N hm hcN hP hle he _ H hH _ hit T hT hTP ↦ ?_
    obtain ⟨hπ, hcN⟩ := hm.unpair hcN
    obtain ⟨hP', hcN⟩ := hm.unpair hcN
    obtain ⟨hle', hpow⟩ := hm.unpair hcN
    have hne : ∃ x, x ∈ N := ⟨_, hπ⟩
    have hω := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne
    obtain ⟨S, hS, hgen, hpre⟩ := hQ hm.mem hm.regular hm.large (hm.elem.2.2.1 hpow) hm.elem
      hP' hle' he hme hH hit (C.map_mem_submodel hm hπ hP' hTP hT) (C.map_mem hTP)
    obtain ⟨a, ha, rfl⟩ := C.onto S hS.mem_left
    refine ⟨a, (C.le_iff a ha T hTP).mpr hS, C.isNGenericIn hm hπ hP' ha hgen,
      fun D hD hDt r hr ↦ ?_⟩
    obtain ⟨q, hq, w, hw, h1, h2⟩ := hpre _ (sep_mem_model hm (prod_mem_submodel hm hP' hω)
      (R := fun z ↦ ∃ q ∈ Q.P, ∃ i ∈ ZFSet.omega.{u}, z = ZFSet.pair q i ∧ ∃ a ∈ R.P,
        ZFSet.pair a q ∈ π ∧ ZFSet.pair a i ∈ D) (by bdef hne)) (fun q hq m hmω ↦ by
        obtain ⟨b, hb, rfl⟩ := C.onto q hq
        obtain ⟨i, hi, hie, d, hd, hdb, hdi⟩ := hDt b hb m hmω
        exact ⟨i, hi, hie, _, C.map_mem hd, (C.le_iff d hd b hb).mp hdb, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨C.map_mem hd, hi⟩, _, C.map_mem hd, i, hi, rfl, d, hd,
            (C.pair_iff hd).mpr rfl, hdi⟩⟩) _ ((C.le_iff r hr.mem_left a ha).mp hr)
    obtain ⟨-, i, hiH, hqi⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨-, q', -, i', -, h, d, hd, hdq, hdi⟩ := ZFSet.mem_sep.mp hqi
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    have he := (C.pair_iff hd).mp hdq
    obtain ⟨v, hv, rfl⟩ := C.onto w hw
    exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, i, hiH, hdi⟩, v, hv,
      (C.le_iff v hv r hr.mem_left).mpr h1, (C.le_iff v hv d hd).mpr (he.symm ▸ h2)⟩
  intro h1 h2 h3 h4 h5 h6 h7 h8 hme
  exact (key hme).rowPreservingFor h1 h2 h3 h4 h5 h6 h7 h8 hme

/-- Copies of row preserving posets are row preserving. -/
theorem _root_.TopologyByExample.Forcing.NamedOrder.IsCopy.rowPreserving (C : IsCopy R Q π)
    (hQ : RowPreserving V Q) : RowPreserving V R := fun e ↦ C.rowPreservingFor (hQ e)

variable {N : CTM.{u}} {Q : ForcingPoset N.carrier}

/-- All copies of a poset which preserves the rows of a relation preserve them. -/
theorem copiesHave_rowPreservingFor {e : ZFSet.{u}} (h : RowPreservingFor N.carrier Q e) :
    CopiesHave (fun N Q ↦ RowPreservingFor N.carrier Q e) N Q := fun _ _ C ↦ C.rowPreservingFor h

/-- All copies of a row preserving poset are row preserving. -/
theorem copiesHave_rowPreserving (h : RowPreserving N.carrier Q) :
    CopiesHave (fun N Q ↦ RowPreserving N.carrier Q) N Q := fun _ _ C ↦ C.rowPreserving h

/-- All copies of a poset with bounding extensions have bounding extensions. -/
theorem copiesHave_givesBounding (h : GivesBounding N Q) : CopiesHave GivesBounding N Q := by
  intro R π C H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  have h := h H' hH'
  rw [he] at h
  exact h

end TopologyByExample.Forcing.OneSidedCoding
