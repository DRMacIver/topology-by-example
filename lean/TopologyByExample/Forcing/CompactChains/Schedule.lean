/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Stage
public import TopologyByExample.Forcing.PointChains.Trees.Fusion
public import TopologyByExample.Forcing.HitSystems.SmallTree

/-!
# Consecutive stages for the same relation

Repeat a list of names at limit ordinals and their immediate successors.
Use these consecutive stages first for a sequence of levels and then
for the point forcing. There are cofinally many other stages to handle
Souslin trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel ProperIteration NoNewReals PartitionForcing.SmallTrees

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b κ β : ZFSet.{u}} {M : CTM.{u}}

/-- Every small name occurs cofinally often on a consecutive pair starting at a
stage satisfying `site`. -/
@[expose] def PairBookOn (V : Set ZFSet.{u}) [TransitiveModel V] (b : ZFSet.{u})
    (site : ZFSet.{u} → Prop) : Prop :=
  ∀ x ∈ PartitionForcing.Small V, ∀ α ∈ aleph2In V,
    ∃ β ∈ aleph2In V, α ⊆ β ∧ site β ∧ apply b β = x ∧ apply b (insert β β) = x

/-- Every small name appears at cofinally many pairs beginning at limits. -/
@[expose] def PairBook (V : Set ZFSet.{u}) [TransitiveModel V] (b : ZFSet.{u}) : Prop :=
  PairBookOn V b IsLimitOrdinal

theorem exists_pairBook (hg : GCHIn V) : ∃ b ∈ V, PairBook V b := by
  obtain ⟨c, hc, h⟩ := PointProduct.Single.exists_listsNames hg
  have h2 := aleph2In_mem (M := V)
  obtain ⟨b, hb, -, -, he⟩ := mkFuncIn_mem h2 (F := fun i ↦ apply c (ZFSet.sUnion i))
    (fun _ hi ↦ apply_mem hc (sUnion_mem (trans h2 hi))) (by zfdef)
  refine ⟨b, hb, fun x hx α hα ↦ ?_⟩
  obtain ⟨β, hβ, hl, hi, hv⟩ := h x hx α hα
  refine ⟨β, hβ, hl, hi, ?_⟩
  rw [he _ hβ, he _ (isLimitOrdinal_aleph2In.2.2 _ hβ), sUnion_limit hi,
    sUnion_insert_self hi.1, hv]
  exact ⟨rfl, rfl⟩

/-- Stages with two auxiliary models available. -/
@[expose] def slots (κ : ZFSet.{u}) := ZFSet.sep PairStage κ

theorem slots_mem (hκ : κ ∈ V) : slots κ ∈ V :=
  sep_mem_of_definable (by unfold PairStage; zfdef) hκ

/-- Pairs never start at a successor. -/
theorem succ_not_mem_limits : insert β β ∉ limits κ := fun h ↦
  ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp h).2.2.2 _ (ZFSet.mem_insert _ _))

/-- The second successor of an ordinal lies outside the paired slots. -/
theorem double_succ_not_mem_slots (ho : ZFSet.IsOrdinal β) :
    insert (insert β β) (insert β β) ∉ slots κ := by
  intro h
  have hh := (ZFSet.mem_sep.mp h).2
  unfold PairStage at hh
  rw [sUnion_insert_self (ZFSet.isOrdinal_succ ho), sUnion_insert_self ho] at hh
  exact ZFSet.mem_irrefl _ (hh.symm ▸ ZFSet.mem_insert β β)

variable (hb : b ∈ M.carrier)

/-- The two choices made from the same list. -/
@[expose] def partners : CSIterSpec M (aleph2In M.carrier) :=
  mix (firstScheme.choice M hb).orders.spec (secondScheme.choice M hb).orders.spec
    (limits_mem aleph2In_mem)

/-- The iteration for the two compact point principles. -/
@[expose] def iteration : CSIterSpec M (aleph2In M.carrier) :=
  mix (partners hb) (smallTreeSpec M) (slots_mem aleph2In_mem)

theorem same_first (hβ : β ∈ limits (aleph2In M.carrier)) :
    SameStage (iteration hb) (firstScheme.choice M hb).orders.spec β := by
  obtain ⟨hβ', hl⟩ := ZFSet.mem_sep.mp hβ
  exact .trans (.mix_left _ (ZFSet.mem_sep.mpr ⟨hβ', pairStage_limit hl⟩)) (.mix_left _ hβ)

theorem same_second (hβ : β ∈ aleph2In M.carrier) (hl : IsLimitOrdinal β) :
    SameStage (iteration hb) (secondScheme.choice M hb).orders.spec (insert β β) := by
  have hm := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 _ hβ
  exact .trans (.mix_left _ (ZFSet.mem_sep.mpr ⟨hm, pairStage_succ hl⟩))
    (.mix_right _ succ_not_mem_limits)

theorem cofinally_tree {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (smallTreeSpec M) Φ) : Cofinally (iteration hb) Φ := by
  intro α hα
  have hl := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2
  have hβ := hl _ (hl α hα)
  refine ⟨_, hβ, fun _ hx ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hx),
    fun hβ _ hK ↦ ?_⟩
  exact SameStage.stage (.mix_right _ (double_succ_not_mem_slots (isOrdinal_aleph2In.mem hα)))
    h hβ hK

theorem partners_pic : Supplies (partners hb) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_mix _ ((supplies_first hb).mono fun _ _ h ↦ h.2)
    ((supplies_second hb).mono fun _ _ h ↦ h.proper.1)

theorem partners_small : Iterand.HasSmallNames (partners hb) :=
  .mix _ (firstScheme.choice M hb).orders.names_small (secondScheme.choice M hb).orders.names_small

theorem pic : AllPic (iteration hb) :=
  allPic_mix _ (partners_pic hb) (isBackdrop_smallTree M).pic

theorem small_conditions (hCH : CHIn M.carrier) :
    ∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      (csIterPoset M (iteration hb) hα).P ⊆ PartitionForcing.Small M.carrier :=
  Iterand.small_conditions_of_stage _ ((pic hb).aleph2CC hCH)
    (.mix _ (partners_small hb) (smallTree_small M))

end TopologyByExample.Forcing.CompactPoints.Cells
