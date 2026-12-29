/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Combine
import TopologyByExample.Forcing.HechlerSplitting.Matched
import TopologyByExample.Forcing.HechlerSplitting.Shift

/-!
# Iterations revisiting fixed orders

A coordinate of a generic filter at a visit to a fixed order supplies a
generic filter for that order over the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitVisit

variable {M : CTM.{u}} {B : Book M} {S : ZFSet.{u}} {L : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

/-- The fixed relation occurs at arbitrarily late stages independently of
the generic filter up to that point. -/
@[expose] def Late (B : Book M) (S : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, ∃ β, ∃ hβ : β ∈ κ, α ∈ β ∧
    ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K → B.rel hβ K = S

/-- The extension contains a filter on the fixed order generic over the ground model. -/
theorem supplies (hgood : ∀ β ∈ κ, B.Good β) (hlate : Late B S)
    (hl : IsGeneric (B.poset B.index_top) L) :
    ∃ g ∈ (M.extend _ hl).carrier, Hechler.IsGenericSet M.carrier W S g := by
  obtain ⟨β, hβ, -, he⟩ := hlate W aleph1In_mem_aleph2In
  have hk := Book.res_generic B.index_top (B.index_lt hβ) (B.index_subset (B.index_lt hβ)) hl
  have hg := Book.coord_generic B.index_top hl hβ (hgood _ hβ)
  rw [he _ hk] at hg
  exact ⟨_, Book.coord_mem_ext B.index_top hl hβ, hg.sub, hg.zero, hg.up, hg.dir,
    fun D hd ↦ hg.meets D (Book.subset_ext _ hk hd)⟩

end TopologyByExample.Forcing.OrbitVisit
