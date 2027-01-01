/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.Real
public import TopologyByExample.Forcing.TraceForest.Schedule
import TopologyByExample.Forcing.Iteration.CaptureFamilies
import TopologyByExample.Forcing.HechlerSplitting.Matched
import TopologyByExample.Forcing.HechlerSplitting.Shift
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Hit

/-!
# The generic colouring and the covering number

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open Book

variable {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U]
  {O R T π H : ZFSet.{u}}

/-- Reading the assigned colours on the generic filter gives a total colouring. -/
theorem Assigns.coloured (h : Assigns O R T π) (hπ : π ∈ V) (ho : O ∈ V)
    (hu : V ⊆ U) (hg : Hechler.IsGenericSet V O R H) (hh : H ∈ U) :
    ∃ Y ∈ U, (∀ x ∈ O, ∃ n ∈ ZFSet.omega, ZFSet.pair n x ∈ Y) ∧
      ∀ n ∈ ZFSet.omega, ∀ x ∈ O, ∀ y ∈ O, ZFSet.pair n x ∈ Y →
        ZFSet.pair n y ∈ Y → ZFSet.pair x y ∉ T := by
  have hπu := hu hπ
  let Y := ZFSet.pairSep (fun n x ↦ ∃ a ∈ H, ZFSet.pair x n ∈ apply π a) ZFSet.omega O
  have hy : Y ∈ U := pairSep_mem (by zfdef) omega_mem (hu ho)
  refine ⟨Y, hy, fun x hx ↦ ?_, fun n hn x hx y hy hnx hny ↦ ?_⟩
  · have hx' := trans ho hx
    let D := ZFSet.sep (fun a ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ apply π a) O
    have hd : D ∈ V := sep_mem_of_definable (by zfdef) ho
    obtain ⟨a, ha, he⟩ := hg.meets D hd fun b hb ↦ by
      obtain ⟨a, ha, hab, he⟩ := h.1 _ hx _ hb
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ha, he⟩, hab⟩
    obtain ⟨-, n, hn, he⟩ := ZFSet.mem_sep.mp he
    exact ⟨_, hn, ZFSet.mem_pairSep.mpr ⟨_, hn, _, hx, rfl, a, ha, he⟩⟩
  obtain ⟨_, -, _, -, he, a, ha, hxa⟩ := ZFSet.mem_pairSep.mp hnx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨_, -, _, -, he, b, hb, hyb⟩ := ZFSet.mem_pairSep.mp hny
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨c, hc, hca, hcb⟩ := hg.dir _ ha _ hb
  exact h.2 _ (hg.sub ha) _ (hg.sub hb) _ hx _ hy _ hn hxa hyb ⟨_, hg.sub hc, hca, hcb⟩

variable {M : CTM.{u}} {A : ZFSet.{u}} {B : Book M} {G : Set ZFSet.{u}}

/-- A late Cohen stage adds a real missing any given small family of trees. -/
theorem Schedule.not_covering (h : Schedule B A) (hg : IsGeneric (B.poset B.index_top) G) :
    ¬ MeagreCoveringEqAleph1In (M.extend _ hg).carrier := by
  rintro ⟨F, hf, hi, hn, hc⟩
  obtain ⟨α, hα, hF⟩ := fsIter_aleph1_subset_stage M B.mem B.func rndBinSeqs_mem
    (hasInjectionIn_trans rndBinSeqs_mem omega_mem aleph1In_mem isCountableIn_rndBinSeqs
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hg hf
    (fun T ht ↦ (mem_powersetIn rndBinSeqs_mem).mpr ⟨trans hf ht, (hn T ht).1⟩) hi
  obtain ⟨β, hβ, hs, ho⟩ := (ProperIteration.exists_even_odd (M := M) hα).2
  have hb := B.index_lt hβ
  have hsub := B.subset_of_mem B.index_top hβ
  have hk := res_generic B.index_top hb hsub hg
  have hmono := stage_mono hb (B.index_lt hα) hs hk
    (res_generic B.index_top (B.index_lt hα) (B.subset_of_mem B.index_top hα) hg)
  obtain ⟨⟨π, hπ, hR⟩, -⟩ := h.odd β hβ ho _ hk
  have hbase := subset_ext hb hk
  have := ext_model hb hk
  have := ext_model B.index_top hg
  obtain ⟨x, hx, ha⟩ := hR.exists_real (hbase hπ) (hbase aleph1In_mem)
    (ext_res_subset B.index_top hb hsub hg) (coord_generic B.index_top hg hβ (h.good hβ))
    (coord_mem_ext B.index_top hg hβ)
  obtain ⟨T, ht, he⟩ := hc x hx
  exact ha T (hmono (hF T ht)) (hn T ht) he

end TopologyByExample.Forcing.TraceForest
