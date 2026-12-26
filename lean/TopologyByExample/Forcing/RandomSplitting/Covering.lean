/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IndependentSplitting.LastModel
public import TopologyByExample.Forcing.EfimovTree.Reduce
public import TopologyByExample.Forcing.RandomSplitting.Branch
public import TopologyByExample.Forcing.RandomSplitting.CodingBook
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.EfimovTree.Refl
import TopologyByExample.Forcing.RandomSplitting.Linked

/-!
# The independent splitting principle and coding

All iterands of the iteration with coding are twists of tables of the ground model, so they preserve
the uniform covering property. Hence the independent splitting principle holds in the last model.

* `IsCodingSetup.stationaryCoveringIn_dataSet`: the covering property along each branch, for the
  indexing and the data of the iteration;
* `IsCodingSetup.independentSplittingIn`: the independent splitting principle;
* `IsCodingSetup.exists_isNodeModel`: the iteration has the properties which are used for the system
  of nodes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.EfimovTree CccPrecaliber
open Runs

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] {B : Book M} {G : Set ZFSet.{u}}
  {e d c raw C L D a b s r : ZFSet.{u}}

namespace IsCodingSetup

variable (S : IsCodingSetup M V e d c raw C L D) (hB : IsCodingBook raw C L D B)
  (hV : CHIn V) (hG : IsGeneric (B.poset B.index_top) G)
include S hB hV

/-- The uniform covering property for the data along the branches of a limit stage holds at all
later stages before `ω₂`. -/
theorem strongIn (hb : b ∈ aleph2In M.carrier) : ∀ (a : ZFSet.{u}) (ha : a ∈ b), IsLim a →
    ∀ s ∈ St hG (B.index_of_mem (B.index_lt hb) ha),
    ∀ r ∈ St hG (B.index_of_mem (B.index_lt hb) ha), s ⊆ aleph1In M.carrier →
    r ⊆ aleph1In M.carrier → StrongIn M.carrier (St hG (B.index_lt hb)) e
      (dataSet M d c (gs (G := G) B.index_top) s r) := by
  induction b using ZFSet.inductionOn with
  | h b ih =>
  intro a ha hla s hsa r hra hs hr
  have hbi := B.index_lt hb
  have ho := B.index_ordinal hbi
  have hmem {x : ZFSet.{u}} (hx : x ∈ b) : x ∈ aleph2In M.carrier := B.index_subset hbi hx
  have ha2 := hmem ha
  have hdat := dataSet_mem_succ hG S.blocks S.code ha2 hla hs hr hsa hra
  rcases isLim_or_succ ho with hl | ⟨q, hqb, rfl⟩
  · exact limit_strongIn hG hb hl (hl a ha) S.indexing S.e_mem hdat fun ξ hξ haξ ↦
      ih ξ hξ (hmem hξ) a ((B.index_ordinal (B.index_of_mem hbi hξ)).isTransitive _ haξ
        (ZFSet.mem_insert _ _)) hla s hsa r hra hs hr
  have hq := hmem hqb
  have hqi := B.index_lt hq
  have hqs : a ⊆ q := by
    rcases ZFSet.mem_insert_iff.mp ha with rfl | h
    · exact fun _ h ↦ h
    · exact B.subset_of_mem hqi h
  have hsq := st_mono hG hqi (B.index_lt ha2) hqs hsa
  have hrq := st_mono hG hqi (B.index_lt ha2) hqs hra
  rcases isLim_or_succ (B.index_ordinal hqi) with hl | ⟨p, hpq, rfl⟩
  · exact cohenStep_strongIn hG S.indexing S.e_mem S.blocks S.code hq hl (S.good hB hq)
      (S.cohenAt hB hq hl) (fun a ha _ ↦ ⟨S.good hB ha, S.centredAt hB hG ha, S.cohenAt hB ha⟩)
        hs hr hsq hrq fun a ha hla hsa hra ↦ ih q hqb hq a ha hla s hsa r hra hs hr
  -- the step after a successor stage
  have haq : a ∈ insert p p := by
    rcases ZFSet.mem_insert_iff.mp ha with rfl | h
    exacts [(not_isLim_succ hla).elim, h]
  have hc := ih _ hqb hq a haq hla s hsa r hra hs hr
  have hO := aleph1_st hG hqi
  have hN := ground_subset hG hqi
  have hX := isGenExt_succ hG hq (S.good hB hq)
  have hdat' : dataSet M d c (gs (G := G) B.index_top) s r ∈ St hG hqi := by
    refine st_mono hG hqi (B.index_succ ha2) (fun x hx ↦ ?_) hdat
    exact (ZFSet.mem_insert_iff.mp hx).elim (· ▸ haq) (hqs ·)
  obtain ⟨L', D', k, z, hT, hD, v, hv, hR⟩ := S.exists_twist (N := St hG hqi)
    (hB _ hq _ (res_gen hG hqi)) hN (gs_mem hG hqi)
  rw [hR, S.aleph1] at hX
  have hOV := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have hD' := hN (S.ground hT.D_mem)
  have hP := powersetIn_mem hw
  exact hX.strongIn_of_linked hN hO (hO.symm ▸ S.indexing) (hN S.e_mem) hdat' hc
    (hT.jointlyLinked hD) (pull_mem (hN (S.ground hOV)) hD' hv (hN (S.ground hT.c_mem)) omega_mem)
      (pull_mem (hN (S.ground hOV)) hD' hv (hN (S.ground hT.z_mem)) (hN (S.ground hP)))
        (S.ground hP) (S.aleph1.symm ▸ HasInjectionIn.in_larger_model hV S.ground)
          (S.ground (b3FinSubsetsIn_mem hw))
            ((b3_hasInjectionIn_finSubsetsIn hw hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
              isCountableIn_omega).in_larger_model S.ground) (S.ground avoidRel_mem)

/-- The covering property in the last model, for the indexing and the data of the iteration. -/
theorem stationaryCoveringIn_dataSet (hs : s ∈ St hG B.index_top) (hsO : s ⊆ aleph1In M.carrier)
    (hr : r ∈ St hG B.index_top) (hrO : r ⊆ aleph1In M.carrier) :
    StationaryCoveringIn (St hG B.index_top) e
      (dataSet M d c (gs (G := G) B.index_top) s r) := by
  have hO := aleph1_st hG B.index_top
  intro A hA hAs
  obtain ⟨a, ha, hl, hsa, hra, hAa⟩ := exists_limit_stage_mem hG hs hr hA hsO hrO (hO ▸ hAs.1)
  have hi := B.index_succ ha
  have hO' := aleph1_st hG hi
  have hm := st_mono hG B.index_top hi (B.index_subset hi)
  have hc := (S.strongIn hB hV hG (succ_mem_aleph2In ha) a (ZFSet.mem_insert _ _)
    hl s hsa r hra hsO hrO).stationaryCoveringIn (ground_subset hG hi) (hO'.symm ▸ S.indexing)
  have h1 : aleph1In (St hG B.index_top) = aleph1In (St hG hi) := hO.trans hO'.symm
  obtain ⟨F, hF, h2⟩ := hc A (st_mono hG hi (B.index_lt ha)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hAa) (isStationaryIn_down hm h1 hAs (fun _ h ↦ h)
      (h1 ▸ hAs.1))
  exact ⟨F, covering_up hm h1 hF h2⟩

/-- **The independent splitting principle holds in the last model of the iteration with coding.** -/
theorem independentSplittingIn : IndependentSplittingIn (M.extend _ hG).carrier := by
  rw [← st_top hG]
  have hN := ground_subset hG B.index_top
  have hO := aleph1_st hG B.index_top
  refine ⟨e, hN S.e_mem, hO.symm ▸ S.indexing, dataGraph M (St hG B.index_top) d c
    (gs (G := G) B.index_top), dataGraph_mem hN (gs_mem hG B.index_top) (hN S.blocks.mem)
      (hN S.code.mem), fun s hs hsO r hr hrO h _ hh ↦ ?_⟩
  rw [hO] at hsO hrO hh
  have hh := (isBranchSet_dataGraph hN hs hr hsO hrO).mp hh
  exact coveringIn_congr hO (fun δ hδ n hn ↦
    (isDataSet_dataSet δ hδ n hn).trans (hh δ hδ n hn).symm)
      (S.stationaryCoveringIn_dataSet hB hV hG hs hsO hr hrO)

omit hV in
/-- The iteration with coding has the properties which are used for the system of nodes. The
numbering is the indexing of the iteration. -/
theorem exists_isNodeModel (hCH : CHIn M.carrier) : ∃ I, IsNodeModel hG I d c ∧
    ∀ b ∈ aleph1In M.carrier, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ e := by
  obtain ⟨I, hI, hIn, hIe⟩ := exists_isNumbering S.indexing aleph1In_mem S.e_mem
    fun b hb c hc ↦ mem_aleph1_trans hc hb
  exact ⟨I, ⟨S.blocks, hIn, hI, S.code.mem, fun β hβ ↦
    stepAt_of_centredAt hG hβ (S.good hB hβ) (S.centredAt hB hG hβ), fun β hβ ↦
      chIn_stage hCH B hβ (res_gen hG (B.index_lt hβ)), fun β hβ hl ↦
        let ⟨H, h₁, h₂, h₃⟩ := isGenExt_cohen hG S.code hβ (S.good hB hβ) (S.cohenAt hB hβ hl)
        ⟨H, h₁, h₂, h₃ d S.blocks⟩⟩, hIe⟩

end IsCodingSetup

end TopologyByExample.IndependentSplitting
