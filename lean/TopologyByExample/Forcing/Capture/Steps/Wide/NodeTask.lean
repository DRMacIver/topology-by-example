/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula
public import TopologyByExample.Forcing.Capture.Steps.Wide.FanTest
public import TopologyByExample.Forcing.FormulaMeta.Parameters
public import TopologyByExample.Forcing.Internal.Choose

/-!
# Choosing the filters of a fan independently

Each finite word has a local requirement on its filter. Use
definable choice to assemble simultaneous answers, then keep
the rows of trees which use this family. The generic stem need not
be known when these answers are chosen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureIteration TreePoset CaptureFormula

/-- A condition on a filter, the parameter, the cut, the request and the node. -/
structure NodeTask where
  /-- The condition to impose at a particular node. -/
  test : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- It is given by one formula in all prefix extensions. -/
  uniform : Uniform fun V _ ρ ↦ test V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)

namespace NodeTask

variable (A : NodeTask.{u})

/-- A family meeting the task at each node and presenting a row for each stem. -/
def Presents (V : Set ZFSet.{u}) [TransitiveModel V] (m Z i Y W : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, IsFamily V U ∧ FanRows V m U W ∧
    ∀ t ∈ finSeqs ZFSet.omega, A.test V (fanAt U t) Z i Y t

theorem presents : Uniform.{u} fun V _ ρ ↦ A.Presents V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Presents
  uform_auto [family_uniform, uniform_fanRows, words_term, A.uniform, fan_term]

/-- Run the task on a numbering of stems and a parameter fixed in the ground. -/
def request : Requirement.{u} where
  test V _ W z i Y := ∃ m ∈ V, ∃ Z ∈ V, z = ZFSet.pair m Z ∧ A.Presents V m Z i Y W
  uniform := by uform_auto [A.presents]

variable {V : Set ZFSet.{u}} [TransitiveModel V] {m Z i Y W : ZFSet.{u}}

theorem request_iff (hm : m ∈ V) (hz : Z ∈ V) :
    A.request.test V W (ZFSet.pair m Z) i Y ↔ A.Presents V m Z i Y W := by
  constructor
  · rintro ⟨m', -, Z', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  exact fun h ↦ ⟨_, hm, _, hz, rfl, h⟩

/-- It suffices to answer each local request individually. -/
theorem choose (hm : Numbering V m) (hz : Z ∈ V) (hi : i ∈ V) (hy : Y ∈ V)
    (h : ∀ t ∈ finSeqs ZFSet.omega, ∃ U ∈ V, Narrow.IsUltra V U ∧ A.test V U Z i Y t) :
    ∃ W ∈ V, A.Presents V m Z i Y W := by
  have hd : Definable2 V fun t U ↦ Narrow.IsUltra V U ∧ A.test V U Z i Y t := by
    zfparams [hz, hi, hy] using [ultra, A.uniform]
  obtain ⟨U, hu, _, _, hf, hr⟩ := exists_selector_in_model (finSeqs_mem_of_mem omega_mem) hd h
  have hg := isFunction_of_isFunc hf
  have hh := IsFamily.graph hg (fun t ht ↦ (hr t ht).1)
  obtain ⟨W, hw, hW⟩ := (familySystem hu hh).rows hm.mem aleph1In_mem
  refine ⟨_, hw, U, hu, hh, (familyRows_iff hu hh hw).mpr hW, fun t ht ↦ ?_⟩
  rw [fanAt_graph hg]
  exact (hr t ht).2

end NodeTask


end TopologyByExample.Forcing.CaptureWide
