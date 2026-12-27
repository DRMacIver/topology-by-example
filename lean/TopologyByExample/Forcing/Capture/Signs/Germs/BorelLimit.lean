/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.SeededCompletion
public import TopologyByExample.Forcing.Capture.Signs.Germs.BorelCuts

/-!
# Borel label projections at limits

Fix a generic assignment at the initial cut. Choose one sequence of
cuts at which every label is eventually witnessed. The simultaneous
recurrence gives an approximation covering the entire image of a chart.
The ordinal of this approximation can depend on the chart. Take the
internal countable union of the restrictions of the actual graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureLocate CaptureFrame CaptureWide CaptureRecurrence CaptureProjection

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i j δ f o Y E X S m b x A H α : ZFSet.{u}} {K : C.Iter f δ} {L : LabelPlan K o Y E}
  {I : C.Iter f i} {J : C.Iter f j} {ho : o ⊆ i} {hij : i ⊆ j} {hj : j ⊆ δ}
  {v : ZFSet.{u} → Variable Y J} {G W : Set ZFSet.{u}}

/-- At the initial generic some approximation gives the actual graph on
the entire image of an arbitrary chart. -/
theorem BorelSteps.chart (B : BorelSteps L X S) (D : BorelBefore L X S J hj)
    (P : L.Projection I J ho hij hj) (hi : i ∈ j)
    (hv : VariableFamily S v) (he : VariableCode S v A)
    (ha : Named J.augmented S (tests M.carrier X S) A)
    (hg : IsGeneric I.poset G) (hw : IsGeneric (C.sys.tail I.mem) W)
    (hgw : IsGeneric I.augmented (joint G W)) (c : Cuts M.carrier i j x)
    (hm : m ∈ ZFSet.omega) (hb : b ∈ charts M.carrier X S m)
    (hseed : ∀ t ∈ tuples M.carrier X m, MeetsSeed J x
      (fun n ↦ answerSeed J S (tuples M.carrier X m) b A (apply x n)) (System.total hw) t) :
    PartialGraph (M.extend _ hgw).carrier X S
      (fun t ↦ (P.map.label (v t)).eval ⟨_, hgw⟩)
      (fun t ↦ ∃ u ∈ tuples M.carrier X m, apply b u = t) := by
  have hJ := B.kept j J hj
  have hx := B.base.mem_X
  have hs := B.base.mem_S
  have hm' := trans (omega_mem (M := M.carrier)) hm
  have hb' := trans (charts_mem hx hs _ hm') hb
  have ht := tuples_mem _ hx _ hm'
  have cut k (hk : k ∈ j) :=
    B.kept _ (J.stage _ hk) (fun _ e ↦ hj (J.ord.isTransitive k hk e))
  obtain ⟨R, hr⟩ := answer_step J c hs ht hb' he.mem
  obtain ⟨H, hh⟩ := approximate (orders J c) ht R
  have h : Regular (orders J c) X m R H := by
    refine ⟨hh, hx, hm, hr.preserves hx hm ?_ ?_⟩
    · intro n hn
      have hk := c.inside n hn
      have hsub := J.ord.isTransitive _ hk
      have hp := project_configuration hsub B.base B.sections
        (hJ.below _ (J.stage _ hk) hsub) ha
      exact hp.borel_answersAt B.base B.sections hm hb
        (fun x ↦ ((cut _ hk).augmented x.property).sections)
    intro n hn
    exact (cut _ (c.inside _ (next_nat hn))).below _ (J.stage _ (c.inside n hn))
      (c.step n hn) _ hm
  obtain ⟨α, hα, hfull⟩ := h.seeded_full hr I hi hJ.sound hJ.mixing
    (fun _ hk ↦ (cut _ hk).safe) (fun _ hk ↦ (cut _ hk).stable)
    (fun n hn ↦ L.answers _ _ (fun _ e ↦ c.lower hn (ho e)) (c.step n hn)
      (fun _ e ↦ hj (J.ord.isTransitive _ (c.inside _ (next_nat hn)) e))) hg hw hgw hseed
  have h₀ : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have hc := c.first
  subst i
  have h' := B.layers (hj := hj) ho D hm hb hv he ha hr h hα ∅ h₀
  obtain ⟨g, hg', hge⟩ := h' ⟨_, hgw⟩
  refine ⟨g, hg', fun t ht z hz ↦ (hge _ ht _ hz).trans (and_congr ?_ ?_)⟩
  · exact ⟨fun ⟨u, hu, _, e⟩ ↦ ⟨u, hu, e⟩, fun ⟨u, hu, e⟩ ↦ ⟨u, hu, hfull u hu, e⟩⟩
  let Q := L.projection I J ho hij hj
  exact iff_of_eq (congrArg (· = z) (Q.unique P (v t) ⟨_, hgw⟩))

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
