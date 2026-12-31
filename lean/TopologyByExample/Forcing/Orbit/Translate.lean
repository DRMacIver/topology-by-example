/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Answers
public import TopologyByExample.Forcing.OrbitFree.Edges
public import TopologyByExample.Forcing.Orbit.Invariant

/-!
# The order of a factor is constant on each orbit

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

variable {p : Plan M} {V : Set ZFSet.{u}} [TransitiveModel V] {hα : B.Index α}

local notation "P" => B.poset hα

/-- The parameter of a single factor depends only on the orbit of the filter. -/
theorem parameter_move (s : First B p.R) (a : Action P W p.A) (hpos : ∅ ∈ α)
    (hv : M.carrier ⊆ V) (hw : aleph1In V = W) (hh : h ∈ Γ) (hc : h ⊆ apply p.C α)
    (hG : IsGeneric P G) (hm : genericSet P G ∈ V) :
    p.parameter V α (genericSet P (move P p.A h G)) = p.parameter V α (genericSet P G) := by
  have he (H) (hH : IsGeneric P H) : OrbitReals.read (aleph1In V) p.D (genericSet P H) =
      OrbitTree.branch W p.D (B.coord H ∅) := by
    rw [hw, OrbitReals.read_eq hH]
  have hhv := show h ∈ finSubsetsIn V (aleph1In V) from (flips_eq hv hw).symm ▸ hh
  have hl (g) (hg : g ∈ finSubsetsIn V (aleph1In V)) (_ : g ⊆ apply p.C α) :=
    answer_mul a hv hw (g := g) ((flips_eq hv hw) ▸ hg) hh hG hm
  unfold parameter request
  rw [he _ (a.generic hh hG), he _ hG, p.table.branch_flip p.layout s a hh hG hpos]
  split
  · exact OrbitTarget.target_translate hhv hc hl
  exact OrbitFree.amalgam_translate hhv hc hl

theorem selected_move (s : First B p.R) (a : Action P W p.A) (hpos : ∅ ∈ α)
    (hv : M.carrier ⊆ V) (hw : aleph1In V = W) (hh : h ∈ Γ) (hc : h ⊆ apply p.C α)
    (hG : IsGeneric P G) (hm : genericSet P G ∈ V) :
    p.selected V α (genericSet P (move P p.A h G)) = p.selected V α (genericSet P G) := by
  have hc' := apply_mem p.layout.sets (B.index_mem hα)
  have he : hull (B.poset hα).P Γ p.A (apply p.C α) (genericSet P (move P p.A h G)) =
      hull (B.poset hα).P Γ p.A (apply p.C α) (genericSet P G) := by
    rw [← a.sat_set hc' (a.generic hh hG), ← a.sat_set hc' hG, a.sat_move hh hc]
  unfold selected factor
  have hr := parameter_move s a hpos hv hw hh hc hG hm
  unfold parameter at hr
  rw [hr, flips_eq hv hw]
  exact congrArg (OrbitSelection.select V p.L (apply p.k α) (p.parameter V α (genericSet P G))) he

end Plan

end TopologyByExample.Forcing.Orbit
