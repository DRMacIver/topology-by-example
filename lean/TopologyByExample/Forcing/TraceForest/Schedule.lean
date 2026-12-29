/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.Cohen
public import TopologyByExample.Forcing.TraceForest.Rule
public import TopologyByExample.Forcing.Iteration.Iterand.Mix
public import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.IndependentSplitting.GenericBook
import TopologyByExample.Forcing.MixedIteration.Reserve

/-!
# Alternating the common forest and Cohen forcing

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open ProperIteration

variable {M : CTM.{u}} {A : ZFSet.{u}} {B : Book M}

local notation "κ" => aleph2In M.carrier
local notation "W" => aleph1In M.carrier

/-- At every even stage we specialise the chosen forest. At odd stages we
add Cohen reals using the same copy of Cohen forcing throughout. -/
structure Schedule (B : Book M) (A : ZFSet.{u}) : Prop where
  even : ∀ α, ∀ hα : α ∈ κ, α ∈ evens κ → ∀ K, ∀ hk : IsGeneric (B.poset (B.index_lt hα)) K,
    Special (M.extend _ hk).carrier (B.rel hα K)
      (genericSet (B.poset (B.index_lt hα)) K) α A
  odd : ∀ α, ∀ hα : α ∈ κ, α ∉ evens κ → ∀ K, IsGeneric (B.poset (B.index_lt hα)) K →
    (∃ π ∈ M.carrier, Strings W (B.rel hα K) π) ∧ CountableTraces W (B.rel hα K)

theorem Ground.exists_schedule (h : Ground M A) : ∃ B : Book M, Schedule B A := by
  obtain ⟨R, hr, π, hπ, hR, ht⟩ := exists_strings M.carrier
  obtain ⟨B, hb⟩ := (h.followable.on_stages (Book.followable_constant hr hR.sub)
    (evens_mem aleph2In_mem)).exists_book
  refine ⟨B, fun α hα he ↦ (hb _ hα).choose_spec.2.1 he, fun α hα ho K hk ↦ ?_⟩
  have he : B.rel hα K = R := (hb _ hα).choose_spec.2.2 ho K hk
  rw [he]
  exact ⟨⟨π, hπ, hR⟩, ht⟩

private theorem Schedule.info (h : Schedule B A) {α : ZFSet.{u}} (hα : α ∈ κ)
    {K : Set ZFSet.{u}} (hk : IsGeneric (B.poset (B.index_lt hα)) K) :
    Book.IsCccOrder (M.extend _ hk).carrier W (B.rel hα K) ∧
      CountableTraces W (B.rel hα K) := by
  have hw := B.aleph1_stage _ hk
  by_cases he : α ∈ evens κ
  · obtain ⟨hc, ht, -⟩ := h.even α hα he K hk
    rw [hw] at hc ht
    exact ⟨hc, ht⟩
  obtain ⟨⟨π, hπ, hR⟩, ht⟩ := h.odd α hα he K hk
  refine ⟨?_, ht⟩
  rw [← hw] at hR ⊢
  exact hR.order (subset_genericExtension _ hk.one_mem hπ)

theorem Schedule.good (h : Schedule B A) {α : ZFSet.{u}} (hα : α ∈ κ) :
    B.Good α := (B.good_iff hα).mpr fun _ hk ↦ (h.info hα hk).1

theorem Schedule.traces (h : Schedule B A) :
    ∀ β, ∀ hβ : β ∈ κ, B.Good β → ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K →
      CountableTraces W (B.rel hβ K) := fun _ hβ _ _ hk ↦ (h.info hβ hk).2

end TopologyByExample.Forcing.TraceForest
