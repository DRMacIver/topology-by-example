/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.Book
public import TopologyByExample.Forcing.FilterLaver.Reflect
import TopologyByExample.Forcing.FilterLaver.Fill

/-!
# Sequential families are filled in the last model

Suppose that a finite support iteration of length `ω₂` over a model of GCH uses, for each name of a
family of `ℵ₁` sets of natural numbers and each closure test, a poset that fits this family at some
closed stage of uncountable cofinality. Then each sequential family in the last model has an
infinite pseudo-intersection: it is sequential at the closed stages, so its filter-Laver poset is
used at one of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver

open TransitiveModel OCAZFC MillerReflect PartitionForcing Book IndependentSplitting
  TrivialAutomorphisms

private theorem positiveOn_eq {o v w : ZFSet.{u}}
    (h : ∀ a ∈ o, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair a n ∈ v ↔ ZFSet.pair a n ∈ w) :
    PositiveOn o v = PositiveOn o w := by
  funext P
  exact propext (forall₂_congr fun a ha ↦ forall₂_congr fun k _ ↦ exists_congr fun n ↦
    and_congr_right fun hn ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ h a ha n hn)

theorem isSequentialIn_congr {N : Set ZFSet.{u}} {o v w : ZFSet.{u}}
    (h : ∀ a ∈ o, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair a n ∈ v ↔ ZFSet.pair a n ∈ w)
    (hs : IsSequentialIn N o v) : IsSequentialIn N o w := by
  obtain ⟨h1, h2, h3, h4⟩ := hs
  rw [positiveOn_eq h] at h1 h2 h3 h4
  exact ⟨h1, h2, h3, h4⟩

/-- **Filling.** If each name for a family is used at a closed stage for each test, then each
sequential family in the last model has an infinite pseudo-intersection. -/
theorem sequentialFamiliesFilledIn {M : CTM.{u}} (hGCH : GCHIn M.carrier) (B : Book M)
    (hbook : ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ P, ClosureTest M.carrier P →
      ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), CountablyBounded M.carrier α ∧
        ClosedFor P α ∧ AlwaysFits M B.mem B.func F₀ (apply B.f α) hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    SequentialFamiliesFilledIn (M.extend _ hG).carrier := by
  have hO := aleph1In_mem (M := M.carrier)
  have hOO := prod_mem hO hO
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  intro v hv hs
  rw [h1] at hs ⊢
  -- replace the family by a relation on `ω₁` and take a name
  have hw : ZFSet.sep (· ∈ v) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) ∈
      (M.extend _ hG).carrier := sep_mem_of_definable (by zfdef) (hMN hOO)
  have hvw (a) (ha : a ∈ aleph1In M.carrier) (n) (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair a n ∈ v ↔
      ZFSet.pair a n ∈ ZFSet.sep (· ∈ v) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :=
    (ZFSet.mem_sep.trans (and_iff_right
      (ZFSet.pair_mem_prod.mpr ⟨ha, omega_subset_aleph1In hn⟩))).symm
  suffices h : IsFilledIn (M.extend _ hG).carrier (aleph1In M.carrier)
      (ZFSet.sep (· ∈ v) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))) by
    obtain ⟨D, hD, hi, h⟩ := h
    refine ⟨D, hD, hi, fun a ha ↦ ?_⟩
    obtain ⟨k, hk, h⟩ := h a ha
    exact ⟨k, hk, fun n hn hkn hnD ↦ (hvw a ha n hn).mpr (h n hn hkn hnD)⟩
  have hs := isSequentialIn_congr hvw hs
  generalize hwe : ZFSet.sep (· ∈ v) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) = w
    at hw hs ⊢
  obtain ⟨F, hF, -, hFw⟩ := (fsFrame M.carrier).exists_name_of_subset B.mem B.func
    B.index_top (fsIter_hasCCC M B.mem B.func _ B.index_top) hG hw (hwe ▸ ZFSet.sep_subset)
  change fsEvalRel M.carrier F (genericSet (B.poset B.index_top) G) = w at hFw
  have hF' : F ∈ ocaNames M.carrier (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := hF
  obtain ⟨β, hβ, hsupp⟩ := exists_suppIn hOO (hasInjectionIn_card_prod_self hO
    isCardinalIn_aleph1In omega_subset_aleph1In) hF'
  -- the closed stage
  have hG' := res_self B.index_top hG
  have hst : St hG B.index_top = (M.extend _ hG).carrier := by
    change genericExtension _ _ _ = genericExtension _ _ _
    rw [hG']
  obtain ⟨P, hP, hPs⟩ := exists_closureTest_sequential hG hGCH (hst ▸ hMN hO) (hst ▸ hw)
    (hst ▸ hs)
  have hβM := trans aleph2In_mem hβ
  have hQ : ClosureTest M.carrier (fun x y ↦ ∀ i ∈ x, ∃ j ∈ y, β ∈ j) :=
    .of_bound (R := fun _ j ↦ β ∈ j) (by zfdef) fun _ _ ↦
      ⟨_, isLimitOrdinal_aleph2In.2.2 β hβ, ZFSet.mem_insert _ _⟩
  obtain ⟨α, hα, hb, hcl, hfit⟩ := hbook F hF _ (hP.and hQ)
  have hαo := isOrdinal_aleph2In.mem hα
  have hβα : β ⊆ α := by
    obtain ⟨γ, hγ⟩ := countablyBounded_nonempty hb
    obtain ⟨δ, -, hγδ, -, h⟩ := hcl γ hγ
    obtain ⟨j, hj, hβj⟩ := h γ hγδ
    exact hαo.isTransitive _ (hαo.isTransitive _ hj hβj)
  have hK := res_gen hG (B.index_lt hα)
  have hval : fsEvalRel M.carrier F (gs (G := G) (B.index_lt hα)) = w := by
    rw [← hFw]
    ext z
    simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
    have h1 := (hsupp.mono hβα).mem_fsDomain hOO hF' hα hz ht
    rw [mem_gs hG]
    exact (and_iff_left h1).trans (mem_genericSet hG.subset).symm
  have hNK : St hG (B.index_lt hα) ⊆ (M.extend _ hG).carrier :=
    hst ▸ st_mono hG B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα))
  have hsα := hPs α hα hb (hcl.mono fun _ _ h ↦ h.1)
  have hMα := ground_subset hG (B.index_lt hα)
  have hwα : w ∈ St hG (B.index_lt hα) := hval ▸ fsEvalRel_mem_ext
    (N := St hG (B.index_lt hα)) hMα hF (gs_mem hG (B.index_lt hα))
  have hfit' := hfit _ hK
  change Fits (St hG (B.index_lt hα)) _ (fsEvalRel M.carrier F (gs (G := G) (B.index_lt hα))) _
    at hfit'
  rw [hval] at hfit'
  obtain ⟨-, e, he, hc⟩ | ⟨h, -⟩ := hfit'
  · obtain ⟨hgood, -⟩ := hfit.stageGood M B.mem B.func hF (apply_mem_codomain B.func hα)
    obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ :=
      fsIter_stage_generic_filter M B.mem B.func hα hgood hG
    exact isFilledIn_of_generic hc hsα (hMα hO) hwα (hMα hO) he hHO hdir hgen hNK hH
  · exact (h hsα).elim

end TopologyByExample.Forcing.FilterLaver
