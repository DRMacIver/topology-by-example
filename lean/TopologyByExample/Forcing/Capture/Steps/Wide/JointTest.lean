/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.StepFormula
public import TopologyByExample.Forcing.Capture.Steps.Wide.TreeChoice

/-!
# Scheduling two kinds of request with a marker

An ordinary label set is sent unchanged to the first requirement.
Presence of the marker routes the request to the second requirement
after removing the marker. Each requirement has its own parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureIteration CaptureFormula CaptureTraces

/-- Combine an ordinary and a marked task, using the parameter
`parameters τ a b` for marker `τ` and the two individual parameters. -/
def joint (R T : Requirement.{u}) : Requirement.{u} where
  test V _ W z i Y := ∃ τ ∈ V, ∃ a ∈ V, ∃ b ∈ V, z = parameters τ a b ∧
    (τ ∉ Y → R.test V W a i Y) ∧ (τ ∈ Y → T.test V W b i (Y \ {τ}))
  uniform := by
    unfold parameters
    uform_auto [R.uniform, T.uniform]

/-- The ordinary task with a numbering and a stage parameter. -/
def fans (L : Auxiliary.{u}) : Requirement.{u} where
  test V _ W z i Y := ∃ m ∈ V, ∃ Z ∈ V, z = ZFSet.pair m Z ∧ FanTest L V m Z i Y W
  uniform := by uform_auto [uniform_fanTest L]

/-- The marked task uses generators for the algebra of configuration tests. -/
def trees : Requirement.{u} where
  test V _ W z _ Y := With4 V z fun X S A t ↦
    ∃ C ∈ V, ∃ K ∈ V, t = ZFSet.pair C K ∧ TreeChoice V X S (generated V S A) C K Y W
  uniform := by
    unfold With4 pack
    uform_auto [uniform_treeChoice, Term.generated]

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S A C K W τ a b m Z i Y : ZFSet.{u}}

theorem joint_iff (R T : Requirement.{u}) (ht : τ ∈ V) (ha : a ∈ V) (hb : b ∈ V) :
    (joint R T).test V W (parameters τ a b) i Y ↔
      (τ ∉ Y → R.test V W a i Y) ∧ (τ ∈ Y → T.test V W b i (Y \ {τ})) := by
  constructor
  · rintro ⟨τ', -, a', -, b', -, e, h⟩
    simp only [parameters, ZFSet.pair_inj] at e
    obtain ⟨rfl, rfl, rfl⟩ := e
    exact h
  exact fun h ↦ ⟨_, ht, _, ha, _, hb, rfl, h⟩

theorem fans_iff (L : Auxiliary.{u}) (hm : m ∈ V) (hz : Z ∈ V) :
    (fans L).test V W (ZFSet.pair m Z) i Y ↔ FanTest L V m Z i Y W := by
  constructor
  · rintro ⟨m', -, Z', -, e, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact h
  exact fun h ↦ ⟨_, hm, _, hz, rfl, h⟩

theorem trees_iff (hx : X ∈ V) (hs : S ∈ V) (ha : A ∈ V) (hc : C ∈ V) (hk : K ∈ V) :
    trees.test V W (pack X S A (ZFSet.pair C K)) i Y ↔
      TreeChoice V X S (generated V S A) C K Y W := by
  simp only [trees, with4_iff hx hs ha (pair_mem hc hk)]
  constructor
  · rintro ⟨C', -, K', -, e, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact h
  exact fun h ↦ ⟨_, hc, _, hk, rfl, h⟩

end TopologyByExample.Forcing.CaptureWide
