/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerQSet
public import TopologyByExample.Theorems.HomeomorphInvariance
public import Mathlib.Topology.Instances.Shrink

/-!
# Spread and extent without uncountable Q-sets

Apply the sequence extraction to separable Fréchet–Urysohn spaces
in any universe. Closed discrete sets require only normality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Cardinal Filter Topology TopologicalSpace PsiPartitions

private theorem extent {X : Type} [TopologicalSpace X] [SeparableSpace X]
    [FrechetUrysohnSpace X] [T2Space X] [NormalSpace X] (h : ¬LargeQ) :
    ∀ S : Set X, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro S hs
  by_contra! hn
  have hc : IsClosed S := isClosed_iff_accPt.mpr fun x he ↦ (hn x he).elim
  have hd : IsDiscrete S := isDiscrete_iff_discreteTopology.mpr
    (discreteTopology_of_noAccPts fun x _ ↦ hn x)
  obtain ⟨T, ht, he⟩ := exists_qSet hc hd
  exact h ⟨T, fun hT ↦ hs (le_aleph0_iff_set_countable.mp (he.ge.trans hT.le_aleph0)), ht⟩

/-- Distinct limits require different sequences from a dense set. -/
theorem small (X : Type*) [TopologicalSpace X] [T2Space X]
    [SeparableSpace X] [FrechetUrysohnSpace X] : Small.{0} X := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  choose u hu ht using fun x : X ↦ mem_closure_iff_seq_limit.mp (hd x)
  let f (x : X) (n : ℕ) := e ⟨u x n, hu x n⟩
  refine small_of_injective (f := f) fun x y h ↦ ?_
  have heq : u x = u y := funext fun n ↦ congrArg Subtype.val (he (congrFun h n))
  exact tendsto_nhds_unique (ht x) (heq.symm ▸ ht y)

variable {X : Type*} [TopologicalSpace X] [T2Space X]
  [SeparableSpace X] [FrechetUrysohnSpace X]

theorem extent_of_no_q [NormalSpace X] (h : ¬LargeQ) :
    ∀ S : Set X, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) := by
  let := small X
  let e := (Shrink.homeomorph.{0} X).symm
  have : T2Space (Shrink.{0} X) := (Homeomorph.t2Space_iff e).mpr inferInstance
  have : SeparableSpace (Shrink.{0} X) :=
    (Homeomorph.separableSpace_iff e).mpr inferInstance
  have : FrechetUrysohnSpace (Shrink.{0} X) :=
    (Homeomorph.frechetUrysohnSpace_iff e).mpr inferInstance
  have : NormalSpace (Shrink.{0} X) := (Homeomorph.normalSpace_iff e).mpr inferInstance
  exact (Homeomorph.countableExtent_iff e).mp (extent h)

theorem spread_of_no_q [CompletelyNormalSpace X] (h : ¬LargeQ) : CountableSpread X := by
  let := small X
  let e := (Shrink.homeomorph.{0} X).symm
  have : T2Space (Shrink.{0} X) := (Homeomorph.t2Space_iff e).mpr inferInstance
  have : SeparableSpace (Shrink.{0} X) :=
    (Homeomorph.separableSpace_iff e).mpr inferInstance
  have : FrechetUrysohnSpace (Shrink.{0} X) :=
    (Homeomorph.frechetUrysohnSpace_iff e).mpr inferInstance
  have : CompletelyNormalSpace (Shrink.{0} X) :=
    (Homeomorph.completelyNormalSpace_iff e).mpr inferInstance
  exact (Homeomorph.countableSpread_iff e).mp (countable_spread h)

end TopologyByExample.GammaTowers
