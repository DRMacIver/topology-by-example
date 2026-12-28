/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.CohenStep
public import TopologyByExample.Forcing.IndependentSplitting.DiamondStage
public import TopologyByExample.Forcing.IndependentSplitting.Guess
public import TopologyByExample.Forcing.IndependentSplitting.Ideals
public import TopologyByExample.Forcing.IndependentSplitting.StageBook

/-!
# The covering property at the stages of the iteration

Let `s` and `r` be sets of countable ordinals which belong to a limit stage `a`. The data along the
branch `(s, r)` belong to the next stage. By induction, the covering property for these data holds
at all later stages before `ω₂`. At the stage after a limit stage `b`, the diamond principle gives a
base of an ultrafilter which gives limits to the sequences of traces along all branches of `b`, so
that the iterand is the Laver-Prikry poset of such a base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber

/-! ### The function on the nodes of the tree -/

section Graph

variable {M : CTM.{u}} {N : Set ZFSet.{u}} [TransitiveModel N] {d c g s r h : ZFSet.{u}}

/-- The data of all pairs of a model, as a set. -/
noncomputable def dataGraph (M : CTM.{u}) (N : Set ZFSet.{u}) [TransitiveModel N]
    (d c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ δ ∈ aleph1In M.carrier, ∃ x ∈ powersetIn N (aleph1In M.carrier),
    ∃ y ∈ powersetIn N (aleph1In M.carrier), ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
      z = ZFSet.pair (ZFSet.pair δ (ZFSet.pair x y)) n ∧ DataAt M d c g x y δ n)
    (ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod (powersetIn N (aleph1In M.carrier))
      (powersetIn N (aleph1In M.carrier)))) ZFSet.omega)

theorem dataGraph_mem (hN : M.carrier ⊆ N) (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N) :
    dataGraph M N d c g ∈ N := by
  have h1 := definable_lives hN hg
  have h3 := hN (aleph1In_mem (M := M.carrier))
  have h4 := hN (aleph2In_mem (M := M.carrier))
  have h5 := hN (cohen_mem (N := M.carrier))
  have h6 := definable_isLim (N := N)
  have h7 := one_mem N
  have h8 := powersetIn_mem h3
  have h9 := prod_mem (prod_mem h3 (prod_mem h8 h8)) (omega_mem (M := N))
  refine sep_mem_of_definable ?_ h9
  unfold DataAt IsLevel BitAt
  generalize powersetIn N (aleph1In M.carrier) = P at *
  generalize aleph1In M.carrier = O, aleph2In M.carrier = A, cohen M.carrier = Q at *
  tvdef [h1, h6]

/-- The branch sets of this function are the data sets. -/
theorem isBranchSet_dataGraph (hN : M.carrier ⊆ N) (hs : s ∈ N) (hr : r ∈ N)
    (hsO : s ⊆ aleph1In M.carrier) (hrO : r ⊆ aleph1In M.carrier) :
    IsBranchSet (aleph1In M.carrier) (dataGraph M N d c g) s r h ↔ IsDataSet M d c g s r h := by
  have hO := hN (aleph1In_mem (M := M.carrier))
  refine forall₂_congr fun δ hδ ↦ forall₂_congr fun n hn ↦ iff_congr Iff.rfl (not_congr
    (iff_congr ?_ Iff.rfl))
  have hi {x : ZFSet.{u}} (hx : x ∈ N) (hxO : x ⊆ aleph1In M.carrier) :
      x ∩ δ ∈ powersetIn N (aleph1In M.carrier) :=
    (mem_powersetIn hO).mpr ⟨inter_mem hx (trans hO hδ), inter_sub hxO⟩
  constructor
  · intro h
    obtain ⟨-, δ', -, x, -, y, -, n', -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · intro h
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ,
      ZFSet.pair_mem_prod.mpr ⟨hi hs hsO, hi hr hrO⟩⟩, hn⟩, δ, hδ, _, hi hs hsO, _, hi hr hrO,
        n, hn, rfl, h⟩

/-- All data sets of a branch code the same sets of numbers. -/
theorem IsDataSet.covering {e : ZFSet.{u}} (hO : aleph1In N = aleph1In M.carrier)
    (h1 : IsDataSet M d c g s r h) (h2 : StationaryCoveringIn N e (dataSet M d c g s r)) :
    StationaryCoveringIn N e h :=
  coveringIn_congr hO (fun δ hδ n hn ↦ (isDataSet_dataSet δ hδ n hn).trans (h1 δ hδ n hn).symm) h2

end Graph

/-! ### The induction -/

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}} {a b s r : ZFSet.{u}}
  (hB : IsBook S B) (hG : IsGeneric (B.poset B.index_top) G)

namespace IsBook

include hB

/-- If the covering property holds for the data along all branches of the limit stage `b`, then
there is a base of an ultrafilter as wanted. -/
theorem exists_isStageBase (hCH : CHIn M.carrier) (hdia : DiamondIn M.carrier)
    (hb : b ∈ aleph2In M.carrier) (hl : IsLim b)
    (hind : ∀ s ∈ St hG (B.index_lt hb), ∀ r ∈ St hG (B.index_lt hb), s ⊆ aleph1In M.carrier →
      r ⊆ aleph1In M.carrier → StationaryCoveringIn (St hG (B.index_succ hb)) S.e
        (dataSet M S.d S.c (gs (G := G) B.index_top) s r)) :
    ∃ U ∈ St hG (B.index_succ hb), IsStageBase M (St hG (B.index_succ hb)) S.e S.d S.c
      (gs (G := G) (B.index_succ hb)) b U := by
  have hi := B.index_succ hb
  have hs' : b ⊆ insert b b := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hO := aleph1_st hG (B.index_lt hb)
  have hO' := aleph1_st hG hi
  have hN := ground_subset hG hi
  have hm := st_mono hG hi (B.index_lt hb) hs'
  obtain ⟨H, hX, hH, -⟩ := isGenExt_cohen hG S.code hb (hB.good hb) (hB.cohenAt hb hl)
  obtain ⟨A, hA, k, hk, hAk⟩ := hX.exists_coinGuess hH (fun C hC hCc ↦ by
    obtain ⟨C₀, h1, h2, h3⟩ := exists_ground_club hG hi hC hCc
    exact ⟨C₀, ground_subset hG _ h1, (isClubIn_congr hO).mpr h2, h3⟩)
      (diamondIn_stage hG hb hdia) (S.blocks.up (ground_subset hG _) hO)
  have hg := dataGraph_mem hN (gs_mem hG hi) (hN S.blocks.mem) (hN S.code.mem)
  have hie : IsIndexing (aleph1In (St hG hi)) S.e := hO'.symm ▸ S.indexing
  obtain ⟨U, hU, h1, h2⟩ := exists_hasLimits (chIn_stage hCH B (succ_mem_aleph2In hb)
    (res_gen hG hi)) hie (hN S.e_mem) hg hm hA hk hAk
  refine ⟨U, hU, h1, fun s hs r hr hsO hrO hls hlr h hh hd ↦ ?_⟩
  have hsb := (lives_iff hG hi (B.index_lt hb) hs' hsO).mp hls
  have hrb := (lives_iff hG hi (B.index_lt hb) hs' hrO).mp hlr
  refine h2 s hsb r hrb h hh (by
    rw [hO']
    exact (isBranchSet_dataGraph hN hs hr hsO hrO).mpr hd) (hd.covering hO' ?_)
  rw [dataSet_eq hG hi hsO hrO fun δ hδ ↦
    exists_isLevel_inter hG (B.index_lt hb) hl hsO hrO hsb hrb hδ]
  exact hind s hsb r hrb hsO hrO

/-- The covering property for the data along the branches of a limit stage holds at all later stages
before `ω₂`. -/
theorem stationaryCoveringIn (hCH : CHIn M.carrier) (hdia : DiamondIn M.carrier)
    (hb : b ∈ aleph2In M.carrier) : ∀ (a : ZFSet.{u}) (ha : a ∈ b), IsLim a →
      ∀ s ∈ St hG (B.index_of_mem (B.index_lt hb) ha),
      ∀ r ∈ St hG (B.index_of_mem (B.index_lt hb) ha), s ⊆ aleph1In M.carrier →
      r ⊆ aleph1In M.carrier → StationaryCoveringIn (St hG (B.index_lt hb)) S.e
        (dataSet M S.d S.c (gs (G := G) B.index_top) s r) := by
  induction b using ZFSet.inductionOn with
  | h b ih =>
  intro a ha hla s hsa r hra hs hr
  have hbi := B.index_lt hb
  have ho := B.index_ordinal hbi
  have hmem {x : ZFSet.{u}} (hx : x ∈ b) : x ∈ aleph2In M.carrier := B.index_subset hbi hx
  have ha2 := hmem ha
  have hdat := dataSet_mem_succ hG S.blocks S.code ha2 hla hs hr hsa hra
  rcases isLim_or_succ ho with hl | ⟨q, hqb, rfl⟩
  · exact limit_stationaryCoveringIn hG hb hl (hl a ha) S.indexing S.e_mem hdat fun ξ hξ haξ ↦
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
  have ihq := ih q hqb hq
  -- the step after a limit stage
  have hstep {q : ZFSet.{u}} (hq : q ∈ aleph2In M.carrier) (hl : IsLim q)
      (ihq : ∀ (a : ZFSet.{u}) (ha : a ∈ q), IsLim a →
        ∀ s ∈ St hG (B.index_of_mem (B.index_lt hq) ha),
        ∀ r ∈ St hG (B.index_of_mem (B.index_lt hq) ha), s ⊆ aleph1In M.carrier →
        r ⊆ aleph1In M.carrier → StationaryCoveringIn (St hG (B.index_lt hq)) S.e
          (dataSet M S.d S.c (gs (G := G) B.index_top) s r)) :
      ∀ s ∈ St hG (B.index_lt hq), ∀ r ∈ St hG (B.index_lt hq), s ⊆ aleph1In M.carrier →
        r ⊆ aleph1In M.carrier → StationaryCoveringIn (St hG (B.index_succ hq)) S.e
          (dataSet M S.d S.c (gs (G := G) B.index_top) s r) := fun s hsq r hrq hs hr ↦
    cohenStep_stationaryCoveringIn hG S.indexing S.e_mem S.blocks S.code hq hl (hB.good hq)
      (hB.cohenAt hq hl) (fun a ha _ ↦ ⟨hB.good ha, hB.centredAt hG ha, hB.cohenAt ha⟩) hs hr hsq
        hrq fun a ha hla hsa hra ↦ ihq a ha hla s hsa r hra hs hr
  rcases isLim_or_succ (B.index_ordinal hqi) with hl | ⟨p, hpq, rfl⟩
  · exact hstep hq hl ihq s hsq r hrq hs hr
  -- the step after a successor stage
  have haq : a ∈ insert p p := by
    rcases ZFSet.mem_insert_iff.mp ha with rfl | h
    exacts [(not_isLim_succ hla).elim, h]
  have hp : p ∈ aleph2In M.carrier := B.index_subset hqi hpq
  have hap : a ⊆ p := by
    rcases ZFSet.mem_insert_iff.mp haq with rfl | h
    exacts [fun _ h ↦ h, B.subset_of_mem (B.index_lt hp) h]
  have hc := ihq a haq hla s hsa r hra hs hr
  have hO := aleph1_st hG hqi
  have hN := ground_subset hG hqi
  have hX := isGenExt_succ hG hq (hB.good hq)
  have hH := exists_filter_succ hG hq
  have hdat' : dataSet M S.d S.c (gs (G := G) B.index_top) s r ∈ St hG hqi := by
    refine st_mono hG hqi (B.index_succ ha2) (fun x hx ↦ ?_) hdat
    exact (ZFSet.mem_insert_iff.mp hx).elim (· ▸ haq) (hqs ·)
  have hie : IsIndexing (aleph1In (St hG hqi)) S.e := hO.symm ▸ S.indexing
  have hstage := hB _ hq _ (res_gen hG hqi)
  rw [← hO] at hX hH
  rcases isLim_or_succ (B.index_ordinal (B.index_lt hp)) with hl | ⟨m, -, rfl⟩
  · obtain ⟨U, hU, h1, h2, h3, h4, k, hk, hcp⟩ := hstage.of_succ_lim hl
    have hbase := h4 (hB.exists_isStageBase hG hCH hdia hp hl (hstep hp hl
      (ih p (ZFSet.mem_insert_of_mem _ hpq) hp)))
    have hsp := st_mono hG (B.index_lt hp) (B.index_lt ha2) hap hsa
    have hrp := st_mono hG (B.index_lt hp) (B.index_lt ha2) hap hra
    have hps : p ⊆ insert p p := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    have hlim := hbase.limits s hsq r hrq hs hr
      ((lives_iff hG hqi (B.index_lt hp) hps hs).mpr hsp)
      ((lives_iff hG hqi (B.index_lt hp) hps hr).mpr hrp) _ hdat' (by
        rw [← dataSet_eq hG hqi hs hr fun δ hδ ↦
          exists_isLevel_inter hG (B.index_lt hp) hl hs hr hsp hrp hδ]
        exact isDataSet_dataSet)
    rw [← hO] at hcp
    exact hX.copy_stationaryCoveringIn hH (isAssignments_dual hU h1 h2 h3) hcp hk
      (hlim.hasPositiveLimits hbase.ultra) hie (hN S.e_mem) hdat' hc
  · obtain ⟨F₀, -, h1, k, hk, hcp⟩ := hstage.of_succ_succ
    have hF₀ := (ZFSet.pair_mem_prod.mp (S.raw_func.1 h1)).2
    rw [← hO] at hcp
    exact hX.copy_stationaryCoveringIn hH (isAssignments_small (hN S.codes.B_mem)
      (fsEvalRel_mem_ext (N := St hG hqi) hN hF₀ (gs_mem hG hqi))) hcp hk
        (hasPositiveLimits_small hc hie) hie (hN S.e_mem) hdat' hc

end IsBook

end TopologyByExample.IndependentSplitting
