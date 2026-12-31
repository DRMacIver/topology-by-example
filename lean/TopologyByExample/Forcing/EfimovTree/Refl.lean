/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.LimitCase
public import TopologyByExample.Forcing.EfimovTree.SuccCase

/-!
# Every family of nodes has a refinement

In the last model of the iteration each family of nodes, whose drops avoid one side from some level
on, has a refinement. This single property replaces the clauses on stationary sets of staged
systems. The hypotheses on the iteration hold for the iteration for the independent splitting
principle.

* `exists_isRefinement`;
* `IsBook.exists_isNodeModel`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {I d c γ δ τ 𝒦 i n φ : ZFSet.{u}}

/-- **The clause for stationary families.** In the last model each family of nodes whose drops
avoid one side has a refinement. -/
theorem exists_isRefinement [Book.Ccc B]
    (hG : IsGeneric (B.poset B.index_top) G) (hM : IsNodeModel hG I d c)
    (hφ : IsFamily (St hG B.index_top) δ γ φ)
    (hs : IsStationaryIn (St hG B.index_top) (dom φ)) (hn : n ∈ ZFSet.omega.{u})
    (hbad : Bad I d c δ τ 𝒦 n i φ hG) : ∃ A K H,
    IsRefinement hG I d c δ τ K n i φ A H := by
  have hT := aleph1_st hG B.index_top
  have hsO {x s a : ZFSet.{u}} (hm : Member φ x s a) : s ⊆ aleph1In M.carrier := fun z hz ↦
    hT ▸ mem_aleph1_trans ((hφ.member hm).2.2.2.1 hz) (hφ.member hm).2.2.1
  obtain ⟨A, hA, hAs, hAst, κ, hκ, hl, h | ⟨h, hcof⟩⟩ := exists_threshold hG hφ hs
  · have hκi := B.index_lt hκ
    have hκ' : insert κ κ ∈ aleph2In M.carrier := succ_mem_aleph2In hκ
    obtain ⟨e, he, F, K, A', hA', hR⟩ := exists_reduct hG hM hφ hn hbad hκ hκ'
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hA hAs hAst (fun x hx s a hm ↦
        ((h x hx s a hm).mem hG (hsO hm) hκi).2) fun x hx s a hm ↦
          ⟨κ, ZFSet.mem_insert _ _, h x hx s a hm⟩
    obtain ⟨A₁, H, -, h'⟩ := hR.exists_isRefinement_succ hG hM hκ hl
      (fun x hx ↦ h x (hA' hx)) he
    exact ⟨A₁, K, H, h'⟩
  · have hκi := B.index_lt hκ
    obtain ⟨e, he, F, K, A', hA', hR⟩ := exists_reduct hG hM hφ hn hbad hκ hκ
      (fun _ h ↦ h) hA hAs hAst
      (fun x hx s a hm ↦ by
        obtain ⟨ρ, hρ, h⟩ := h x hx s a hm
        exact st_mono hG hκi (B.index_of_mem hκi hρ) (B.subset_of_mem hκi hρ)
          (h.mem hG (hsO hm) (B.index_of_mem hκi hρ)).2) h
    have hne : ∃ ζ, ζ ∈ κ := by
      obtain ⟨h₁, h₂⟩ := isClubIn_above (M := St hG B.index_top) zero_mem_aleph1
      obtain ⟨x, hx, -⟩ := hAst.2 _ h₁ h₂
      obtain ⟨s, a, hm⟩ := hφ.exists_member (hAs hx)
      obtain ⟨ρ, hρ, -⟩ := h x hx s a hm
      exact ⟨ρ, hρ⟩
    obtain ⟨A₁, H, -, h'⟩ := hR.exists_isRefinement_limit hG hM hl hne (fun β hβ ↦
      let ⟨x, _, s, a, h⟩ := hcof β hβ
      ⟨x, s, a, h⟩) he
    exact ⟨A₁, K, H, h'⟩

/-- Each indexing of the predecessors of the countable ordinals gives a numbering. -/
theorem exists_isNumbering {N : Set ZFSet.{u}} [TransitiveModel N] {O e : ZFSet.{u}}
    (hi : IsIndexing O e) (hO : O ∈ N) (he : e ∈ N) (ht : ∀ b ∈ O, ∀ c ∈ b, c ∈ O) :
    ∃ I ∈ N, IsNumbering O I ∧ ∀ b ∈ O, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ e := by
  have hω := omega_mem (M := N)
  let R (b q : ZFSet.{u}) : Prop := ∃ c ∈ O, ∃ n ∈ ZFSet.omega.{u}, q = ZFSet.pair c n ∧
    ZFSet.pair (ZFSet.pair b c) n ∈ e
  have hm {b c n : ZFSet.{u}} (hb : b ∈ O) (hc : c ∈ b) (hn : n ∈ ZFSet.omega.{u}) :
      Tr (ZFSet.pairSep R O (ZFSet.prod O ZFSet.omega)) b c n ↔
        ZFSet.pair (ZFSet.pair b c) n ∈ e := by
    refine pair_mem_pairSep.trans ⟨fun ⟨_, _, c', _, n', _, h, h'⟩ ↦ ?_, fun h ↦
      ⟨hb, ZFSet.pair_mem_prod.mpr ⟨ht b hb c hc, hn⟩, c, ht b hb c hc, n, hn, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact h'
  refine ⟨_, pairSep_mem (P := R) (by unfold R; tvdef) hO (prod_mem hO hω),
    ⟨fun b hb c hc ↦ ?_, fun b hb c hc c' hc' n hn h h' ↦ hi.injective b hb c hc c' hc' n hn
      ((hm hb hc hn).mp h) ((hm hb hc' hn).mp h')⟩, fun b hb c hc n hn ↦ hm hb hc hn⟩
  obtain ⟨n, hn, h, h'⟩ := hi.exists_unique b hb c hc
  exact ⟨n, hn, (hm hb hc hn).mpr h, fun n' hn' h ↦ h' n' hn' ((hm hb hc hn').mp h)⟩

/-- Sorted presentations at successors and Cohen reals at limit stages suffice for the
refinement of stationary families. -/
theorem exists_isNodeModel [Book.Ccc B] {e : ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier)
    (hd : IsBlocks M.carrier d) (hc : IsCohenCode M c U.frame.W)
    (hg : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hs : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, Sorted.SortedAt hG hβ)
    (hC : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, IsLim β → CohenAt B c hβ) :
    ∃ I, IsNodeModel hG I d c ∧ ∀ b ∈ aleph1In M.carrier, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ e := by
  obtain ⟨I, hI, hIn, hIe⟩ := exists_isNumbering hi aleph1In_mem he
    fun _ hb _ hf ↦ mem_aleph1_trans hf hb
  exact ⟨I, ⟨hd, hIn, hI, hc.mem, hs, fun β hβ hl ↦
      let ⟨H, h₁, h₂, h₃⟩ := isGenExt_cohen hG hc hβ (hg β hβ) (hC β hβ hl)
      ⟨H, h₁, h₂, h₃ d hd⟩⟩, hIe⟩

variable {B : Book M}

/-- Specialization to a standard book over a model of CH. -/
theorem exists_isNodeModel_of_sorted {e : ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    (_hCH : CHIn M.carrier) (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier)
    (hd : IsBlocks M.carrier d) (hc : IsCohenCode M c) (hg : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hs : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, Sorted.SortedAt hG hβ)
    (hC : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, IsLim β → CohenAt B c hβ) :
    ∃ I, IsNodeModel hG I d c ∧ ∀ b ∈ aleph1In M.carrier, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ e :=
  exists_isNodeModel hG hi he hd hc hg hs hC

/-- The iteration for the independent splitting principle has the properties which are used for the
system of nodes. The numbering is the indexing of the iteration. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsBook.exists_isNodeModel {S : Setup M}
    (hB : IsBook S B) (hCH : CHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    ∃ I, IsNodeModel hG I S.d S.c ∧ ∀ b ∈ aleph1In M.carrier, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ S.e :=
  exists_isNodeModel_of_sorted hG hCH S.indexing S.e_mem S.blocks S.code
    (fun _ hβ ↦ hB.good hβ)
    (fun _ hβ ↦ Sorted.sortedAt_of_centredAt hG hβ (hB.good hβ) (hB.centredAt hG hβ))
    (fun _ hβ ↦ hB.cohenAt hβ)

end TopologyByExample.Forcing.EfimovTree
