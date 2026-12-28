/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Kernel
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Theorems.Banach.Selection.Michael
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Order.DenselyOrdered

/-!
# Incompatible selections over the ordinal strip

The moving kernel over `ω₁ × [0,1]` has zero as a continuous
selection. Its constant partial selection `(1, 0)` along the bottom
edge has no continuous extension. Prescribing that value on the edge
gives a lower hemicontinuous closed convex field with no continuous
selection, even though its values are singletons wherever zero is absent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped lp unitInterval

namespace TopologyByExample.Banach.TailSelection

/-- The ordinal strip. -/
abbrev Strip := OmegaOne × I

/-- The Banach space of the obstruction. -/
abbrev Target := ℝ × ℓ¹(OmegaOne, ℝ)

/-- The closed edge where the scalar coefficient is unconstrained. -/
def edge : Set Strip := {x | x.2 = 0}

theorem isClosed_edge : IsClosed edge := isClosed_eq continuous_snd continuous_const

/-- The field of closed linear subspaces on the ordinal strip. -/
def stripKernel (x : Strip) : Submodule ℝ Target :=
  movingKernel (fun t : I ↦ (t : ℝ)) x

theorem lowerHemicontinuous_stripKernel :
    LowerHemicontinuous (fun x ↦ (stripKernel x : Set Target)) :=
  lowerHemicontinuous_movingKernel OmegaOne.isOpen_Iic continuous_subtypeVal

theorem isClosed_stripKernel (x : Strip) : IsClosed (stripKernel x : Set Target) :=
  isClosed_movingKernel _ _

/-- The real unit vector selects on the closed edge. -/
theorem one_zero_mem_stripKernel {x : Strip} (hx : x ∈ edge) :
    ((1, 0) : Target) ∈ stripKernel x :=
  one_zero_mem_movingKernel (θ := fun t : I ↦ (t : ℝ))
    (congrArg (fun t : I ↦ (t : ℝ)) (show x.2 = 0 from hx))

/-- A continuous selection of the strip kernel vanishes at some point
of the edge. Currying gives eventual constancy simultaneously for all
heights in the strip. -/
theorem exists_zero_on_edge {g : Strip → Target} (hg : Continuous g)
    (hm : ∀ x, g x ∈ stripKernel x) : ∃ x ∈ edge, g x = 0 := by
  let G : C(Strip, Target) := ⟨g, hg⟩
  obtain ⟨i, hi⟩ := OmegaOnePlusOne.exists_forall_ge_apply_eq G.curry.continuous
  refine ⟨(i, 0), rfl, eq_zero_of_constant_tail (θ := fun t : I ↦ (t : ℝ)) hm
    (hg.comp (continuous_const.prodMk continuous_id)) ?_ ?_⟩
  · intro j hj t
    exact DFunLike.congr_fun (hi j hj) t
  · have h : (0 : I) ∈ closure (Ioi (0 : I)) := by
      rw [closure_Ioi' (show (Ioi (0 : I)).Nonempty from ⟨1, zero_lt_one⟩)]
      exact le_rfl
    exact closure_mono (fun t ht ↦ (unitInterval.coe_pos.mpr ht).ne') h

/-- The constant edge selection of the strip kernel has no continuous extension. -/
theorem not_extension {g : Strip → Target} (hg : Continuous g)
    (hm : ∀ x, g x ∈ stripKernel x) (he : ∀ x : edge, g x.val = (1, 0)) : False := by
  obtain ⟨x, hx, hz⟩ := exists_zero_on_edge hg hm
  exact one_ne_zero (congrArg Prod.fst ((he ⟨x, hx⟩).symm.trans hz))

/-- A lower hemicontinuous closed convex field with no continuous selection,
whose fibres are singletons whenever zero is unavailable. -/
theorem exists_obstruction :
    ∃ F : Strip → Set Target, LowerHemicontinuous F ∧
      (∀ x, (F x).Nonempty ∧ IsClosed (F x) ∧ Convex ℝ (F x)) ∧
      (∀ x, 0 ∉ F x → F x = {(1, 0)}) ∧
      ¬ ∃ g : Strip → Target, Continuous g ∧ ∀ x, g x ∈ F x := by
  classical
  let F (x : Strip) : Set Target := if x ∈ edge then {(1, 0)} else stripKernel x
  have hl : LowerHemicontinuous F := by
    simpa only [F, dite_eq_ite] using lowerHemicontinuous_prescribe
      lowerHemicontinuous_stripKernel isClosed_edge
      (f := fun _ ↦ ((1, 0) : Target)) continuous_const
      (fun x ↦ one_zero_mem_stripKernel x.property)
  refine ⟨F, hl, ?_, ?_, ?_⟩
  · intro x
    unfold F
    split
    · exact ⟨singleton_nonempty _, isClosed_singleton, convex_singleton _⟩
    · exact ⟨⟨0, (stripKernel x).zero_mem⟩, isClosed_stripKernel x, (stripKernel x).convex⟩
  · intro x
    unfold F
    split
    · exact fun _ ↦ rfl
    · exact fun h ↦ (h (stripKernel x).zero_mem).elim
  · rintro ⟨g, hg, hm⟩
    apply not_extension hg
    · intro x
      specialize hm x
      unfold F at hm
      split at hm
      · rename_i hx
        rw [mem_singleton_iff.mp hm]
        exact one_zero_mem_stripKernel hx
      · exact hm
    · intro x
      simpa only [F, ite_eq_left x.property, mem_singleton_iff] using hm x.val

end TopologyByExample.Banach.TailSelection
