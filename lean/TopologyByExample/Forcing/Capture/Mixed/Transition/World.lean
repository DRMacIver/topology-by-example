/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Transition.Step
public import TopologyByExample.Forcing.Iteration.ValuationGraph

/-!
# Equality of the tagged and two-step generic extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages CaptureLift

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q : ForcingPoset M.carrier} {R : ForcedPosetData M P} {G J H : Set ZFSet.{u}}
  {A B C D E F I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {t₀ : Presented R i}

/-- Recover one coordinate filter from the other using the table of
evaluations in the first extension. -/
theorem recover (t : Presented R i) (hj : IsGeneric t.poset J)
    (hg : IsGeneric P (part P J)) (hw : (M.extend P hg).carrier ⊆ W) :
    genericSet (twoStepPoset M P R) (t.dense.image J) ∈ W ↔
      genericSet (R.eval hg) (secondFilter t J) ∈ W := by
  have hv : M.carrier ⊆ W := Set.Subset.trans (subset_genericExtension _ hg.one_mem) hw
  have hH := pairs_generic t hj
  have hS := second_generic t hj hg
  have hG := hw (genericSet_mem_genericExtension _ hg.toIsFilter)
  have hB := hv R.B_mem
  obtain ⟨E, he, he'⟩ := CSIter.valuation_graph hG (fun _ ↦ mem_genericSet hg.subset) hB
  constructor
  · intro h
    have hd : Definable1 W fun y ↦ ∃ p ∈ genericSet P (part P J), ∃ σ ∈ R.B,
        ZFSet.pair p σ ∈ genericSet (twoStepPoset M P R) (t.dense.image J) ∧
          ZFSet.pair σ y ∈ E := by zfdef
    refine CSIter.genericSet_mem hS (hw (R.eval hg).P_mem) hd fun y _ ↦ ?_
    constructor
    · rintro ⟨p, hp, σ, hσ, rfl⟩
      have hb := (mem_twoStepP.mp (hH.subset hσ)).2.1
      exact ⟨_, (mem_genericSet hg.subset).mpr hp, _, hb,
        (mem_genericSet hH.subset).mpr hσ, (he' _ hb _).mpr rfl⟩
    rintro ⟨p, hp, σ, hb, hσ, hy⟩
    exact ⟨_, (mem_genericSet hg.subset).mp hp, _, (mem_genericSet hH.subset).mp hσ,
      ((he' _ hb _).mp hy).symm⟩
  intro h
  have hd : Definable1 W fun z ↦ ∃ p ∈ genericSet P (part P J), ∃ σ ∈ R.B,
      z = ZFSet.pair p σ ∧ ∃ y ∈ genericSet (R.eval hg) (secondFilter t J),
        ZFSet.pair σ y ∈ E := by zfdef
  refine CSIter.genericSet_mem hH (hv (twoStepP_mem _ _ _)) hd fun z hz ↦ ?_
  obtain ⟨p, _, σ, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
    (show z ∈ twoStepP M P R from hz))
  constructor
  · intro h'
    obtain ⟨hp, hy⟩ := (active t hj hg hz).mp h'
    exact ⟨_, (mem_genericSet hg.subset).mpr hp, _, hb, rfl,
      _, (mem_genericSet hS.subset).mpr hy, (he' _ hb _).mpr rfl⟩
  rintro ⟨a, ha, τ, _, heq, y, hy, hy'⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  rw [(he' _ hb _).mp hy'] at hy
  exact (active t hj hg hz).mpr
    ⟨(mem_genericSet hg.subset).mp ha, (mem_genericSet hS.subset).mp hy⟩

/-- Factoring the tagged step gives the whole extension. -/
theorem step_world (t : Presented R i) (hn : Normal P) (hj : IsGeneric t.poset J)
    (hg : IsGeneric P (part P J)) :
    (M.extend _ hj).carrier =
      ((M.extend P hg).extend (R.eval hg) (second_generic t hj hg)).carrier := by
  have hH := pairs_generic t hj
  have hS := second_generic t hj hg
  have he : (M.extend _ hj).carrier = (M.extend _ hH).carrier := t.dense.extension hj
  apply Set.Subset.antisymm
  · have hw : (M.extend P hg).carrier ⊆ ((M.extend P hg).extend _ hS).carrier :=
      subset_genericExtension _ hS.one_mem
    rw [he]
    exact genericExtension_subset_of_mem _ hH.subset
      (Set.Subset.trans (subset_genericExtension _ hg.one_mem) hw)
      ((recover t hj hg hw).mpr (genericSet_mem_genericExtension _ hS.toIsFilter))
  · have hw : (M.extend P hg).carrier ⊆ (M.extend _ hj).carrier :=
      (CaptureLift.cut t hn).extension _
    refine genericExtension_subset_of_mem _ hS.subset hw ((recover t hj hg hw).mp ?_)
    rw [he]
    exact genericSet_mem_genericExtension _ hH.toIsFilter

end TopologyByExample.Forcing.CaptureMixed
