/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelTraces.Basic

/-!
# Borel collapse and subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BorelTraces

open Set Topology TopologicalSpace MeasureTheory

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- Third additive sets in the induced topology are traces. -/
theorem Trace.of_sigmaThree (hf : IsInducing f) {D : Set Y} (h : SigmaThree D) :
    Trace f D := by
  obtain ⟨U, hU, rfl⟩ := h
  apply Trace.iUnion
  intro n
  obtain ⟨V, hv, e⟩ := (hU n).eq_iInter_nat
  choose W hw he using fun j ↦ hf.isOpen_iff.mp (hv j)
  refine ⟨⋂ j, W j, .of_isGδ (.iInter_of_isOpen hw), ?_⟩
  simp only [e, preimage_iInter, he]

variable {S : Set X}

/-- Collapse represents every relative Borel set by an ambient set of class three. -/
theorem CollapseOn.trace (h : CollapseOn S) (hf : IsInducing f) (hs : range f ⊆ S)
    {D : Set Y} (hd : MeasurableSet[borel Y] D) : Trace f D := by
  refine MeasurableSpace.generateFrom_induction {U : Set Y | IsOpen U} (fun U _ ↦ Trace f U)
    (fun _ hu _ ↦ .of_isOpen hf hu) (.of_isOpen hf isOpen_empty)
    (fun _ _ ht ↦ ht.compl h hs) (fun _ _ ht ↦ .iUnion ht) D hd

/-- Equivalently the ordinary Borel hierarchy in the subspace stops at this level. -/
theorem collapseOn_iff_borel :
    CollapseOn S ↔ ∀ D : Set S, MeasurableSet[borel S] D → SigmaThree D := by
  constructor
  · intro h D hd
    have ht : Trace (Subtype.val : S → X) D :=
      h.trace IsInducing.subtypeVal (by rw [Subtype.range_coe]) hd
    exact ht.sigmaThree continuous_subtypeVal
  · intro h A ha
    let : MeasurableSpace S := borel S
    have : BorelSpace S := ⟨rfl⟩
    have hm : MeasurableSet (Subtype.val ⁻¹' A : Set S) :=
      (ha.preimage continuous_subtypeVal).measurableSet
    obtain ⟨B, hb, e⟩ := Trace.of_sigmaThree
      (IsInducing.subtypeVal (t := S)) (h _ hm.compl)
    exact ⟨B, hb, fun x hx ↦ Set.ext_iff.mp e ⟨x, hx⟩⟩

end TopologyByExample.BorelTraces
