/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.TimeExtension
public import TopologyByExample.Spaces.SparseTwin001
import Mathlib.Tactic.NormNum

/-!
# A comb at a single time

The ordinary planar contraction of the comb fixes its origin, so it
preserves every allowed fibre. At the attachment time the entire comb
is present. The second projection is then a quotient map, which prevents
local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample.CoreBase.TimeExtension

variable {Z F : Type} [TopologicalSpace Z] [TopologicalSpace F]
  {v : F × Grid} {P C Q : Bool} {t : ℝ}

/-- A full fibre at an available time provides a section of the second projection. -/
theorem isQuotientMap_snd (E : TimeExtension Z) (ht : Allowed P t)
    (hf : ∀ z, z ∈ E.fibre t) : IsQuotientMap (fun x : E.Space v P C Q ↦ x.val.2) := by
  let i (z : Z) : E.Space v P C Q := ⟨(CoreBase.Space.axis v C Q t ht, z), hf z⟩
  have hi : Continuous i := (continuous_const.prodMk continuous_id).subtype_mk _
  exact IsQuotientMap.of_inverse hi continuous_subtypeVal.snd fun _ ↦ rfl

/-- A single full fibre over a legal time forces failure of local connectedness
whenever the additional space fails it. -/
theorem not_locallyConnected_of_full_fibre (E : TimeExtension Z)
    (ht : Allowed P t) (hf : ∀ z, z ∈ E.fibre t)
    (h : ¬LocallyConnectedSpace Z) : ¬LocallyConnectedSpace (E.Space v P C Q) := by
  intro _
  have he := E.isQuotientMap_snd (v := v) (C := C) (Q := Q) ht hf
  exact h he.isCoinducing.locallyConnectedSpace

open CombSpace

/-- The planar comb deformation is a contraction relative to the origin,
so adding the comb at one time satisfies the fibre condition. -/
theorem contracts_comb (ht : t ≤ 3) : (atTime CombSpace.origin t ht).Contracts := by
  let H : Homotopy (ContinuousMap.id CombSpace) (ContinuousMap.const CombSpace origin) := {
    toFun x := ⟨deform x.1 x.2, deform_mem_comb x.1.property x.2.property⟩
    continuous_toFun := (continuous_deform.comp
      ((continuous_subtypeVal.comp continuous_fst).prodMk
        (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
    map_zero_left x := by ext <;> norm_num [deform]
    map_one_left x := by ext <;> norm_num [deform, origin] }
  exact contracts_atTime ht H fun _ ↦ Subtype.ext (Prod.ext (zero_mul _) (zero_mul _))

/-- A comb attached at any time from zero through three makes the enlarged
grid fail local connectedness. -/
theorem comb_not_locallyConnected (h0 : 0 ≤ t) (ht : t ≤ 3) :
    ¬LocallyConnectedSpace ((atTime CombSpace.origin t ht).Space v P C Q) :=
  (atTime CombSpace.origin t ht).not_locallyConnected_of_full_fibre (t := t)
    ⟨h0, fun _ ↦ ht.trans (by norm_num)⟩ (fun _ ↦ Or.inl rfl) CombSpace.not_locallyConnectedSpace

end TopologyByExample.CoreBase.TimeExtension
