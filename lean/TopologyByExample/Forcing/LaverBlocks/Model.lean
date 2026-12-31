/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Rapid
public import TopologyByExample.Forcing.LaverBlocks.Small
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement

/-!
# The block principles in the Laver model

A small family of subsets of the natural numbers already belongs to
an intermediate stage. If it captures all the tests on blocks in the
final model, it does so there as well. The next Laver real supplies a
bound on all rapid selections escaping the family, even after the tail
of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel ProperIteration ProperPreservation PartitionForcing PPointLimit

/-- Small families capturing the blocks trap all selections sufficiently
far above the diagonal. -/
def Bound (W : Set ZFSet.{u}) [TransitiveModel W] : Prop :=
  ∀ D ∈ W, Blocks D → ∀ F ∈ W, (∀ B ∈ F, B ⊆ ZFSet.omega) →
    HasInjectionIn W F (aleph1In W) → Captures W D F → ∃ d ∈ omegaFunsIn W, Traps W F d

/-- The three requirements on the model. -/
def Principles (W : Set ZFSet.{u}) [TransitiveModel W] : Prop :=
  Small W ∧ Bound W ∧ ¬ BoundingNumberEqAleph1In W

private theorem step {L W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel W]
    (N : CTM.{u}) {Q : ForcingPoset N.carrier} (he : Q = laverPoset N.carrier)
    (hLN : L ⊆ N.carrier) {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    (hle : (N.extend _ hH).carrier ⊆ W) (hloc : Localizes L (N.extend _ hH).carrier W)
    {D F : ZFSet.{u}} (hb : Blocks D) (hf : F ∈ N.carrier) (hc : Captures W D F) :
    ∃ d ∈ omegaFunsIn W, Traps W F d := by
  subst Q
  obtain ⟨D', hd', hb'⟩ := exists_blocks N.carrier
  have heq : D = D' := ZFSet.ext fun a ↦ (hb a).trans (hb' a).symm
  have hin : N.carrier ⊆ W := (subset_genericExtension _ hH.one_mem).trans hle
  refine trap_after_step N hLN hH hle hloc (heq.symm ▸ hd') hb hf ?_
  rintro I hi ⟨i, hm, h⟩ X hx
  exact hc I (hin hi) ⟨i, hin hm, h⟩ X (hin hx)

/-- The bound holds in the final generic extension by the Laver iteration. -/
theorem bound_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    Bound (M.extend _ hG).carrier := by
  let S := laverIterSpec M
  have hAll : CHStages S := allPic_laver.chStages hCH
  intro D _ hb F hf hs hi hc
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨β, hβ, hβF⟩ := hAll.exists_stage_family hG hw
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)) hf hs hi
  have hnext := isLimitOrdinal_aleph2In.2.2 _ hβ
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hnext
  have hdk := csIter_subset_kappa S hd
  have hJ := csIter_generic_restrict S hd (ZFSet.mem_insert _ _) hdk hG
  obtain ⟨hK, H, hH, he⟩ := exists_split_restrict (S := S) hβ hd hJ
  have hFK := hβF β hβ fun _ hx ↦ hx
  rw [extend_congr (generic_upTo hG hβ) hK (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1,
    csIterP_mono S (trans aleph2In_mem hβ) (trans aleph2In_mem hnext)
      (fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx) h.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩)] at hFK
  have hloc := laver_iteration hAll.proper supplies_laver_hasLaverProperty.stage _
    (ZFSet.mem_insert _ _) _ hd hdk G hG
  have hle := restrict_extension_subset (S := S) (hd := hd) (hk := ZFSet.mem_insert _ _) hdk hG
  rw [he] at hloc hle
  exact step (M.extend _ hK) (laverIterStageQ_eval M hβ hK)
    (subset_genericExtension _ hK.one_mem) hH hle hloc hb hFK hc

/-- The small subfamily and selection principles hold together. -/
theorem principles_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    Principles (M.extend _ hG).carrier :=
  ⟨(small_laver M hCH hG).1, bound_laver M hCH hG, (small_laver M hCH hG).2⟩

/-- A countable transitive model of the joint principles. -/
theorem exists_ctm_principles : ∃ M : CTM.{u}, Principles M.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  exact ⟨_, principles_laver M hCH hG⟩

end TopologyByExample.Forcing.LaverBlocks
