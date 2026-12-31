/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.TimeExtension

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
