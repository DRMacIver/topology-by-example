/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerPoints.NoMartin
public import TopologyByExample.Forcing.Iteration.Iterand.Basic
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.ProperIteration.CH
import TopologyByExample.Forcing.ProperPreservation.Decided

/-!
# Martin's axiom fails after preserving disjoint finite rows

Over a ground model of CH, keep a family of ℵ₁ partial selectors by
preserving a single relation with disjoint finite rows at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerPoints

open TransitiveModel RowHitting ProperIteration ProperPreservation StageReflect

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}

/-- Iterating posets preserving the rows keeps a witness against Martin's axiom. -/
theorem Rows.not_martin_final {e : ZFSet.{u}} (h : Rows e) (he : e ∈ M.carrier)
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hrow : Supplies S fun N Q ↦ RowPreservingFor N.carrier Q e)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) :
    ¬ MartinAxiomAleph1In (finalModel hG).carrier := by
  have hΓ := selectors_mem he
  have hc := catchesRows_iterate hAll.proper isLimitOrdinal_aleph2In.2.2 he h.nonempty
    hrow.stage (ZFSet.mem_insert _ _) hG hΓ (h.catches he)
  refine h.not_martin (ground_subset hG he) (ground_subset hG hΓ)
    (fun _ h ↦ (mem_selectors.mp h).2) (fun _ h _ hj ↦ tail_mem_selectors h hj) ?_ hc
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  rw [h1]
  exact (hasInjectionIn_trans hΓ (powersetIn_mem omega_mem) aleph1In_mem
    (hasInjectionIn_of_subset hΓ ZFSet.sep_subset) hCH).mono (ground_subset hG)

end TopologyByExample.Forcing.TowerPoints
