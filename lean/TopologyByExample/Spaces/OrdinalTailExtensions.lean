/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailCosets
public import TopologyByExample.Spaces.OrdinalTailClassification

/-!
# Real function extension across the extra cut

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] {Y : Type} [TopologicalSpace Y]

/-- Continuous maps into Y extend across the last cut. -/
def Extends (I : Type) [LinearOrder I] (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ f : Space I → Y, Continuous f → ∃ g : Ambient I → Y,
    Continuous g ∧ ∀ x, g (incl I x) = f x

theorem Tested.extension {f : Space I → Y} (h : Tested f) :
    ∃ g : Ambient I → Y, Continuous g ∧ ∀ x, g (incl I x) = f x := by
  classical
  obtain ⟨K, hk, he⟩ := h
  let v (S : Set (WithTop I)) := if hS : ∃ x : Space I, x.val ∩ K = S
    then f hS.choose else f 1
  let g (y : Ambient I) := v (y.val ∩ K)
  refine ⟨g, continuous_def.mpr fun U _ ↦ RankedP.isOpen_iff.mpr fun y hy ↦
    ⟨K, hk, fun z hz ↦ ?_⟩, fun x ↦ ?_⟩
  · have hz' : z.val ∩ K = y.val ∩ K := by
      ext i
      exact ⟨fun h ↦ ⟨(hz i h.2).mp h.1, h.2⟩, fun h ↦ ⟨(hz i h.2).mpr h.1, h.2⟩⟩
    change v (z.val ∩ K) ∈ U
    rw [hz']
    exact hy
  have hx : ∃ u : Space I, u.val ∩ K = x.val ∩ K := ⟨x, rfl⟩
  change v (x.val ∩ K) = f x
  unfold v
  rw [dite_eq_left hx]
  exact he hx.choose x ((pattern_eq (K := K)).mp (Row.ext hx.choose_spec))

variable [Nonempty I] [WellFoundedLT I]

theorem extend_functions (h : Short I ∨ Long I) [FirstCountableTopology Y] [T1Space Y] :
    Extends I Y := fun _ hf ↦ (tested h hf).extension

theorem extends_iff : Extends I ℝ ↔ Short I ∨ Long I := by
  refine ⟨fun h ↦ ?_, fun h ↦ extend_functions h⟩
  by_contra hn
  obtain ⟨hs, hl⟩ := not_or.mp hn
  obtain ⟨e⟩ := alternating hs hl
  obtain ⟨g, hg, he⟩ := h _ e.continuous_colour
  have := ambient_lindelof I
  obtain ⟨K, hk, ht⟩ := controls_on hg isLindelof_univ
  apply e.not_tested
  exact ⟨K, hk, fun x y hxy ↦ (he x).symm.trans ((ht (incl I y) (mem_univ _)
    (incl I x) hxy).trans (he y))⟩

end TopologyByExample.OrdinalTail
