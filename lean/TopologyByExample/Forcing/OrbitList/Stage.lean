/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitList.Names
import TopologyByExample.Forcing.HechlerSplitting.Combine
import TopologyByExample.Forcing.HereditaryRows.FreeReduction
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Reading the two names at a common stage

Choose a stage beyond the supports of both nice names. Any generic filter at that
stage extends to the full iteration. Both tables have the same values there, so
the relation is thin and the upper bound test is correct for every stage generic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitList

open TransitiveModel

variable {M : CTM.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

/-- At this stage the two names always represent a thin relation and its
common strict upper bound tests. -/
@[expose] def Accurate (B : Book M) (F U c : ZFSet.{u}) {α} (hα : α ∈ κ) : Prop :=
  ∀ G, ∀ hG : IsGeneric (B.poset (B.index_lt hα)) G,
    FreePoset.Thin (M.extend _ hG).carrier (B.listed (B.index_lt hα) (apply F α) G) ∧
    ∀ t ∈ Γ, ZFSet.pair (apply c t) (apply c t) ∈ B.listed (B.index_lt hα) (apply U α) G ↔
      FreeBranches.Bound W (B.listed (B.index_lt hα) (apply F α) G) t

/-- Forcing further with the actual tail keeps the scheduled relation thin.
This extra conclusion will be used when some posets must be preserved. -/
@[expose] def Reliable (B : Book M) (F U c : ZFSet.{u}) {α} (hα : α ∈ κ) : Prop :=
  Accurate B F U c hα ∧ ∀ G, ∀ hg : IsGeneric (B.poset B.index_top) G,
    FreePoset.Thin (M.extend _ hg).carrier
      (B.listed (B.index_lt hα) (apply F α) (B.res G α))

variable {B : Book M} {F U k c S γ : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Each thin relation appearing in a particular final extension occurs arbitrarily
late with correct tests for all generics over the prefix. -/
theorem Lists.stage (h : Lists M F U k c) (hg : IsGeneric (B.poset B.index_top) G)
    (hs : FreePoset.Thin (M.extend _ hg).carrier S) (hγ : γ ∈ κ) :
    ∃ α, ∃ hα : α ∈ κ, γ ∈ α ∧ apply k α = zfNat 3 ∧
      B.listed (B.index_lt hα) (apply F α) (B.res G α) = S ∧ Reliable B F U c hα := by
  obtain ⟨f, hf, u, hu, he, ht⟩ := h.exists_names hg hs
  obtain ⟨β, hβ, hb⟩ := fsNicePreorder_support_bound hf
  obtain ⟨δ, hδ, hd⟩ := fsNicePreorder_support_bound hu
  obtain ⟨ξ, hξ, hβξ, hδξ⟩ := FilteredBook.exists_max hβ hδ
  obtain ⟨η, hη, hξη, hγη⟩ := FilteredBook.exists_max hξ hγ
  obtain ⟨α, hα, hηα, hf', hu', hk⟩ :=
    h.late f hf u hu _ (zfNat_mem_iff.mpr (by decide : 3 < 4)) η hη
  have hγα := (isOrdinal_aleph2In.mem hγ).mem_of_subset_of_mem
    (isOrdinal_aleph2In.mem hα) hγη hηα
  have hi := B.index_lt hα
  have hηα' := B.subset_of_mem hi hηα
  have eql {K} (hk : IsGeneric (B.poset B.index_top) K) :
      B.listed hi f (B.res K α) = B.listed B.index_top f K :=
    FilteredBook.evalRel_eq B.mem B.func hα hβ (fun _ h ↦ hηα' (hξη (hβξ h))) hb hk
      (Book.res_generic B.index_top hi (B.index_subset hi) hk) rfl
  refine ⟨α, hα, hγα, hk, hf' ▸ (eql hg).trans he, ⟨?_, ?_⟩⟩
  swap
  · intro L hl
    rw [hf', eql hl]
    exact (ht L hl).1
  intro K hK
  obtain ⟨L, hl, -, rfl⟩ := Book.exists_extend B.index_top hi (B.index_subset hi) hK
    (empty_mem_fsDomain aleph2In_mem) (by rw [restrict_empty_left]; exact hK.one_mem)
  have eqr : B.listed hi u (B.res L α) = B.listed B.index_top u L :=
    FilteredBook.evalRel_eq B.mem B.func hα hδ (fun _ h ↦ hηα' (hξη (hδξ h))) hd hl hK rfl
  have hm := Book.extend_mono B.index_top hi (B.index_subset hi) hl hK
  have h1 := (B.aleph1_stage B.index_top hl).trans (B.aleph1_stage hi hK).symm
  rw [hf', hu', eql hl, eqr]
  obtain ⟨ht', he'⟩ := ht L hl
  exact ⟨ht'.anti hm h1 (eql hl ▸ B.listed_mem hi hf hK), he'⟩

end TopologyByExample.Forcing.OrbitList
