/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedOrbits
public import Mathlib.Analysis.Normed.Field.Basic
public import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Analysis.Normed.Ring.Lemmas
import Mathlib.Topology.Algebra.Field

/-!
# Pointwise boundedness of families

A locus of pointwise boundedness includes the bounded orbits of
a single map and the parameters for which a marked orbit stays
bounded. It is unchanged by deleting finitely many terms of a
sequence. In a proper metric space every continuous change of
coordinates preserves pointwise boundedness in one direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Bornology Metric

namespace TopologyByExample

variable {ι X Y Z : Type*}

/-- The points at which a family has bounded values. -/
def boundedLocus [Bornology Y] (F : ι → X → Y) : Set X :=
  {x | IsBounded (range fun i ↦ F i x)}

/-- Bounded forward orbits are the pointwise boundedness locus of the iterates. -/
theorem boundedLocus_iterate [Bornology X] (f : X → X) :
    boundedLocus (fun n : ℕ ↦ f^[n]) = boundedOrbitSet f := rfl

/-- Deleting a finite number of initial terms leaves the locus unchanged. -/
theorem boundedLocus_add [Bornology Y] (F : ℕ → X → Y) (k : ℕ) :
    boundedLocus (fun n ↦ F (n + k)) = boundedLocus F := by
  induction k with
  | zero => rfl
  | succ k ih =>
    refine Eq.trans (Set.ext fun x ↦ ?_) ih
    have h : (range fun n ↦ F (n + k) x) =
        insert (F k x) (range fun n ↦ F (n + (k + 1)) x) := by
      ext y
      constructor
      · rintro ⟨_ | n, rfl⟩
        · exact Or.inl (by simp)
        · exact Or.inr ⟨n, by simp only [Nat.add_assoc, Nat.add_comm 1 k]⟩
      · rintro (rfl | ⟨n, rfl⟩)
        · exact ⟨0, by simp⟩
        · exact ⟨n + 1, by simp only [Nat.add_assoc, Nat.add_comm 1 k]⟩
    simp only [boundedLocus, mem_ofPred_eq, h, isBounded_insert]

/-- A uniform norm bound at a single point characterises membership. -/
theorem mem_boundedLocus_iff [SeminormedAddCommGroup Y] {F : ι → X → Y} {x : X} :
    x ∈ boundedLocus F ↔ ∃ C, ∀ i, ‖F i x‖ ≤ C := by
  simp only [boundedLocus, mem_ofPred_eq, isBounded_iff_forall_norm_le, forall_mem_range]

/-- When compact sets are the closed bounded sets, a continuous change
of coordinates preserves pointwise boundedness. Only the value of the
coordinate map at the specified parameter is relevant. -/
theorem mem_boundedLocus_comp [PseudoMetricSpace Y] [ProperSpace Y] [PseudoMetricSpace Z]
    {F : ι → X → Y} {x : X} (h : x ∈ boundedLocus F)
    {g : X → Y → Z} (hg : Continuous (g x)) :
    x ∈ boundedLocus (fun i y ↦ g y (F i y)) := by
  have hb : IsBounded (range fun i ↦ F i x) := h
  apply ((hb.isCompact_closure.image hg).isBounded).subset
  rintro _ ⟨i, rfl⟩
  exact mem_image_of_mem _ (subset_closure (mem_range_self i))

/-- Affine normalisation by two moving points does not affect boundedness
where these points are distinct. -/
theorem mem_boundedLocus_affine_iff {𝕜 : Type*} [NormedField 𝕜] [ProperSpace 𝕜]
    {F : ι → X → 𝕜} {a b : X → 𝕜} {x : X} (hx : b x ≠ a x) :
    x ∈ boundedLocus (fun i y ↦ (F i y - a y) / (b y - a y)) ↔ x ∈ boundedLocus F := by
  constructor
  · intro h
    have h' := mem_boundedLocus_comp (g := fun y u ↦ u * (b y - a y) + a y) h
      ((continuous_id.mul continuous_const).add continuous_const)
    simpa only [boundedLocus, mem_ofPred_eq, div_mul_cancel₀ _ (sub_ne_zero.mpr hx),
      sub_add_cancel] using h'
  · exact fun h ↦ mem_boundedLocus_comp (g := fun y u ↦ (u - a y) / (b y - a y)) h
      ((continuous_id.sub continuous_const).div_const _)

end TopologyByExample
