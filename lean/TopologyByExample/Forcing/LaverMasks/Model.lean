/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Hits
public import TopologyByExample.Forcing.LaverMasks.Reflect
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement

/-!
# The selection principle for finite intersections in the Laver model

Reflect the detecting bounds to a stage of the iteration, then use the
next generic real for the intervals. The remaining iteration has the
Laver property, giving the required localization over that step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open ProperIteration ProperPreservation PPointLimit StageReflect

private theorem bounded_congr {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {H : ZFSet.{u}} (h : V = W) (hb : Bounded V H) : Bounded W H := by
  subst W
  exact hb

private theorem step {L W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel W]
    (N : CTM.{u}) {Q : ForcingPoset N.carrier} (he : Q = laverPoset N.carrier)
    (hLN : L ⊆ N.carrier) {K : Set ZFSet.{u}} (hK : IsGeneric Q K)
    (hle : (N.extend _ hK).carrier ⊆ W) (hloc : Localizes L (N.extend _ hK).carrier W)
    {H : ZFSet.{u}} (hh : H ∈ W) (hs : ∀ x ∈ H, x ⊆ ZFSet.omega)
    {D : ZFSet.{u}} (hD : D ∈ N.carrier) (hctr : Meets W H D) (hb : Bounded N.carrier H) :
    ∃ d ∈ omegaFunsIn W, Hits W H D d := by
  subst Q
  exact hit_after_step N hLN hK hle hloc hh hs hD hctr hb

/-- The countable support iteration of Laver forcing over CH satisfies
the selection principle for finite intersections. -/
theorem intersections_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    Intersections (M.extend _ hG).carrier := by
  let S := laverIterSpec M
  have hAll : CHStages S := allPic_laver.chStages hCH
  intro H hh hs D hD hctr hb
  obtain ⟨β, hβ, hβd, hβb⟩ :=
    reflect_bounded (S := S) allPic_laver hCH hG hh hs hD hb
  have hnext := isLimitOrdinal_aleph2In.2.2 _ hβ
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hnext
  have hdk := csIter_subset_kappa S hd
  have hJ := csIter_generic_restrict S hd (ZFSet.mem_insert _ _) hdk hG
  obtain ⟨hK, L, hL, he⟩ := exists_split_restrict (S := S) hβ hd hJ
  unfold stage at hβb hβd
  have heq := extend_congr (generic_upTo hG hβ) hK (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1,
    csIterP_mono S (trans aleph2In_mem hβ) (trans aleph2In_mem hnext)
      (fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx) h.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩)
  have hb' := bounded_congr heq hβb
  rw [heq] at hβd
  have hloc := laver_iteration hAll.proper supplies_laver_hasLaverProperty.stage _
    (ZFSet.mem_insert _ _) _ hd hdk G hG
  have hle := restrict_extension_subset (S := S) (hd := hd) (hk := ZFSet.mem_insert _ _) hdk hG
  rw [he] at hloc hle
  exact step (M.extend _ hK) (laverIterStageQ_eval M hβ hK)
    (subset_genericExtension _ hK.one_mem) hL hle hloc hh hs hβd hctr hb'

/-- All principles hold in the same Laver extension. -/
theorem principles_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    Principles (M.extend _ hG).carrier :=
  ⟨LaverBlocks.principles_laver M hCH hG, intersections_laver M hCH hG⟩

/-- A transitive model satisfying the joint principles. -/
theorem exists_ctm_principles : ∃ M : CTM.{u}, Principles M.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  exact ⟨_, principles_laver M hCH hG⟩

end LaverMasks

end TopologyByExample.Forcing
