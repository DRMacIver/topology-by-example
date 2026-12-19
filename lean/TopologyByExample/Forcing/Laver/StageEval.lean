/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SuslinNSVModel
import all TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# A set of values for the names at a successor stage

Apply the valuation recursion to the entire set of names. The
resulting graph can be used by bounded formulas in any larger
transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverAgreement

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Given an internal parameter representing a filter, the evaluations
of all names in a prescribed set can be read from one internal graph. -/
theorem valuation_graph {G : Set ZFSet.{u}} {g B : ZFSet.{u}} (hg : g ∈ M)
    (he : ∀ p, p ∈ g ↔ p ∈ G) (hB : B ∈ M) :
    ∃ E ∈ M, ∀ τ ∈ B, ∀ y, ZFSet.pair τ y ∈ E ↔ y = val G τ := by
  have hm : wfRec (valRecStep g) B ∈ M :=
    wfRec_mem (fun _ hx _ hr ↦ valRecStep_mem hg hx hr) (definable3_valRecStep hg) hB
  obtain ⟨-, hs, hp⟩ := wfRec_valRecStep_spec he B
  refine ⟨_, hm, fun τ hτ y ↦ ⟨fun h ↦ ?_, fun hy ↦ ?_⟩⟩
  · obtain ⟨σ, heq⟩ := hp _ h
    obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp heq
    exact hy
  subst y
  exact hs τ hτ (wfRec_valRecStep_spec he τ).1

/-- Represent a generic filter by separation using a definable
membership test on conditions in the larger transitive model. -/
theorem genericSet_mem {N : Set ZFSet.{u}} [TransitiveModel N] {P : ForcingPoset M}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hp : P.P ∈ N)
    {Q : ZFSet.{u} → Prop} (hd : Definable1 N Q) (he : ∀ p ∈ P.P, p ∈ G ↔ Q p) :
    genericSet P G ∈ N := by
  have hEq : genericSet P G = ZFSet.sep Q P.P := by
    refine ZFSet.ext fun p ↦ ?_
    rw [mem_genericSet hG.subset, ZFSet.mem_sep]
    exact ⟨fun h ↦ ⟨hG.subset h, (he _ (hG.subset h)).mp h⟩,
      fun h ↦ (he _ h.1).mpr h.2⟩
  rw [hEq]
  exact sep_mem_of_definable hd hp

end TopologyByExample.Forcing.LaverAgreement
