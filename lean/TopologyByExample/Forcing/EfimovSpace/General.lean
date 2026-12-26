/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Internal
public import TopologyByExample.Forcing.EfimovSpace.Separate
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.EfimovSpace.Model
import all TopologyByExample.Forcing.EfimovSpace.Model

/-!
# Systems of nodes with refinements in finite support iterations

Consider a finite support iteration of length `ω₂` over a model of the continuum hypothesis which
adds Cohen reals at the limit stages and whose iterands are `σ`-centred partial orders. The other
iterands are arbitrary. The nodes of the last model have refinements for stationary families. If
the covering property for stationary sets holds along each branch of the last model, then they form
a system of nodes with refinements.

* `IsNodeBook`: the property of the iteration;
* `IsNodeBook.exists_isNodeModel`: the data which are used for the refinements;
* `IsNodeBook.refinedSplittingIn`: the last model has a system of nodes with refinements.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs EfimovTree

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {S : Setup M}
  {s I C D : ZFSet.{u}}

/-- The iterands are `σ`-centred partial orders, and Cohen reals are added at limit stages. -/
structure IsNodeBook (S : Setup M) (B : Book M) : Prop where
  good : ∀ α ∈ aleph2In M.carrier, B.Good α
  centring : ∀ {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ J W,
      IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) J W
  cohen : ∀ {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier), IsLim α → CohenAt B S.c hα

/-- The iteration for the independent splitting principle is an example. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsBook.isNodeBook (hB : IsBook S B) :
    IsNodeBook S B :=
  ⟨fun _ hα ↦ hB.good hα, fun hα _ hK ↦ hB.exists_centring hα hK, fun hα ↦ hB.cohenAt hα⟩

/-- In the last model the covering property for stationary sets holds along each branch. -/
@[expose] def Covers (S : Setup M) (hG : IsGeneric (B.poset B.index_top) G) : Prop :=
  ∀ s ∈ St hG B.index_top, s ⊆ aleph1In M.carrier →
    StationaryCoveringIn (St hG B.index_top) S.e
      (dataSet M S.d S.c (gs (G := G) B.index_top) s ∅)

namespace IsNodeBook

theorem centredAt (hB : IsNodeBook S B) (hG : IsGeneric (B.poset B.index_top) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) : CentredAt hG hα := by
  obtain ⟨_, _, h⟩ := hB.centring hα _ (res_gen hG (B.index_lt hα))
  exact h.exists_map (ground_subset hG (B.index_lt hα) aleph1In_mem)

/-- The iteration has the properties which are used for the system of nodes. The numbering is the
indexing of the iteration. -/
theorem exists_isNodeModel (hB : IsNodeBook S B) (hCH : CHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ∃ I, IsNodeModel hG I S.d S.c ∧ ∀ b ∈ aleph1In M.carrier, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ S.e := by
  obtain ⟨I, hI, hIn, hIe⟩ := exists_isNumbering S.indexing aleph1In_mem S.e_mem
    fun b hb c hc ↦ mem_aleph1_trans hc hb
  exact ⟨I, ⟨S.blocks, hIn, hI, S.code.mem, fun β hβ ↦
    stepAt_of_centredAt hG hβ (hB.good β hβ) (hB.centredAt hG hβ), fun β hβ ↦
      chIn_stage hCH B hβ (res_gen hG (B.index_lt hβ)), fun β hβ hl ↦
        let ⟨H, h₁, h₂, h₃⟩ := isGenExt_cohen hG S.code hβ (hB.good β hβ) (hB.cohen hβ hl)
        ⟨H, h₁, h₂, h₃ S.d S.blocks⟩⟩, hIe⟩

end IsNodeBook

/-- If `D` gives for each natural number `n` a place at which a branch leaves the branch `s`, then
some restriction of `s` separates `s` from infinitely many of these branches. -/
theorem Covers.exists_often_sep (hG : IsGeneric (B.poset B.index_top) G) (hc : Covers S hG)
    (hs : s ∈ St hG B.index_top) (hsO : s ⊆ aleph1In M.carrier)
    (hIe : ∀ b ∈ aleph1In M.carrier, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ S.e)
    (hCN : C ∈ St hG B.index_top)
    (hC : Along M (aleph1In M.carrier) I S.d S.c (gs (G := G) B.index_top) s C)
    (hD : D ∈ St hG B.index_top)
    (hD₁ : ∀ n ∈ ZFSet.omega.{u}, ∃ d ∈ aleph1In M.carrier, ZFSet.pair n d ∈ D ∧
      ∀ d', ZFSet.pair n d' ∈ D → d' = d) :
    ∃ b ∈ aleph1In M.carrier, {n | n ∈ ZFSet.omega.{u} ∧ ∃ d, ZFSet.pair n d ∈ D ∧
      Sep C s d b}.Infinite := by
  have hN := ground_subset hG B.index_top
  have hT := aleph1_st hG B.index_top
  have hO := hN (aleph1In_mem (M := M.carrier))
  have hω := omega_mem (M := St hG B.index_top)
  let R (n b : ZFSet.{u}) : Prop := ∃ d ∈ aleph1In M.carrier, ZFSet.pair n d ∈ D ∧ Sep C s d b
  have hV : ZFSet.pairSep R ZFSet.omega (aleph1In M.carrier) ∈ St hG B.index_top := by
    refine pairSep_mem (P := R) ?_ hω hO
    unfold R EfimovTree.Sep
    generalize aleph1In M.carrier = O at *
    tvdef
  have hm {n b : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.pair n b ∈ ZFSet.pairSep R ZFSet.omega (aleph1In M.carrier) ↔
        b ∈ aleph1In M.carrier ∧ R n b :=
    Filling.pair_mem_pairSep.trans (and_iff_right hn)
  obtain ⟨b, hb, h⟩ := (hc s hs hsO).exists_often (hT.symm ▸ S.indexing) hω (fun _ h ↦ h)
    (Set.infinite_of_injective_forall_mem zfNat_injective zfNat_mem_omega) hV
    (fun n hn ↦ by
      obtain ⟨d, hd, h₁, h₂⟩ := hD₁ n hn
      rw [hT]
      have := trace_sep isOrdinal_aleph1In S.indexing hIe hC (h := dataSet M S.d S.c
        (gs (G := G) B.index_top) s ∅) (fun b hb n hn ↦
          (isDataSet_dataSet b hb n hn).trans (by rw [pair_mem_realSet hb hn])) (d := d)
      convert this using 1
      ext b
      refine (hm hn).trans (and_congr_right fun _ ↦ ⟨fun ⟨d', _, h, h'⟩ ↦ h₂ d' h ▸ h', fun h ↦
        ⟨d, hd, h₁, h⟩⟩))
    fun n hn ↦
      let ⟨d, hd, h₁, _⟩ := hD₁ n hn
      ⟨d, (hm hn).mpr ⟨hd, d, hd, h₁, .inl rfl⟩⟩
  refine ⟨b, hT ▸ hb, h.mono ?_⟩
  rintro n ⟨hn, h⟩
  obtain ⟨-, d, -, h⟩ := (hm hn).mp h
  exact ⟨hn, d, h⟩

/-- **The last model of an iteration with the covering property has a system of nodes with
refinements.** -/
theorem IsNodeBook.refinedSplittingIn (hB : IsNodeBook S B) (hCH : CHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) (hcov : Covers S hG) :
    RefinedSplittingIn (M.extend _ hG).carrier := by
  rw [← st_top hG]
  obtain ⟨I, hM, hIe⟩ := hB.exists_isNodeModel hCH hG
  have hN := ground_subset hG B.index_top
  have h1 := aleph1_st hG B.index_top
  have hgs := gs_mem hG B.index_top
  have hO := aleph1In_mem (M := St hG B.index_top)
  have hIN := hN hM.num_mem
  have hdN := hN hM.blocks.mem
  have hcN := hN hM.code_mem
  refine ⟨I, hIN, _, realTriples_mem hN hgs hdN hcN, _, sideTriples_mem hN h1 hIN hgs hdN hcN,
    stages hG, stages_mem hG, isSystem hN h1 hM.num hIN hgs hdN hcN,
      fun s _ ρ _ σ _ ↦ stages_unique hG, fun Z hZ Y hY j hj h ↦ ?_,
        fun δ _ hδ γ hγ n hn i _ A hA Z hZ f hf g hg hF hbad ↦
          exists_refines hG hM hδ hγ hn hA hZ hf hg hF hbad⟩
  have hjN := trans hO hj
  obtain ⟨D, hD, hDm⟩ := exists_places hZ hY hjN h
  have hxN := row_mem hZ hjN
  have hxO : row (St hG B.index_top) Z j ⊆ aleph1In M.carrier := fun z hz ↦ h1 ▸ (mem_row.mp hz).1
  obtain ⟨C, hC, hCa⟩ := exists_along hN h1 hIN hgs hdN hcN hxN
  have hCN := ((mem_powersetIn (h1 ▸ prod_mem hO hO)).mp hC).1
  obtain ⟨b, hb, hinf⟩ := hcov.exists_often_sep hG hxN hxO hIe hCN hCa hD fun n hn ↦
    let ⟨d, hd, h₁, h₂, _⟩ := hDm n hn
    ⟨d, h1 ▸ hd, h₁, h₂⟩
  have hb' : b ∈ aleph1In (St hG B.index_top) := h1.symm ▸ hb
  refine ⟨b, hb', fun m hm ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n, ⟨hn, d, hnd, hs⟩, hnm⟩ := hinf.exists_notMem_finite
    ((Set.finite_Iic m).image zfNat.{u})
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hmn : m < n := not_le.mp fun h ↦ hnm ⟨n, h, rfl⟩
  refine ⟨_, hn, zfNat_mem_iff.mpr hmn, ?_⟩
  obtain ⟨d₀, hd, -, huniq, hd₁, hd₂⟩ := hDm _ hn
  obtain rfl := huniq d hnd
  rintro (⟨h₁, h₂⟩ | ⟨q, hqb, h₁, h₂, s, -, hs', h₃⟩)
  · rcases hs with rfl | ⟨hdb, -⟩
    exacts [hd₁ h₂, hd₁ (h₁ _ hdb)]
  · have hqd : q = d := by
      rcases lt_trichotomy_aleph1 (mem_aleph1_trans hqb hb') hd with h | h | h
      exacts [(h₂ (hd₂ _ h)).elim, h, (hd₁ (h₁ _ h)).elim]
    subst hqd
    obtain rfl := (rowCut_iff hb').mp hs'
    rw [tr_sideTriples hN h1 hM.num hIN hgs hdN hcN hb' hxN hqb hCa] at h₃
    rcases hs with rfl | ⟨-, hs⟩
    · exact ZFSet.mem_irrefl _ hqb
    · exact hs (h₃.trans (mem_row.trans (and_iff_right hb')).symm)

end TopologyByExample.Forcing.EfimovSpace
