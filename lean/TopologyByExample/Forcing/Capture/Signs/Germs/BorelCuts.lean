/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.ProjectChart
public import TopologyByExample.Forcing.Capture.Iteration.Locate.ProjectConfigurations
public import TopologyByExample.Forcing.Capture.Iteration.Locate.TerminalGraph
public import TopologyByExample.Forcing.Capture.Iteration.Projection.AnswerSeeds
public import TopologyByExample.Forcing.Capture.Iteration.Projection.ChartLayers
public import TopologyByExample.Forcing.Capture.Signs.Germs.BorelSteps
public import TopologyByExample.Forcing.Capture.Iteration.Wide.AugmentedFull

/-!
# Borel restrictions of projected label arrays

Apply the domain recurrence to an array of labels and a chart of
parameters. The domain of a principal answer gives a Borel graph by
scalar projection. To go back one cut use the induction hypothesis for
the shorter interval and the composition law of the label maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureEvents
open CaptureLocate CaptureFrame CaptureWide CaptureRecurrence CaptureProjection

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i j δ f o Y E X S m b x A H α : ZFSet.{u}} {K : C.Iter f δ} {L : LabelPlan K o Y E}
  {J : C.Iter f j} {hj : j ⊆ δ} {c : Cuts M.carrier i j x}
  {v : ZFSet.{u} → Variable Y J} {R : CaptureRecurrence.Step M.carrier}

/-- Every approximation has a Borel graph on its chart image. -/
theorem BorelSteps.layers (B : BorelSteps L X S) (ho : o ⊆ i) (D : BorelBefore L X S J hj)
    (hm : m ∈ ZFSet.omega) (hb : b ∈ charts M.carrier X S m) (hv : VariableFamily S v)
    (he : VariableCode S v A) (ha : Named J.augmented S (tests M.carrier X S) A)
    (hr : Seeded J c (tuples M.carrier X m) R
      (fun n ↦ answerSeed J S (tuples M.carrier X m) b A (apply x n)))
    (h : Regular (orders J c) X m R H) (hα : α ∈ aleph1In M.carrier) :
    ∀ n, ∀ hn : n ∈ ZFSet.omega, AlongChart X S (tuples M.carrier X m) b
      ((orders J c).layer (tuples M.carrier X m) (apply H α) n)
      (fun t ↦ (L.projection (J.stage _ (c.inside n hn)) J (fun _ e ↦ c.lower hn (ho e))
        (J.ord.isTransitive _ (c.inside n hn)) hj).map.label (v t)) := by
  have hJ := B.kept j J hj
  have hb' := trans (charts_mem B.base.mem_X B.base.mem_S _ (trans omega_mem hm)) hb
  have lo n (hn : n ∈ ZFSet.omega) : o ⊆ apply x n := fun _ e ↦ c.lower hn (ho e)
  have hi n (hn : n ∈ ZFSet.omega) := J.ord.isTransitive _ (c.inside n hn)
  have cut n (hn : n ∈ ZFSet.omega) := B.kept _ (J.stage _ (c.inside n hn))
    (fun _ e ↦ hj (hi n hn e))
  let P n (hn : n ∈ ZFSet.omega) :=
    L.projection (J.stage _ (c.inside n hn)) J (lo n hn) (hi n hn) hj
  refine h.chart_layers (T := fun n ↦ apply Y (apply x n)) hr B.base hb'
    (fun n hn t ↦ (P n hn).map.label (v t)) (fun n hn ↦ (P n hn).internal B.base.mem_S hv)
    ?_ ?_ hα
  · intro n hn
    exact he.initial B.base B.sections hm hb (fun x ↦ ((cut n hn).augmented x.property).sections)
      (P n hn).map (project_configuration (hi n hn) B.base B.sections
        (hJ.below _ (J.stage _ (c.inside n hn)) (hi n hn)) ha)
  intro n hn F hf hg
  have hn' := next_nat hn
  let I := J.stage _ (c.inside n hn)
  let N := J.stage _ (c.inside _ hn')
  let Q := L.projection I N (lo n hn) (c.step n hn) (fun _ e ↦ hj (hi _ hn' e))
  have hQ : BorelVariables X S Q.map := D I N (lo n hn) (c.step n hn) (c.inside _ hn')
  exact AlongChart.project B.base hm hb (L.alphabet N)
    (B.pool _ N (lo _ hn') (fun _ e ↦ hj (hi _ hn' e)))
    (fun x ↦ ((cut n hn).augmented x.property).sections)
    (fun y ↦ ((cut _ hn').augmented y.property).sections)
    ((cut _ hn').below _ I (c.step n hn) _ hm) hQ ((P _ hn').internal B.base.mem_S hv)
    (fun t ↦ Q.coherent (P _ hn') (P n hn) (v t)) hf hg

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
