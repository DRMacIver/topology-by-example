/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Transfer
public import TopologyByExample.Forcing.HechlerSouslin.Lift
public import TopologyByExample.Forcing.Sorted.TreeWitness
import TopologyByExample.Forcing.Sorted.Colour

/-!
# A sorted iteration on either side of a branch

Before adding the branch, the product test ensures preservation of the
tree and bookkeeping gives filters for colourings. With the branch added
first, the orders are still sorted or avoiding orders and the Cohen
stages are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel IndependentSplitting CoherentTree HechlerSouslin Sorted

/-- Local requirements for an iteration preserving a tree. -/
abbrev TreeSteps {M : CTM.{u}} (E : Setup M) (S : ZFSet.{u}) (B : Book M) :=
  SortedSteps E true B (avoiding E) (SomeSet AdmitsSort) S

variable {M : CTM.{u}} {E : Setup M} {S : ZFSet.{u}} {B : Book M} (h : TreeSteps E S B)

include h

theorem TreeSteps.sorted :
    SortedSteps E true B (avoiding E) (SomeSet WithSort) ZFSet.omega :=
  ⟨h.lim, fun α hα hl ↦ (h.succ α hα hl).imp_left fun ⟨e, h⟩ ↦
    ⟨e, fun K hK ↦ withSort_of_admitsSort (h K hK)⟩⟩

theorem TreeSteps.stages : Stages B S := by
  intro α hα _
  refine or_iff_not_imp_left.mpr fun hn K hK Q hP hR ↦ ?_
  rcases h.sort_or_centring hα hK with ⟨-, hs⟩ | ⟨_, _, hc⟩
  · exact (hn fun J hJ ↦ let ⟨_, _, ha⟩ := hs J hJ; ha.1).elim
  exact hc.isSigmaCentredIn hP hR

variable (hS : S ∈ M.carrier) (ht : IsBinarySouslinTreeIn M.carrier S)

local notation "T" => souslinTreePoset S hS ht

/-- The only filters required by the coherent tree proof are for sorted orders. -/
theorem TreeSteps.noTree (hc : Coherent S) (hu : B.SchedulesNames (SomeSet AdmitsSort) S)
    {G b} (hG : IsGeneric (B.poset B.index_top) G)
    (hb : IsGeneric ((T).after hG) b) :
    ¬ ExistsBinarySouslinTreeIn ((M.extend _ hG).extend _ hb).carrier := by
  have hN : S ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hS
  have ht' := stage_souslin B.mem B.func h.stages hS ht B.index_top hG
  refine noTree_of_colour (M.extend _ hG) hN ht' hc (fun X D hx hd ho hi hp htr ↦ ?_) hb
  exact hasFiltersFor_tree hu hS
    (fun _ hα _ hK ↦ stage_souslin B.mem B.func h.stages hS ht (B.index_lt hα) hK)
    hG (hasInjectionIn_colourPoset hi) hp htr (exists_isSorted_colourPoset hx hd ho hi)

/-- Transfer the local hypotheses to the iteration over the branch. -/
theorem TreeSteps.lift {b : Set ZFSet.{u}} (hb : IsGeneric T b) :
    ∃ C : Book (M.extend _ hb), B.IsLift hb C ∧ ∃ E' : Setup (M.extend _ hb),
      SortedSteps E' true C (avoiding E') (SomeSet WithSort) ZFSet.omega := by
  obtain ⟨C, hl, hg⟩ := h.stages.exists_lift hS ht (fun _ ↦ h.sorted.good) hb
  have hsub : M.carrier ⊆ (M.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  refine ⟨C, hl, E.over hsub hl.one hl.two, fun α hα ha K hK ↦ ?_, fun α hα ha ↦ ?_⟩
  · obtain ⟨hK', -, -, he⟩ := hl.stage hα hK
    change IsCohenOrder _ E.c _
    unfold IsCohenOrder
    rw [he, hl.one, cohen_eq hl.one]
    exact h.lim α _ ha K hK'
  rcases h.sorted.succ α (hl.two ▸ hα) ha with ⟨-, hs⟩ | ⟨F, hF, hc⟩
  · refine .inl ⟨rfl, fun K hK ↦ ?_⟩
    obtain ⟨hK', hb', he, hr⟩ := hl.stage hα hK
    have hcc := (C.good_iff hα).mp (hg α hα) K hK
    change SomeSet WithSort ((M.extend _ hb).extend _ hK).carrier
      (FSBook.env (C.rel hα K) (aleph1In (M.extend _ hb).carrier) _)
    have h1 := ccc_aleph1In_eq _ _ (fsIter_hasCCC _ C.mem C.func _ (C.index_lt hα)) hK
    rw [he, hl.one] at h1
    rw [he, hr, hl.one] at hcc ⊢
    exact withSort_over (subset_genericExtension _ hb'.one_mem)
      (subset_genericExtension _ hK'.one_mem aleph1In_mem) h1 hcc (hs K hK')
  refine .inr ⟨F, fsNicePreorders_mono hsub hl.one hl.two hF, fun K hK ↦ ?_⟩
  obtain ⟨hK', hb', he, hr⟩ := hl.stage hα hK
  have hS' := subset_genericExtension _ hK'.one_mem hS
  have ht' := stage_souslin B.mem B.func h.stages hS ht _ hK'
  obtain ⟨e, hE, hcp⟩ := hc K hK'
  have hev : fsEvalRel (M.extend _ hb).carrier F
      (genericSet (C.poset (C.index_lt hα)) K) =
      fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt (hl.two ▸ hα))) K) := by
    unfold fsEvalRel
    rw [hl.poset _ (B.index_lt (hl.two ▸ hα)) _, hl.one]
    rfl
  change ∃ e ∈ ((M.extend _ hb).extend _ hK).carrier,
    Avoid.IsCopy (Avoid.small ((M.extend _ hb).extend _ hK).carrier E.fam
      (fsEvalRel _ F (genericSet (C.poset (C.index_lt hα)) K))) (C.rel hα K)
      (aleph1In (M.extend _ hb).carrier) e
  rw [he, hr, hl.one, hev]
  refine ⟨e, subset_genericExtension _ hb'.one_mem hE, ?_⟩
  erw [Avoid.small_souslinTree _ hS' ht' hb']
  exact hcp

end TopologyByExample.Forcing.EfimovSpace
