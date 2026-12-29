/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Combine
public import TopologyByExample.Forcing.OrbitTree.Basic

/-!
# Reading the branch at every stage

The first coordinate of any nonempty generic prefix is generic for the original order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitTree

open TransitiveModel

/-- Projecting a generic filter to the first coordinate. -/
theorem coord_generic {M : CTM.{u}} {B : Book M} {R α : ZFSet.{u}}
    {hα : B.Index α} {G : Set ZFSet.{u}} (hb : B.Good ∅)
    (hf : ∀ h₀ : ∅ ∈ aleph2In M.carrier, ∀ K, IsGeneric (B.poset (B.index_lt h₀)) K →
      B.rel h₀ K = R)
    (hG : IsGeneric (B.poset hα) G) (hpos : ∅ ∈ α) :
    Hechler.IsGenericSet M.carrier (aleph1In M.carrier) R (B.coord G ∅) := by
  have h₀ := B.index_of_mem hα hpos
  have h := B.index_subset hα hpos
  have hs : (insert ∅ ∅ : ZFSet.{u}) ⊆ α := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hh
    exacts [hpos, (ZFSet.notMem_empty _ hh).elim]
  have hi := B.index_succ h
  have h₁ := Book.res_generic hα hi hs hG
  have hk := Book.res_generic hi h₀ (ZFSet.empty_subset _) h₁
  have hg := Book.coord_isGenericSet h hb h₁
  rw [hf h _ hk, Book.coord_res hα hi hs hG (ZFSet.mem_insert _ _)] at hg
  exact ⟨hg.sub, hg.zero, hg.up, hg.dir, fun D hd ↦ hg.meets D (Book.subset_ext _ hk hd)⟩

end TopologyByExample.Forcing.OrbitTree
