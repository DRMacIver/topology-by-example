/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.ElementReads
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.PureLabels
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Stamp
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.StampLabel
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Computing a label from a station certificate

The calculation uses only an internal graph for the element and the
certificate of the station. In particular it can be expressed uniformly
when the cone and station vary in an earlier forcing extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureEvents CaptureTraces CaptureFrame CaptureSmall
open CaptureSmall.Germ CaptureSmall.Program TreePoset Capture.Trace Filter

variable {M : CTM.{u}} {X n S T U k w q J σ F y : ZFSet.{u}}
  {C : PositiveCone M.carrier X n} {g : C.Guide U} {N : Device.{u}}

/-- The graph code has the indicated label according to the given certificate. -/
def Labelled (V : Set ZFSet.{u}) (A S B T σ w k F y : ZFSet.{u}) :=
  y ∈ S ∧ ∃ f ∈ V, ElementReads A S B T F f ∧
    Rule.StampLabel V S σ w k f ∅ y

theorem labelled_formula (A S B T σ w k F y : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Labelled V (ρ A) (ρ S) (ρ B) (ρ T) (ρ σ) (ρ w) (ρ k)
      (ρ F) (ρ y) := by
  unfold Labelled
  uform_auto [element_reads_formula 0 1 2 3 4 5, Rule.stampLabel 0 1 2 3 4 5 6]

namespace SignedStation

variable (a : SignedStation g N S w q J σ) (hk : k ∈ S) (h : Base M.carrier X S)
  {v : C.poset.Generics → ZFSet.{u}}

include a hk h

/-- Every internal calculation gives the actual label, regardless of the reading chosen. -/
theorem pureLabel (ht : T ∈ M.carrier) (he : Code C.poset T F)
    (hv : ∀ x : C.poset.Generics, ∀ t, Happens F x.val t ↔ v x = t)
    (hl : Labelled M.carrier C.poset.P S (tests M.carrier X S) T σ w k F y) :
    PureLabel (a.station.retag hk) v y := by
  obtain ⟨hy, f, -, hf, hh⟩ := hl
  have hl := hh.read a.stamp
  refine ⟨hy, f, hf.1, ∅, h.domain.empty, ?_, hf.eventually h ht he hv⟩
  simpa only [JointStation.Label, JointStation.retag, a.vertices] using hl

/-- An internal calculation of the label exists for every graph code. -/
theorem labelled (hσ : σ ∈ M.carrier) (hs : Sections M.carrier X)
    (hc : TraceCCC M.carrier X) (hCH : CHIn M.carrier)
    (ht : T ∈ M.carrier) (hsub : T ⊆ S) (he : Code C.poset T F)
    (hv : ∀ x : C.poset.Generics, ∀ t, Happens F x.val t ↔ v x = t) :
    ∃ y ∈ S, Labelled M.carrier C.poset.P S (tests M.carrier X S) T σ w k F y := by
  obtain ⟨f, hf, hr⟩ := C.elementReads h hs hc hCH ht hsub he hv
  obtain ⟨y, ⟨hy, hl⟩, -⟩ := (a.station.retag hk).unique hr.1 h.domain.empty
  refine ⟨_, hy, hy, f, hf, hr, (Rule.stampLabel_iff hσ a.stamp).mpr ?_⟩
  simpa only [JointStation.Label, JointStation.retag, a.vertices] using hl

end SignedStation

end TopologyByExample.Forcing.PositiveCone
