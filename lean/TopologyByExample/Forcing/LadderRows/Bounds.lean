/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Chain
public import TopologyByExample.Forcing.LadderRows.Supplies
public import TopologyByExample.Forcing.NoNewReals.Closure
import TopologyByExample.Forcing.NoNewReals.Successor

/-!
# Iterating ladder uniformisation adds no reals

The dense requirement is that all active colourings be defined up to a given
ordinal and bounded by a common countable ordinal. In a union with bound `δ`
every active colouring has domain `δ`. When `δ` lies outside the ladder system,
every ladder to be guessed lies strictly below `δ` and the guesses were already
made by individual conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel ProperIteration CaptureIteration NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {E L p β δ κ T : ZFSet.{u}}

/-- A common countable bound for the active colourings and progress up to the input. -/
def ladderBounds : Requirement.{u} where
  test _ _ p β γ W := ∀ f c, ZFSet.pair f c ∈ p → ∀ y k, c = ZFSet.pair y k →
    y ∈ γ ∧ ∀ z ∈ β, ∃ i ∈ W, cell f z i ∈ p
  uniform := .bounded (.ball_pair_mem 0 (.ball_pair 0
    ((PureDelta0.mem 1 6).and (.ball 5 (pureDelta0_def 8 5 4 0)))))

private theorem System.exists_bounded (S : System V E L) (hβ : β ∈ aleph1In V)
    (hp : p ∈ conds V (param (aleph1In V) E L)) :
    ∃ q, (ladderPoset V (param (aleph1In V) E L)).Le q p ∧
      ∃ γ ∈ aleph1In V, ladderBounds.test V q β γ ZFSet.omega := by
  obtain ⟨hpV, hg, -⟩ := S.mem_conds.mp hp
  obtain ⟨Φ, hΦ, hΦc, hΦf, hm⟩ := S.exists_colours hp
  obtain ⟨γ, hγ, hh⟩ := S.exists_height hp
  obtain ⟨δ, hδ, hγδ, hβδ⟩ := exists_aleph1In_upper hγ hβ
  obtain ⟨q, hq, hqg, hqc, hpq, -, hd, hb⟩ := exists_extend (g := ∅) S hpV hg hδ
    (fun f y k h ↦ hγδ (hh f y k h)) hΦ hΦc hΦf
    (fun f y k h ↦ (hm f).mpr ⟨y, k, h⟩) (empty_mem V)
    (by simp) (fun t ht ↦ (ZFSet.notMem_empty _ ht).elim)
    fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  refine ⟨q, le_iff.mpr ⟨S.mem_conds.mpr ⟨hq, hqg, hqc⟩, hp, hpq⟩, δ, hδ, ?_⟩
  rintro f c h y k rfl
  exact ⟨(hb _ _ _ h).1, fun z hz ↦ hd f (hb _ _ _ h).2 z (hβδ hz)⟩

private theorem System.closedAt (S : System V E L) (hδ : δ ∈ aleph1In V)
    (hω : ZFSet.omega ∈ δ) (ho : δ ∉ E) :
    ClosedAt (ladderPoset V (param (aleph1In V) E L)) ladderBounds δ := by
  intro x hx hc U hu hv hd hb
  have hg {p} (hp : p ∈ U) := (S.mem_conds.mp (hv p hp)).2.1
  have hs {p} (hp : p ∈ U) : p ⊆ x := fun _ ht ↦ (hu _).mpr ⟨p, hp, ht⟩
  refine S.mem_conds.mpr ⟨hx, ⟨fun t ht ↦ ?_, fun f y hy k hk k' hk' h h' ↦ ?_,
    fun f y k h z hz ↦ ?_, fun f d hd ⟨y₀, hy₀, k₀, hk₀, h₀⟩ ha ↦ ?_⟩, hc⟩
  · obtain ⟨_, hp, ht⟩ := (hu _).mp ht
    exact (hg hp).sub _ ht
  · obtain ⟨p, hp, h⟩ := (hu _).mp h
    obtain ⟨q, hq, h'⟩ := (hu _).mp h'
    obtain ⟨_, hr, hrp, hrq⟩ := hd p hp q hq
    exact (hg hr).uniq f y hy k hk k' hk' ((le_iff.mp hrp).2.2 h) ((le_iff.mp hrq).2.2 h')
  · obtain ⟨p, hp, h⟩ := (hu _).mp h
    obtain ⟨k', hk', h'⟩ := (hg hp).down f y k h z hz
    exact ⟨k', hk', hs hp h'⟩
  · obtain ⟨p, hp, h₀⟩ := (hu _).mp h₀
    have hdδ : d ∈ δ := by
      rcases lt_trichotomy_aleph1 (S.sub hd) hδ with h | h | h
      · exact h
      · exact (ho (h ▸ hd)).elim
      · obtain ⟨k, -, ht⟩ := ha _ h
        obtain ⟨a, ha, ht⟩ := (hu _).mp ht
        obtain ⟨_, _, hr, _, hγ, hb⟩ := hb _ hω a ha
        have he := (hb _ _ ((le_iff.mp hr).2.2 ht) δ k rfl).1
        exact (ZFSet.mem_asymm he hγ).elim
    obtain ⟨_, hr, hl, _, _, h⟩ := hb _ hdδ p hp
    have hdef := (h _ _ ((le_iff.mp hl).2.2 h₀) y₀ k₀ rfl).2
    obtain ⟨m, hm, hv⟩ := (hg hr).guess f d hd ⟨y₀, hy₀, hdef y₀ hy₀⟩ hdef
    exact ⟨m, hm, fun i hi hmi y hy hL k hk hfk ↦ hs hr (hv i hi hmi y hy hL k hk hfk)⟩

/-- The ordinary ladder order supplies simultaneous master conditions for a chain. -/
theorem System.chainProper (S : System V E L) :
    ChainProper (ladderPoset V (param (aleph1In V) E L)) := by
  refine ⟨fun _ _ h h' ↦ ?_, fun hT ↦ S.exists_chain_generic hT⟩
  exact (le_iff.mp h').2.2.antisymm (le_iff.mp h).2.2

/-- Identify a ladder coordinate in a possibly mixed iteration. -/
theorem System.eval_stage (S : System M.carrier E L) {A : CSIterSpec M κ} {ξ : ZFSet.{u}}
    (hp : CSIterAllProper M A) (hξ : ξ ∈ κ) (hs : SameStage A (S.spec A.κ_mem A.κ_ord) ξ)
    {G} (hG : IsGeneric (before A hξ) G) :
    (csIterStageQ M A hξ).eval hG = ladderPoset (M.extend _ hG).carrier
      (param (aleph1In (M.extend _ hG).carrier) E L) := by
  rw [aleph1_stage hp _ hG]
  exact (ladderIterand S.param_mem ⟨E, L, rfl⟩).eval_of_sameStage _ _ hs hξ hG

/-- Closure at a single ladder coordinate, independently of the forcing used
at any of the other coordinates. -/
theorem System.unionStage (S : System M.carrier E L) {A : CSIterSpec M κ} {ξ : ZFSet.{u}}
    (hp : CSIterAllProper M A) (hT : IsStationaryIn M.carrier T) (hTE : ∀ δ ∈ T, δ ∉ E)
    (hξ : ξ ∈ κ) (hs : SameStage A (S.spec A.κ_mem A.κ_ord) ξ)
    (hb : A.stageB ξ = (S.spec A.κ_mem A.κ_ord).stageB ξ) :
    UnionStage A ladderBounds T hξ := by
  have he {G} (hG : IsGeneric (before A hξ) G) := S.eval_stage hp hξ hs hG
  have lift {G} (hG : IsGeneric (before A hξ) G) :
      System (M.extend _ hG).carrier E L :=
    S.up (subset_genericExtension _ hG.one_mem) (aleph1_stage hp _ hG)
  constructor
  · intro G hG
    rw [he hG]
    exact fun _ hx _ hy h ↦ le_iff.mpr ⟨hy, hx, h⟩
  · intro X hX
    rw [csIterStageQ_B, hb]
    have hP := (before A hξ).P_mem
    refine fun hs ↦ (Iterand.mem_powN hP (cellN_mem hP)).mpr ⟨sUnion_mem hX, fun _ ht ↦ ?_⟩
    obtain ⟨τ, hτ, ht⟩ := ZFSet.mem_sUnion.mp ht
    exact ((Iterand.mem_powN hP (cellN_mem hP)).mp (hs hτ)).2 ht
  · intro G hG
    rw [he hG]
    exact fun _ hy ↦ ((lift hG).mem_conds.mp hy).2.2
  · intro β hβ G hG
    rw [he hG]
    rw [← aleph1_stage hp _ hG] at hβ ⊢
    exact fun _ hy ↦ (lift hG).exists_bounded hβ hy
  · intro G hG δ hδ hω
    rw [he hG]
    exact (lift hG).closedAt ((aleph1_stage hp _ hG).symm ▸ hT.1 hδ) hω (hTE δ hδ)

/-- Countable support iterations of the ladder poset on a costationary set have
master conditions meeting all dense sets of a countable elementary submodel. -/
theorem System.hasMasters (S : System M.carrier E L) (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) (hT : IsStationaryIn M.carrier T) (hTE : ∀ δ ∈ T, δ ∉ E) :
    HasMasters (full (S.spec hκ ho)) := by
  let A := S.spec hκ ho
  have ht : TopName A (ZFSet.prod κ {∅}) :=
    .constant (empty_mem _) fun _ hξ ↦ csIterStageQ_Qone _ hξ
  have hp : CSIterAllProper M A := fun ξ hξ G hG ↦
    ((S.supplies_totallyProper hκ ho).stage ξ hξ G hG).isProperIn
  exact hasMasters_of_unions ht hT ladderBounds fun ξ hξ ↦
    S.unionStage hp hT hTE hξ (.refl _ _) rfl

end TopologyByExample.Forcing.LadderPoset
