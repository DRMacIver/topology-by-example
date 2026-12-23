/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Forcing with a Souslin tree

Membership of ground-model elements in a set of a generic extension is decided by a relation in
the ground model between conditions and elements. When the conditions are the nodes of a Souslin
tree, distributivity gives one node which decides membership for all elements of a countable
ground-model set. So forcing with a Souslin tree adds no subset of such a set, and in particular
no real.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Membership of the elements of `Z` in a set of a generic extension is decided by a relation
between conditions and elements of `Z` which belongs to the ground model. -/
theorem exists_decisions (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {Y Z : ZFSet.{u}} (hY : Y ∈ (M.extend P hG).carrier)
    (hZ : Z ∈ M.carrier) :
    ∃ E ∈ M.carrier,
      (∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) ∧
      ∀ z ∈ Z, z ∈ Y ↔ ∃ p ∈ G, ZFSet.pair p z ∈ E := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := hY
  let R (p z : ZFSet.{u}) := z ∈ Z ∧ ForcesMem P p (check P.one z) σ
  have hR : Definable2 M.carrier R :=
    (((definable3_forcesMem_check M P hZ).reindex
      (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  have hmem (p z : ZFSet.{u}) :
      ZFSet.pair p z ∈ ZFSet.pairSep R P.P Z ↔ p ∈ P.P ∧ z ∈ Z ∧ R p z := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨p, ha, z, hb, rfl, h⟩⟩
  refine ⟨ZFSet.pairSep R P.P Z, pairSep_mem hR P.P_mem hZ, fun p q z hqp h ↦ ?_,
    fun z hz ↦ ?_⟩
  · obtain ⟨-, hz, -, h⟩ := (hmem p z).mp h
    exact (hmem q z).mpr ⟨hqp.mem_left, hz, hz, h.mono hqp⟩
  · have ht := truth_mem hG (check_mem P.one_mem (M.model.trans hZ hz)) hσ
      (isName_check P.one_mem_P z) hσn
    rw [val_check hG.one_mem] at ht
    exact ht.trans ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (hmem p z).mpr ⟨hG.subset hp, hz, hz, h⟩⟩,
      fun ⟨p, hp, h⟩ ↦ ⟨p, hp, ((hmem p z).mp h).2.2.2⟩⟩

section Extension

variable (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S)

/-- The order of a Souslin tree as a poset is reverse inclusion. -/
theorem souslinTreePoset_le_iff {s t : ZFSet.{u}} :
    (b3SouslinTreePoset S hS hT).Le s t ↔ s ∈ S ∧ t ∈ S ∧ t ⊆ s :=
  b3SouslinTreePoset_le_iff hS hT

variable {G : Set ZFSet.{u}} (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)

include hT in
/-- Forcing with a Souslin tree adds no subset of a countable ground-model set. -/
theorem souslinTree_subset_mem {I Y : ZFSet.{u}}
    (hY : Y ∈ (M.extend (b3SouslinTreePoset S hS hT) hG).carrier) (hI : I ∈ M.carrier)
    (hc : IsCountableIn M.carrier I) (hYI : Y ⊆ I) : Y ∈ M.carrier := by
  obtain ⟨E, hE, hmono, hYE⟩ := exists_decisions M _ hG hY hI
  have hle := @souslinTreePoset_le_iff M S hS hT
  have hP : Definable2 M.carrier (fun i x ↦ ZFSet.pair x i ∈ E) :=
    (Delta0Pred.pair_mem_const trans nonempty hE 1 0).toDefinable
  have hQ : Definable1 M.carrier (fun x ↦ ∀ i ∈ I, ZFSet.pair x i ∈ E ∨
      ∀ y ∈ S, x ⊆ y → ¬ ZFSet.pair y i ∈ E) :=
    (DefinablePred.ball_const trans hI ((hP.of_iff fun _ _ ↦ Iff.rfl).or
      (DefinablePred.ball_const trans hS ((PureDelta0.subset 2 0).toDefinablePred.imp
        (hP.reindex (fun | 0 => 1 | _ => 0)).not)))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨x, hxG, hx, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ fun q hq _ ↦ by
    obtain ⟨x, hx, hqx, h⟩ := hT.exists_settling hS hI hc hP
      (fun i _ y hy z hz hyz ↦ hmono y z i (hle.mpr ⟨hz, hy, hyz⟩)) hq
    exact ⟨x, hx, hle.mpr ⟨hx, hq, hqx⟩, h⟩
  have he : Y = ZFSet.sep (fun i ↦ ZFSet.pair x i ∈ E) I := by
    ext i
    rw [ZFSet.mem_sep]
    constructor
    · intro hi
      refine ⟨hYI hi, (hx i (hYI hi)).resolve_right fun h ↦ ?_⟩
      obtain ⟨p, hpG, hp⟩ := (hYE i (hYI hi)).mp hi
      obtain ⟨r, hr, hrx, hrp⟩ := hG.directed hxG hpG
      exact h r (hle.mp hrx).1 (hle.mp hrx).2.2 (hmono p r i hrp hp)
    · exact fun ⟨hi, h⟩ ↦ (hYE i hi).mpr ⟨x, hxG, h⟩
  rw [he]
  exact sep_mem_of_definable ((Delta0Pred.pair_mem_const trans nonempty hE 0 1).toDefinable.spec
    (M.model.trans hS (hG.subset hxG)) |>.of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]) hI

end Extension

end TopologyByExample.Forcing
