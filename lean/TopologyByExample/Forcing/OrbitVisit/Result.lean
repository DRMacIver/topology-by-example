/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Linked
public import TopologyByExample.Forcing.OrbitVisit.Run
public import TopologyByExample.Forcing.OrbitVisit.Test
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Testing compatibility by revisiting the second order

If the first order remains ccc in all completions of a given prefix, the
product test with any order revisited later holds in the prefix itself.
For a list in the prefix, choose a completion catching many second coordinates.
The pair found in that completion already witnesses the required conclusion,
since the first uncountable ordinal is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitVisit

variable {M : CTM.{u}} {B : Book M} {S R α : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

/-- Persistence of the first order along the iteration suffices for its
product test with a fixed order used cofinally often. -/
theorem linked (hgood : ∀ β ∈ κ, B.Good β) (hlate : Late B S)
    (hα : α ∈ κ) (hG : IsGeneric (B.poset (B.index_lt hα)) G)
    (hR : R ∈ (M.extend _ hG).carrier)
    (hfuture : ∀ L, ∀ hl : IsGeneric (B.poset B.index_top) L, B.res L α = G →
      StageRule.IsCountablePreorder (M.extend _ hl).carrier R) :
    OrbitReserve.Linked (M.extend _ hG).carrier W R S := by
  intro f hf hall
  obtain ⟨L, hl, hr, g, hg, hd, hu⟩ := hlate.extend hgood hα hG hf hall
  have hs : B.ext α G ⊆ B.ext κ L := by
    rw [← hr]
    exact Book.ext_res_subset B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)) hl
  rw [← B.aleph1_stage B.index_top hl] at hd hu ⊢
  exact hu.find_pair (hs hf) hg hd (hs hR) (hfuture L hl hr)

end TopologyByExample.Forcing.OrbitVisit
