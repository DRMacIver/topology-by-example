/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.SplitLevels
import TopologyByExample.Forcing.RankedSplitting.Names
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Supports obtained from elementary submodels

A relation has support K ∩ ω₂ if it can be read from the generic filter on the conditions
in K. This can be expressed inside the extension because the possible reading tables form
a ground set. For the splitting argument combine the three submodels supplying the supports.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel Book ForcingPoset
open TopologyByExample.Forcing.SplittingCompacta

variable {M : CTM.{u}} {B : Book M} {A f H N K E : ZFSet.{u}} {S G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier
local notation "W" => aleph1In M.carrier
local notation "O" => ZFSet.prod W W
local notation "P" => B.poset B.index_top

/-- A ground table reads the relation using only conditions in the submodel. -/
@[expose] def ReadBy (B : Book M) (g K E : ZFSet.{u}) : Prop :=
  E ⊆ O ∧ ∃ T ∈ powersetIn M.carrier (ZFSet.prod O (B.poset B.index_top).P),
    ∀ e ∈ O, (e ∈ E ↔ ∃ p ∈ K ∩ (B.poset B.index_top).P, p ∈ g ∧ ZFSet.pair e p ∈ T)

/-- The relation pairing supports with the sets they read. -/
@[expose] def SupportRelation (hg : IsGeneric P G) (H N : ZFSet.{u}) : Prop :=
  ∀ C E, ZFSet.pair C E ∈ N ↔ E ∈ (M.extend P hg).carrier ∧
    ∃ K ∈ H, C = K ∩ κ ∧ ReadBy B (genericSet P G) K E

/-- The entire relation belongs to the extension. -/
theorem exists_relation (hg : IsGeneric P G) (hH : H ∈ M.carrier) :
    ∃ N ∈ (M.extend P hg).carrier, SupportRelation hg H N := by
  let V := (M.extend P hg).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension P hg.one_mem
  have hO : O ∈ M.carrier := prod_mem aleph1In_mem aleph1In_mem
  have hO' := hsub hO
  have hκ := hsub aleph2In_mem
  have hH' := hsub hH
  have hP := hsub (P).P_mem
  have hT := hsub (powersetIn_mem (prod_mem hO (P).P_mem))
  have hG : genericSet P G ∈ V := genericSet_mem_genericExtension P hg.toIsFilter
  let R (C E : ZFSet.{u}) := ∃ K ∈ H, C = K ∩ κ ∧ ReadBy B (genericSet P G) K E
  have hr : Definable2 V R := by unfold R ReadBy; zfdef
  refine ⟨_, pairSep_mem hr (powersetIn_mem hκ) (powersetIn_mem hO'), fun C E ↦ ?_⟩
  rw [pair_mem_pairSep, mem_powersetIn hκ, mem_powersetIn hO']
  refine ⟨fun ⟨_, ⟨he, _⟩, ht⟩ ↦ ⟨he, ht⟩, ?_⟩
  rintro ⟨he, K, hk, rfl, hr⟩
  exact ⟨⟨inter_mem (trans hH' hk) hκ, fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩,
    ⟨he, hr.1⟩, K, hk, rfl, hr⟩

private theorem ReadBy.name (hg : IsGeneric P G) (hK : K ∈ M.carrier)
    (hE : ReadBy B (genericSet P G) K E) (hS : K ∈ S) :
    ∃ τ : (P).Name, Fixed S τ ∧ τ.eval hg = E := by
  have hO : O ∈ M.carrier := prod_mem aleph1In_mem aleph1In_mem
  obtain ⟨hes, T, ht, he⟩ := hE
  obtain ⟨σ, hσ, hl, hv⟩ := Ranked.exists_localName P hO (inter_mem hK (P).P_mem)
    ((mem_powersetIn (prod_mem hO (P).P_mem)).mp ht).1
  refine ⟨⟨σ, hσ, hl.isName fun _ hp ↦ (ZFSet.mem_inter.mp hp).2⟩,
    fun _ _ hL hR eq ↦ hl.congr hL.one_mem hR.one_mem
      fun _ hp ↦ eq K hS _ (ZFSet.mem_inter.mp hp).1, ZFSet.ext fun e ↦ ?_⟩
  change e ∈ val G σ ↔ _
  rw [hv G hg.one_mem]
  by_cases h : e ∈ O
  · rw [he _ h, and_iff_right h]
    simp only [mem_genericSet hg.subset]
  exact iff_of_false (fun h' ↦ h h'.1) (fun h' ↦ h (hes h'))

/-- Agreement with all three submodels fixes the three relations simultaneously. -/
theorem SupportRelation.splitting {hg : IsGeneric P G} (hn : SupportRelation hg H N)
    (hH : H ∈ M.carrier) (hm : ∀ K ∈ H, f ∈ K ∧ ∃ θ, B.Submodel A θ K)
    (h : B.HasPresentations A) (good : ∀ β ∈ κ, B.Good β) (hf : f ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod κ ZFSet.omega) κ f) :
    SplittingIn (M.extend P hg).carrier ZFSet.omega W κ (rows hg f) N := by
  intro C _ D _ F _ X _ L _ Y _ hx hl hy i hiκ hic hid hif j hj γ hγ δ hδ
  obtain ⟨_, K, hk, rfl, hrx⟩ := (hn _ _).mp hx
  obtain ⟨_, U, hu, rfl, hrl⟩ := (hn _ _).mp hl
  obtain ⟨_, T, ht, rfl, hry⟩ := (hn _ _).mp hy
  let S : Set ZFSet.{u} := {K, U, T}
  have hs : ∀ R ∈ S, R ∈ H ∧ i ∉ R := by
    intro R hR
    simp only [S, Set.mem_insert_iff, Set.mem_singleton_iff] at hR
    rcases hR with rfl | rfl | rfl
    · exact ⟨hk, fun h ↦ hic (ZFSet.mem_inter.mpr ⟨h, hiκ⟩)⟩
    · exact ⟨hu, fun h ↦ hid (ZFSet.mem_inter.mpr ⟨h, hiκ⟩)⟩
    exact ⟨ht, fun h ↦ hif (ZFSet.mem_inter.mpr ⟨h, hiκ⟩)⟩
  have hS : Family B A S := ⟨by simp [S], ⟨K, by simp [S]⟩, fun R hr ↦ (hm R (hs R hr).1).2⟩
  obtain ⟨x, hx', rfl⟩ := hrx.name hg (trans hH hk) (show K ∈ S by simp [S])
  obtain ⟨l, hl', rfl⟩ := hrl.name hg (trans hH hu) (show U ∈ S by simp [S])
  obtain ⟨y, hy', rfl⟩ := hry.name hg (trans hH ht) (show T ∈ S by simp [S])
  exact hS.splits h good hf hi hiκ (fun R hr ↦ ⟨(hm R (hs R hr).1).1, (hs R hr).2⟩)
    hg hx' hl' hy' (trans aleph1In_mem hj) (trans aleph1In_mem hγ) (trans aleph1In_mem hδ)

end TopologyByExample.Forcing.FreeBook
