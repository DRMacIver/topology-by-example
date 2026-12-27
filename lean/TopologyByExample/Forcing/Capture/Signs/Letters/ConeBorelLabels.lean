/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.BorelLabels
public import TopologyByExample.Forcing.Capture.Signs.Letters.ConfigArray
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.LabelFormula

/-!
# Joint measurability of projection at a cone guide

Read all variables by one array and apply the station's graph theorem.
The equality law for labels identifies the resulting graph with that
computed from any given presentations of the names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Germ
open CaptureEvents CaptureIteration CaptureSmall.Program
open Capture.Trace (Binary code row row_code)

variable {M : CTM.{u}} {X n S T T' U k w q J σ Z i : ZFSet.{u}}
  {C : PositiveCone M.carrier X n} {g : C.Guide U} {N : Device.{u}}

/-- Labels computed from separate readings have a single Borel graph. -/
theorem PureLabel.borel {p : JointStation M.carrier S X (tests M.carrier X S) U k}
    (h : Base M.carrier X S) (g : C.Guide U)
    (hs : Sections M.carrier X) (hf : FreshSections M.carrier X) (hc : TraceCCC M.carrier X)
    (ht : T ∈ M.carrier) (hsub : T ⊆ S) {v : ZFSet.{u} → C.poset.ElementName T}
    (hv : VariableFamily S v) (hb : BorelGraph X S v)
    {l : ZFSet.{u} → ZFSet.{u}} (hl : ∀ t ∈ S, PureLabel p (v t).eval (l t)) :
    ∃ d ∈ tests M.carrier X S, ∀ t ∈ S, ∀ z ∈ S, row d t z ↔ l t = z := by
  obtain ⟨f, hf, hr⟩ := C.variable_array h hs hf hc ht hsub hv hb
  have hg : Binary S (tests M.carrier X S) (p.Label f) :=
    p.book.graph_test p.frame p.stored p.tag hf
  refine ⟨code S (p.Label f), hg.test, fun t ht z hz ↦ ?_⟩
  rw [row_code h.domain ht hz]
  obtain ⟨y, ⟨hy, he⟩, hu⟩ := p.unique hf ht
  rw [agree h g (hl t ht) (show PureLabel p (v t).eval y from
      ⟨hy, f, hf, t, ht, he, hr t ht⟩) ⟨_, g.filter.one_mem, fun _ _ ↦ rfl⟩]
  exact ⟨fun e ↦ (hu z ⟨hz, e⟩).symm, fun e ↦ e ▸ he⟩

/-- The local station law preserves the Borel property of variable families. -/
theorem SignedStation.borelLabels (a : SignedStation g N S w q J σ)
    (hk : k ∈ S) (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (hf : FreshSections M.carrier X) (hc : TraceCCC M.carrier X)
    (ht : T ∈ M.carrier) (hsub : T ⊆ S)
    (hz : ∀ F ∈ M.carrier, F ⊆ ZFSet.prod C.poset.P T → ∀ y ∈ T', LabelAt Z i F y ↔
      Labelled M.carrier C.poset.P S (tests M.carrier X S) T σ w k F y) :
    BorelLabels C.poset X S T T' Z i := by
  intro v A hA hv hb l hl
  refine PureLabel.borel (p := a.station.retag hk) h g hs hf hc ht hsub ⟨A, hA, hv⟩ hb
    fun t ht' ↦ ?_
  have hr := hv t ht'
  obtain ⟨hy, he⟩ := hl t ht'
  exact a.pureLabel hk h ht hr.code hr.iff ((hz _ hr.code.mem hr.code.sub _ hy).mp he)

end TopologyByExample.Forcing.PositiveCone
