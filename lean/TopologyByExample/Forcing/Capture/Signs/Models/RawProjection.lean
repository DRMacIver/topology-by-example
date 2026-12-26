/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.ProjectedArrays
public import TopologyByExample.Forcing.Capture.Signs.Models.ExpandedCodes
public import TopologyByExample.Forcing.Capture.Signs.Models.Retained

/-!
# Projecting the expanded exam

Project the whole raw list by the label tables and the whole family
of cuts by the Boolean homomorphism. Both outputs are simultaneous
Borel arrays at every earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Capture.Trace CaptureEvents CaptureFrame CaptureTraces
open ForcingPoset CaptureSmall CaptureSmall.Germ CaptureSmall.Program CaptureSmall.Language
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
  {X S T R A F U V : ZFSet.{u}} {g : BoundedLatticeHom Q.completion P.completion}

/-- The raw lists of projected labels and coefficients before removing duplicates. -/
structure CaptureSmall.ExamCodes.RawProjection (c : ExamCodes Q X S T A F)
    (p : GermMap g T R) (r : ℕ) (U V : ZFSet.{u}) : Prop where
  /-- Each label is an admissible variable at the earlier cut. -/
  labels : ArrayCode P X S R U
  /-- Rational cuts of the projected coefficients. -/
  table : Named P S (tests M.carrier X S) V
  /-- The two interpretations are obtained from the same selection of positions. -/
  selected : ∀ t, ∀ ht : t ∈ S, ∀ x : P.Generics,
    Walsh.Selected p x (c.list ht) (examRow Q S F t r)
      (seq (eval S U x.val) t) (examRow P S V t r x)

namespace CaptureIteration.Plan.LabelPlan

variable {C : Plan M.carrier true}
  {o i j f δ Y E D Z H G : ZFSet.{u}} {K : C.Iter f δ} {J : C.Iter f j}
  {L : LabelPlan K o Y E}

/-- A ground array of raw projections at all earlier cuts. -/
theorem BorelSteps.raw (B : BorelSteps L X S) (hoj : o ⊆ j) (hj : j ⊆ δ)
    (hH : EventTable K S (L.ReadsLabel S) H) (hG : EventTable K S (C.CanMatch f) G)
    (c : ExamCodes J.augmented X S (apply Y j) A F) (r : ℕ)
    (hz : Changed J.augmented S (tests M.carrier X S) chooseHeavy r A F D Z) :
    let U := apply H (ZFSet.pair j D)
    let V := apply G (ZFSet.pair j Z)
    U ∈ C.eventLists δ S ∧ V ∈ C.eventLists δ S ∧
      ∀ i, ∀ I : C.Iter f i, ∀ ho : o ⊆ i, ∀ h : i ⊆ j, ∀ P : L.Projection I J ho h hj,
        c.RawProjection P.map r (apply U i) (apply V i) := by
  have hsec (y : J.augmented.Generics) := ((B.kept _ J hj).augmented y.property).sections
  obtain ⟨hu, hU⟩ := B.arrays hoj hj hH (hz.array B.base B.sections hsec c.labels c.table)
  obtain ⟨hv, hV⟩ := B.events hj hG (hz.named B.base B.sections hsec c.labels c.table)
  refine ⟨hu, hv, fun i I ho h P ↦
    ⟨(hU _ I ho h P).1, (hV _ I h).1, fun t ht x ↦ ?_⟩⟩
  have hc := c.comparisons B.base B.sections hsec hz ht
  constructor
  · intro n
    obtain ⟨a, ha, he⟩ := (hU _ I ho h P).2 _ ht n
    exact ⟨a, fun y ↦ (ha y).trans
      ((hz.result B.base B.sections hsec c.labels c.table y).index t ht n), he x⟩
  · exact fun n s ↦ (hc n s).hasCuts B.base.mem_S
  intro n s
  rw [(hV _ I h).2]
  exact (hc n s).project B.base.mem_S (L.answers _ _ ho h hj) h x

end CaptureIteration.Plan.LabelPlan

end TopologyByExample.Forcing
