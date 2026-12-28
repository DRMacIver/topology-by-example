/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Lift
public import TopologyByExample.Forcing.IndependentSplitting.CohenStep
import TopologyByExample.Forcing.SouslinExtension.Sequences

/-!
# Reading the same node data on both sides of a branch

Commuting a Souslin tree through an iteration preserves the first stage
containing any bounded subset of the countable ordinals. The first stage
of a pair of restrictions and the Cohen bits read there are therefore the same,
even along branches that are new in the tree extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book.IsLift

open TransitiveModel IndependentSplitting HechlerSouslin

variable {M : CTM.{u}} {B : Book M} {G b : Set ZFSet.{u}} {S α : ZFSet.{u}}
  {hS : S ∈ M.carrier} {ht : IsBinarySouslinTreeIn M.carrier S}

variable {hb : IsGeneric (souslinTreePoset S hS ht) b} {C : Book (M.extend _ hb)}
  (hl : B.IsLift hb C)
  (hG : IsGeneric (B.poset B.index_top) G) (hC : IsGeneric (C.poset C.index_top) G)

private theorem extend_eq {P : ForcingPoset M.carrier} {H H' : Set ZFSet.{u}}
    (h : IsGeneric P H) (h' : IsGeneric P H') (he : H = H') : M.extend _ h = M.extend _ h' := by
  subst H
  rfl

include hl hG hC

/-- At each initial segment, restricting the filter commutes with the lift. -/
theorem stage_res (hα : α ∈ aleph2In M.carrier) :
    ∃ hb' : IsGeneric ((souslinTreePoset S hS ht).after (res_gen hG (B.index_lt hα))) b,
      (M.extend _ hb).extend _ (res_gen hC (C.index_lt (hl.two.symm ▸ hα))) =
        (M.extend _ (res_gen hG (B.index_lt hα))).extend _ hb' ∧
      C.rel (hl.two.symm ▸ hα) (C.res G α) = B.rel hα (B.res G α) := by
  have hα' : α ∈ aleph2In (M.extend _ hb).carrier := hl.two.symm ▸ hα
  have hr : C.res G α = B.res G α := by
    have hs : M.carrier ⊆ (M.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
    exact congrArg (fun F : ZFSet.{u} ↦ {p | p ∈ G ∧ p ∈ F})
      (fsDomain_eq_of_subset hs hl.one (trans aleph2In_mem hα))
  have hK : IsGeneric (C.poset (C.index_lt hα')) (B.res G α) := hr ▸ res_gen hC _
  obtain ⟨hK', hb', he, hrel⟩ := hl.stage hα' hK
  exact ⟨hb', (extend_eq _ hK hr).trans he, (congrArg _ hr).trans hrel⟩

variable (h : Stages B S)

include h

/-- The lift does not change when a bounded set of ordinals first occurs. -/
theorem initial_iff (hα : α ∈ aleph2In M.carrier) {x δ : ZFSet.{u}}
    (hδ : δ ∈ aleph1In M.carrier) (hx : x ⊆ δ) :
    x ∈ St hC (C.index_lt (hl.two.symm ▸ hα)) ↔ x ∈ St hG (B.index_lt hα) := by
  obtain ⟨hb', he, -⟩ := hl.stage_res hG hC hα
  have ha := B.index_lt hα
  have hK := res_gen hG ha
  have hs := ground_subset hG ha hS
  have ht' := stage_souslin B.mem B.func h hS ht ha hK
  have hδ' : δ ∈ aleph1In (St hG ha) := (aleph1_st hG ha).symm ▸ hδ
  unfold St
  rw [he]
  exact ⟨fun hx' ↦ souslinTree_subset_mem _ hs ht' hb' hx'
    (trans aleph1In_mem hδ') (isCountableIn_of_mem_aleph1In hδ') hx,
      fun hx' ↦ subset_genericExtension _ hb'.one_mem hx'⟩

/-- The data along all pairs of branches are unchanged. -/
theorem dataSet_eq (d c s r : ZFSet.{u}) :
    dataSet (M.extend _ hb) d c (gs (G := G) C.index_top) s r =
      dataSet M d c (gs (G := G) B.index_top) s r := by
  have hsub : M.carrier ⊆ (M.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  have hgs : gs (G := G) C.index_top = gs (G := G) B.index_top := by
    ext p
    rw [mem_gs hC, mem_gs hG, hl.two]
    exact and_congr_right fun _ ↦ iff_of_eq (congrArg (fun F : ZFSet.{u} ↦ p ∈ F)
      (fsDomain_eq_of_subset hsub hl.one aleph2In_mem))
  unfold dataSet
  rw [hl.one]
  ext z
  rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
  refine exists_congr fun δ ↦ and_congr_right fun hδ ↦ exists_congr fun n ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ not_congr (iff_congr ?_ Iff.rfl)
  unfold DataAt
  refine exists_congr fun a ↦ (and_congr
    (iff_of_eq (congrArg (fun z ↦ a ∈ z) hl.two)) Iff.rfl).trans
    (and_congr_right fun ha ↦ and_congr ?_ ?_)
  · have sub (x : ZFSet.{u}) : x ∩ δ ⊆ δ := fun _ h ↦ (ZFSet.mem_inter.mp h).2
    have subO (x : ZFSet.{u}) : x ∩ δ ⊆ aleph1In M.carrier := fun _ h ↦
      mem_aleph1_trans (sub x h) hδ
    have ha' : a ∈ aleph2In (M.extend _ hb).carrier := hl.two.symm ▸ ha
    rw [isLevel_iff hC C.index_top (C.index_lt ha') (C.index_subset (C.index_lt ha'))
      (hl.one.symm ▸ subO s) (hl.one.symm ▸ subO r),
      isLevel_iff hG B.index_top (B.index_lt ha) (B.index_subset (B.index_lt ha))
        (subO s) (subO r)]
    have eq (x : ZFSet.{u}) := fun β (hβ : β ∈ aleph2In M.carrier) ↦
      hl.initial_iff hG hC h hβ hδ (sub x)
    refine and_congr Iff.rfl (and_congr (eq s _ ha) (and_congr (eq r _ ha) ?_))
    refine forall₂_congr fun β hβ ↦ imp_congr_right fun _ ↦ not_congr ?_
    have hβ' := isOrdinal_aleph2In.isTransitive _ ha hβ
    exact and_congr (eq s _ hβ') (eq r _ hβ')
  unfold BitAt
  rw [hgs, hl.two, hl.one, cohen_eq hl.one]

end TopologyByExample.Forcing.Book.IsLift
