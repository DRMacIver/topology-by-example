/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.GridTopology
public import TopologyByExample.Theorems.CoreCube.Retraction
public import TopologyByExample.Theorems.CoreCube.RowCategory
public import TopologyByExample.Theorems.CoreBase.GridOrder
import TopologyByExample.Theorems.CoreBase.TimeCategory
import TopologyByExample.Theorems.CoreBase.TimeCuts
import TopologyByExample.Theorems.EmbeddingHeredity
import TopologyByExample.Theorems.SparseTwin047
import Mathlib.Tactic.NormNum

/-!
# Category, cut points and the grid after enlarging time

The old grid is still a retract. The only region of second category is the
optional final interval, and a cut can always be taken there away from the marks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CoreCube.TimeMarks

open CoreBase CoreCube.Space

variable {F Z S T : Type} [TopologicalSpace F] [TopologicalSpace Z]
  [TopologicalSpace S] [TopologicalSpace T] {v : F × Grid} {P C Q u : Bool}
  {E : TimeExtension Z} {M : GridMarks v P C Q} {N : TimeMarks E M}

local notation "X" => CoreCube.Space (N.design u) S T

theorem not_baire : ¬BaireSpace X :=
  fun h ↦ E.not_baire (v := v) (P := P) (C := C) (Q := Q) (baire_iff.mp h)

/-- The grid at time zero survives in the enlarged space as a retract. -/
theorem not_dSpace : ¬DSpace X := by
  let f : X → CoreBase.Space v P C Q := fun x ↦ (foot x).val.1
  have hf : Continuous f := E.continuous_proj.comp continuous_foot
  let i := CoreBase.Space.gridSection v C Q (CoreBase.Space.zero_allowed (P := P)) (by norm_num)
  let j : Grid → X := base ∘ E.incl ∘ i
  have hj : Continuous j := continuous_base.comp (E.continuous_incl.comp i.continuous)
  exact Grid.not_dSpace_of_cofinal (CoreBase.Space.continuous_vertex.snd.comp hf)
    (directed_image_spec hj Grid.directed) fun g ↦
      ⟨j g, mem_image_of_mem j (mem_univ g), specLE_refl g⟩

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet X := by
  intro h
  let j : CoreBase.Space v P C Q → X := base ∘ E.incl
  have hj : Injective j := fun _ _ e ↦ congrArg (fun x : X ↦ (foot x).val.1) e
  exact CoreBase.Space.not_hasCountableDispersionSet (v := v) (P := P) (C := C) (Q := Q)
    (hasCountableDispersionSet_of_injective hj (continuous_base.comp E.continuous_incl))

variable [ConnectedSpace (E.Space v P C Q)]

/-- The cut-point test is independent of the attachments and of the initial time fibres. -/
theorem cut_iff : HasCutPoint X ↔ Q = true := by
  constructor
  · intro h
    by_contra hn
    exact no_cut (E.puncture (Bool.eq_false_iff.mpr hn)) h
  · intro h
    obtain ⟨b, ht, hb, hc⟩ := E.cut (v := v) (P := P) (C := C) h
    exact has_cut ⟨b, fun hd ↦ hb (N.late b hd ht), hc⟩

theorem second_category_iff_cut : ¬IsMeagre (univ : Set X) ↔ HasCutPoint X := by
  rw [cut_iff, meagre_iff]
  exact E.second_category_iff

end TopologyByExample.CoreCube.TimeMarks
