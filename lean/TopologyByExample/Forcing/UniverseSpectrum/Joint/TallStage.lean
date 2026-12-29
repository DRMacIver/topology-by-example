/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Small
public import TopologyByExample.Forcing.NarrowColumns.Columns
public import TopologyByExample.Forcing.NarrowColumns.Tree
public import TopologyByExample.Forcing.NarrowSplitting.Family
public import TopologyByExample.Forcing.SmallSplitting.Reaping
public import TopologyByExample.Forcing.Tall.Sigma
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallBase
import TopologyByExample.Forcing.Universe.QSet

/-!
# Common output of narrow iterations

Retain the bound on tests as well as the cardinals. It is this bound
that gives splitting columns after the last tree step. That step is
strict because it removes the uncountable Q-sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel Tall _root_.TopologyByExample.Forcing.SplittingColumns

/-- The hypotheses for splitting columns, retained even before a final tree step. -/
structure ColumnsStage (N : CTM.{u}) : Prop where
  tower : ¬ TowerNumberEqAleph1In N.carrier
  continuum : ContinuumEqAleph3In N.carrier
  power : PowerAleph2LeContinuumIn N.carrier
  splits : SplitsSmall N.carrier
  small : SplittingNumberLeAleph2In N.carrier
  tests : BoundedTestsIn N.carrier (aleph2In N.carrier)

section

variable {M : CTM.{u}} {book raw : ZFSet.{u}} {G : Set ZFSet.{u}}
  {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc (narrow M.carrier).L (narrow M.carrier).names book}

/-- The narrow support bounds give both a small splitting family and bounded tests. -/
theorem ColumnsStage.of_values (hp : TallPowers M)
    (hcc : ∀ α (hα : α ∈ insert (narrow M.carrier).L (narrow M.carrier).L),
      HasCCC M.carrier ((narrow M.carrier).poset book hb hbf α hα))
    (hG : IsGeneric ((narrow M.carrier).poset book hb hbf
      (narrow M.carrier).L (ZFSet.mem_insert _ _)) G)
    (ht : ¬ TowerNumberEqAleph1In (M.extend _ hG).carrier)
    (hc : ContinuumEqAleph3In (M.extend _ hG).carrier)
    (hpow : PowerAleph2LeContinuumIn (M.extend _ hG).carrier)
    (hs : SplitsSmall (M.extend _ hG).carrier) : ColumnsStage (M.extend _ hG) :=
  ⟨ht, hc, hpow, hs, (narrow M.carrier).small_splitting hb hbf hG rfl rfl hp.1 hcc hs,
    (narrow M.carrier).boundedTestsIn hb hbf hG rfl rfl hp.1 hcc ht⟩

/-- For a test extending the σ-centred orders, only reflection and pullbacks remain. -/
theorem ColumnsStage.of_policy {A : Set ZFSet.{u} → ZFSet.{u} → Prop} (hp : TallPowers M)
    (h : Policy (narrow M.carrier) hb hbf raw A)
    (hhit : ∀ F ∈ (narrow M.carrier).names, ∀ β ∈ (narrow M.carrier).L,
      ∃ α ∈ (narrow M.carrier).L, β ∈ α ∧ apply raw α = F)
    (hG : IsGeneric ((narrow M.carrier).poset book hb hbf
      (narrow M.carrier).L (ZFSet.mem_insert _ _)) G)
    (hr : Reflects (narrow M.carrier) hb hbf hG A)
    (ht : Pulls (M.extend _ hG).carrier (aleph1In M.carrier) (A (M.extend _ hG).carrier)
      (IsSigmaCentredIn (M.extend _ hG).carrier)) : ColumnsStage (M.extend _ hG) := by
  obtain ⟨-, ht, hc, hpow, hs⟩ := h.sigma_values hp.2 hhit hG hr ht
  exact of_values hp h.all_ccc hG ht hc hpow hs

theorem ColumnsStage.columns (h : ColumnsStage M) : SplittingColumnsIn M.carrier :=
  h.tests.splittingColumnsIn aleph2In_mem h.continuum.1 h.continuum.2 h.power

theorem ColumnsStage.reaping (h : ColumnsStage M) : ReapingNumberEqContinuumIn M.carrier :=
  h.splits.reaping h.continuum

end

theorem ColumnsStage.strict {M : CTM.{u}} (h : ColumnsStage M)
    {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    (hq : ¬ ExistsQSetIn (M.extend _ hg).carrier) :
    M.carrier ⊂ (M.extend P hg).carrier :=
  strict_change hg (fun N ↦ ¬ ExistsQSetIn N.carrier)
    (fun hn ↦ hn (existsQSetIn_of_not_towerNumberEqAleph1In h.tower)) hq

end TopologyByExample.Forcing.Signed
