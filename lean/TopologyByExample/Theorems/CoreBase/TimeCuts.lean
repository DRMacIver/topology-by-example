/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.TimeExtension
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.NormNum

/-!
# Punctures of time extensions

Clipping the grid coordinate preserves time and all other coordinates,
so it works for arbitrary extra fibres. On the optional final interval,
time alone still determines a point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoreBase.TimeExtension

open CoreBase.Space

variable {F Z : Type} [TopologicalSpace F] [TopologicalSpace Z] (E : TimeExtension Z)
  {v : F × Grid} {P C Q : Bool}

/-- An irrational time on the final interval gives a cut away from all marks. -/
theorem cut (hQ : Q = true) :
    ∃ x : E.Space v P C Q, 3 < x.val.1.time ∧ x.val.1 ∉ marks v P C Q ∧
      ¬IsPreconnected ({x}ᶜ : Set (E.Space v P C Q)) := by
  obtain ⟨t, hi, h3, h4⟩ := exists_irrational_btwn (by norm_num : (3 : ℝ) < 4)
  have h0 : 0 < t := lt_trans (by norm_num) h3
  let x := E.incl (axis v C Q t (P := P) ⟨h0.le, fun _ ↦ h4.le⟩)
  let a := E.incl (axis v C Q 0 (P := P) zero_allowed)
  let b := E.incl (axis v C Q 4 (P := P) ⟨by norm_num, fun _ ↦ le_rfl⟩)
  let p := fun z : E.Space v P C Q ↦ z.val.1.time
  have hp : Continuous p := continuous_time.comp E.continuous_proj
  refine ⟨x, h3, hi, fun hc ↦ ?_⟩
  have ha : a ∈ ({x}ᶜ : Set (E.Space v P C Q)) := fun e ↦ h0.ne (congrArg p e)
  have hb : b ∈ ({x}ᶜ : Set (E.Space v P C Q)) := fun e ↦ h4.ne' (congrArg p e)
  obtain ⟨y, hy, he⟩ := hc.intermediate_value ha hb hp.continuousOn
    (show t ∈ Icc (p a) (p b) from ⟨h0.le, h4.le⟩)
  exact hy (E.whisker_unique hQ (x := x) (y := y) h3 he.symm).symm

private def clip (x : E.Space v P C Q) (hQ : Q = false) :
    C(E.Space v P C Q, E.Space v P C Q) where
  toFun y :=
    ⟨(⟨(y.val.1.time, (y.val.1.vertex.1, Grid.cap x.val.1.vertex.2 y.val.1.vertex.2),
      y.val.1.tag), y.val.1.allowed, fun e ↦ by simp [hQ] at e, y.val.1.extra⟩,
      y.val.2), y.property⟩
  continuous_toFun := by
    have hp := E.continuous_proj (v := v) (P := P) (C := C) (Q := Q)
    have ht := continuous_time.comp hp
    have hv := continuous_vertex.comp hp
    have hg := continuous_tag.comp hp
    have hc := (Grid.cap x.val.1.vertex.2).continuous.comp hv.snd
    exact (((ht.prodMk ((hv.fst.prodMk hc).prodMk hg)).subtype_mk _).prodMk
      continuous_subtypeVal.snd).subtype_mk _

/-- In a connected extension without the final interval, any puncture
contains a dense connected image of the whole space. -/
theorem puncture [ConnectedSpace (E.Space v P C Q)] (hQ : Q = false)
    (x : E.Space v P C Q) :
    IsPreconnected ({x}ᶜ : Set (E.Space v P C Q)) ∧ Dense ({x}ᶜ : Set (E.Space v P C Q)) := by
  let f := E.clip x hQ
  have hs : range f ⊆ {x}ᶜ := by
    rintro _ ⟨y, rfl⟩ e
    exact Grid.cap_ne x.val.1.vertex.2 y.val.1.vertex.2
      (congrArg (fun z : E.Space v P C Q ↦ z.val.1.vertex.2) e)
  have hd : Dense (range f) := by
    intro y
    have hb : (f y).val.1 ⤳ y.val.1 :=
      spec.mpr ⟨rfl, specializes_rfl.prod (Grid.cap_spec _ _), id⟩
    have hr : f y ⤳ y := (subtype_specializes_iff _ _).mpr (hb.prod specializes_rfl)
    exact hr.mem_closed isClosed_closure (subset_closure (mem_range_self y))
  exact ⟨(isPreconnected_range f.continuous).subset_closure hs (fun y _ ↦ hd y), hd.mono hs⟩

end TopologyByExample.CoreBase.TimeExtension
