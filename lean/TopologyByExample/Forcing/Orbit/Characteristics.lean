/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Selection
public import TopologyByExample.Forcing.OrbitCardinals.Result
public import TopologyByExample.Forcing.OrbitReals.Negative

/-!
# Separating the tower number from the splitting number

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

namespace Plan

variable {p : Plan M}

/-- No code for a fixed list of reals can record all the bits of the first
branch. Turning the list into a Q-set would give such a code. -/
theorem Core.tower (s : p.Core B) (hG : IsGeneric (B.poset B.index_top) G) :
    TowerNumberEqAleph1In (M.extend _ hG).carrier := by
  have a := s.action B.index_top
  refine OrbitReals.towerNumberEqAleph1In hG p.layout.start.table a p.fixed.all fun δ hδ ↦ ?_
  exact p.table.branch_flip p.layout s.first a (singleton_mem_finSubsetsIn aleph1In_mem hδ) hG
    (omega_subset_alephNatIn 2 ZFSet.omega_zero)

/-- The two cofinal families of orders which do not take parameters. -/
theorem Core.cardinals (s : p.Core B) (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
    ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  refine OrbitCardinals.cardinals p.lists p.layout.codes s.good ?_ hG
  intro α hα hn hk H hh
  have hl : apply p.k α ∈ zfNat 3 := by
    rcases hk with h | h
    · exact h.symm ▸ zfNat_mem_iff.mpr (show 0 < 3 by decide)
    exact h.symm ▸ zfNat_mem_iff.mpr (show 1 < 3 by decide)
  exact ⟨_, (s.small α hα hl).later hn hh, factors_pre, _,
    s.kind (hα := hα) hn hh (hk.imp_right Or.inl)⟩

end Plan

end TopologyByExample.Forcing.Orbit
