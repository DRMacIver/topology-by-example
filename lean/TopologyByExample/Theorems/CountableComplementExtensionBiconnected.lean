/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Spaces.CountableComplementExtension
public import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Connected rays in the countable complement extension of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CountableComplementExtension

/-- A continuous injective real function induces a continuous self-map of the countable
complement extension. -/
theorem continuous_lift_of_injective {f : ℝ → ℝ} (hf : Continuous f) (hi : Function.Injective f) :
    Continuous (fun x : CountableComplementExtension ↦ toReal.symm (f (toReal x))) := by
  apply continuous_def.mpr
  intro U hU
  obtain ⟨V, hV, C, hC, rfl⟩ := isOpen_iff.mp hU
  simpa only [preimage_sdiff, preimage_preimage, Function.comp_def, Equiv.apply_symm_apply] using
    isOpen_preimage_diff (hV.preimage hf) (hC.preimage hi)

/-- The positive and negative real rays contain disjoint nondegenerate connected subsets. -/
theorem not_biconnected : ¬ BiconnectedSpace CountableComplementExtension := by
  let f (x : CountableComplementExtension) := toReal.symm (Real.exp (toReal x))
  let g (x : CountableComplementExtension) := toReal.symm (-Real.exp (toReal x))
  have hf : Continuous f := continuous_lift_of_injective Real.continuous_exp Real.exp_injective
  have hg : Continuous g := continuous_lift_of_injective Real.continuous_exp.neg
    (neg_injective.comp Real.exp_injective)
  have hfi : Function.Injective f := toReal.symm.injective.comp (Real.exp_injective.comp
    toReal.injective)
  have hgi : Function.Injective g := toReal.symm.injective.comp (neg_injective.comp
    (Real.exp_injective.comp toReal.injective))
  let : PreconnectedSpace CountableComplementExtension := preconnectedSpace
  have hd : Disjoint (range f) (range g) := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, h⟩
    have he := toReal.symm.injective h
    change -Real.exp (toReal y) = Real.exp (toReal x) at he
    linarith [Real.exp_pos (toReal x), Real.exp_pos (toReal y)]
  intro _
  obtain ⟨x, y, hxy⟩ : ∃ x y : CountableComplementExtension, x ≠ y :=
    ⟨toReal.symm 0, toReal.symm 1, toReal.symm.injective.ne zero_ne_one⟩
  rcases BiconnectedSpace.subsingleton_or_subsingleton (isPreconnected_range hf)
      (isPreconnected_range hg) hd with h | h
  · exact hxy (hfi (h (mem_range_self x) (mem_range_self y)))
  · exact hxy (hgi (h (mem_range_self x) (mem_range_self y)))

end TopologyByExample.CountableComplementExtension
