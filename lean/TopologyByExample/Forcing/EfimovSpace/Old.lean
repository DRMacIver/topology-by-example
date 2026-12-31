/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Claim
public import TopologyByExample.Forcing.EfimovSpace.BranchLift
public import TopologyByExample.Forcing.IndependentSplitting.Recover
import TopologyByExample.Forcing.SouslinExtension.Sequences

/-!
# Which sequences require the old ultrafilter hypothesis?

A sequence of generated traces without a positive column in the branch
extension was already present after the Cohen step. Its branch is older
still, since the Cohen order adds no new branches through old trees.
The ultrafilter property selected before lifting therefore applies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book HechlerSouslin

variable {M : CTM.{u}} {B : Book M} {G b : Set ZFSet.{u}} {S α U s Y θ : ZFSet.{u}}
  {E : Setup M} (hG : IsGeneric (B.poset B.index_top) G)

/-- To read the data in the stage after a limit it suffices that all countable
prefixes belong to the limit stage. -/
theorem isBranchSet_of_initial (hα : α ∈ aleph2In M.carrier) (hl : IsLim α)
    (hs : s ⊆ aleph1In M.carrier)
    (hi : ∀ δ ∈ aleph1In M.carrier, s ∩ δ ∈ St hG (B.index_lt hα)) :
    IsBranchSet (aleph1In M.carrier)
      (dataGraph M (St hG (B.index_succ hα)) E.d E.c (gs (G := G) (B.index_succ hα)))
      s ∅ (dataSet M E.d E.c (gs (G := G) B.index_top) s ∅) := by
  intro δ hδ n hn
  have ha := B.index_lt hα
  have hs' := inter_sub (δ := δ) hs
  have hmem := hi δ hδ
  have hm := st_mono hG (B.index_succ hα) ha (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
  have h := (isBranchSet_dataGraph (ground_subset hG (B.index_succ hα))
    (hm hmem) (empty_mem _) hs' (ZFSet.empty_subset _)).mpr
      (isDataSet_dataSet (d := E.d) (c := E.c) (g := gs (G := G) (B.index_succ hα)))
  rw [dataSet_eq hG (B.index_succ hα) hs' (ZFSet.empty_subset _)
    fun _ ↦ exists_isLevel_inter hG ha hl hs' (ZFSet.empty_subset _) hmem (empty_mem _)] at h
  specialize h δ hδ n hn
  have he : (s ∩ δ) ∩ δ = s ∩ δ := ZFSet.ext fun x ↦
    ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦ ZFSet.mem_inter.mpr
      ⟨h, (ZFSet.mem_inter.mp h).2⟩⟩
  rw [isDataSet_dataSet δ hδ n hn, he] at h
  rw [isDataSet_dataSet δ hδ n hn]
  tauto

variable {hS : S ∈ M.carrier} {ht : IsBinarySouslinTreeIn M.carrier S}
  {hb : IsGeneric (souslinTreePoset S hS ht) b} {C : Book (M.extend _ hb)}
  (hC : IsGeneric (C.poset C.index_top) G) (hlift : B.IsLift hb C) (hst : Stages B S)

include hst in
/-- The old model suffices for each sequence without an ultrafilter limit. -/
theorem IsStageBase.recover (hα : α ∈ aleph2In M.carrier) (hl : IsLim α)
    (hU : U ∈ St hG (B.index_succ hα))
    (hu : IsStageBase M (St hG (B.index_succ hα)) E.e E.d E.c
      (gs (G := G) (B.index_succ hα)) α U)
    (hnb : NoBranchAt hG hα)
    (hs : s ⊆ aleph1In M.carrier) (hsa : s ∈ St hC (C.index_lt (hlift.two.symm ▸ hα)))
    (hθ : θ ∈ aleph1In M.carrier) (hY : Y ∈ St hC (C.index_succ (hlift.two.symm ▸ hα)))
    (hys : Y ⊆ ZFSet.prod ZFSet.omega (aleph1In M.carrier))
    (hgen : ∀ j ∈ ZFSet.omega.{u}, ∃ d ∈ θ, GeneratedTrace (aleph1In M.carrier) E.e
      (dataSet M E.d E.c (gs (G := G) B.index_top) s ∅) d {x | ZFSet.pair j x ∈ Y})
    (hn : ¬∃ β ∈ aleph1In M.carrier, ∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j β ∈ Y) :
    Y ∈ St hG (B.index_succ hα) ∧ HasAlternatives (St hG (B.index_succ hα)) E.e
      (dataSet M E.d E.c (gs (G := G) B.index_top) s ∅) U := by
  have hi := B.index_succ hα
  have h1 := aleph1_st hG hi
  have hN := ground_subset hG hi
  have happ (δ) (hδ : δ ∈ aleph1In M.carrier) : s ∩ δ ∈ St hG (B.index_lt hα) :=
    (hlift.initial_iff hG hC hst hα hδ (fun _ h ↦ (ZFSet.mem_inter.mp h).2)).mp
      (inter_mem hsa (ground_subset hC _
        (TransitiveModel.trans aleph1In_mem (hlift.one.symm ▸ hδ))))
  obtain ⟨hb', he, -⟩ := hlift.stage_res hG hC (succ_mem_aleph2In hα)
  have ht' := stage_souslin B.mem B.func hst hS ht hi (res_gen hG hi)
  have small {Z A : ZFSet.{u}} (hz : Z ∈ St hC (C.index_succ (hlift.two.symm ▸ hα)))
      (hA : A ∈ St hG hi) (hc : IsCountableIn (St hG hi) A) (h : Z ⊆ A) : Z ∈ St hG hi := by
    unfold St at hz
    rw [he] at hz
    exact souslinTree_subset_mem _ (hN hS) ht' hb' hz hA hc h
  have hw := omega_mem (M := St hG hi)
  have hmiss (β) (hβ : β ∈ aleph1In M.carrier) :
      ∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j β ∉ Y := by
    have hβ' := ground_subset hC (C.index_succ (hlift.two.symm ▸ hα))
      (TransitiveModel.trans aleph1In_mem (hlift.one.symm ▸ hβ))
    let X := ZFSet.sep (fun j ↦ ZFSet.pair j β ∈ Y) ZFSet.omega
    have hx := small (Z := X) (sep_mem_of_definable (by tvdef) omega_mem) hw
      isCountableIn_omega ZFSet.sep_subset
    obtain ⟨D, hD, h | h⟩ := hu.ultra.decides X hx
    · exact (hn ⟨β, hβ, D, hD, fun j hj ↦ (ZFSet.mem_sep.mp (h j hj)).2⟩).elim
    exact ⟨D, hD, fun j hj h' ↦ h j hj (ZFSet.mem_sep.mpr ⟨(hu.ultra.infinite D hD).1 hj, h'⟩)⟩
  have hy (δ) (hδ : δ ∈ aleph1In M.carrier) :
      Y ∩ ZFSet.prod ZFSet.omega δ ∈ St hG hi := by
    have hd := trans (aleph1In_mem (M := M.carrier)) hδ
    exact small (inter_mem hY (prod_mem omega_mem (ground_subset hC _
      (TransitiveModel.trans aleph1In_mem (hlift.one.symm ▸ hδ))))) (prod_mem hw (hN hd))
      (isCountableIn_prod hw (hN hd) isCountableIn_omega
        (isCountableIn_of_mem_aleph1In (h1.symm ▸ hδ))) fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hg := dataGraph_mem hN (gs_mem hG hi) (hN E.blocks.mem) (hN E.code.mem)
  have hbr := isBranchSet_of_initial (E := E) hG hα hl hs happ
  have hm := st_mono hG hi (B.index_lt hα) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
  obtain ⟨hs', hY'⟩ := mem_of_generated_misses (h1.symm ▸ E.indexing) (hN E.e_mem) hg hU
    hu.ultra (h1.symm ▸ hs) (h1.symm ▸ hbr) (h1.symm ▸ hθ) (h1.symm ▸ hys)
    (h1.symm ▸ hgen) (h1.symm ▸ hmiss) fun δ hδ ↦
      ⟨hm (happ δ (h1 ▸ hδ)), hy δ (h1 ▸ hδ)⟩
  have ho := hnb s hs hs' fun δ hδ ↦ ⟨_, happ δ hδ, fun _ h ↦
    ZFSet.mem_inter.trans (and_iff_left h)⟩
  exact ⟨hY', hu.data_alternatives hG hα hl hs (ZFSet.empty_subset _) ho (empty_mem _)⟩

end TopologyByExample.IndependentSplitting
