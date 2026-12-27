/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Combine

/-!
# A well-ordered resolution by coordinate projections

Take the differences of projections at each stage of a well-ordered
chain and the union of all earlier stages. The ranges of these
differences are mutually annihilated by the other projections and
together span the space up to closure. Totality follows by induction
on the vanishing of all earlier coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Banach

universe u

variable {E ι : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [LinearOrder ι] [WellFoundedLT ι] {f : E → StrongDual ℝ E}

/-- Combine bases along an increasing chain of coordinate sets. The closed
span of the union must be the whole space and the union must be norming. -/
theorem HasMarkushevichBasis.of_coordinate_chain {B : ι → Set E} (hm : Monotone B)
    (hd : Dense (Submodule.span ℝ (⋃ i, B i) : Set E)) (hn : NormingOn f (⋃ i, B i))
    (P : ∀ i, CoordinateProjection f (⋃ j : Iio i, B j.val))
    (Q : ∀ i, CoordinateProjection f (B i))
    (h : ∀ i, HasMarkushevichBasis ((P i).block (B i))) : HasMarkushevichBasis E := by
  let D (i : ι) := ⋃ j : Iio i, B j.val
  have hs (i : ι) : D i ⊆ B i := iUnion_subset fun j ↦ hm j.property.le
  have hb (i j : ι) (hij : i < j) : B i ⊆ D j :=
    subset_iUnion (fun k : Iio j ↦ B k.val) ⟨i, hij⟩
  let V (i : ι) := (P i).block (B i)
  let R (i : ι) := (P i).blockProjection (Q i) (hs i)
  refine HasMarkushevichBasis.of_projections V R
    (fun i ↦ (P i).blockProjection_apply (Q i) (hs i)) ?_ ?_ ?_ h
  · intro i j hij x
    apply Subtype.ext
    change (Q i).toMap x.val - (P i).toMap x.val = 0
    rcases lt_or_gt_of_ne hij with hlt | hgt
    · have hz := ((P j).map_eq_zero_iff x.val).mp x.property.2
      have hq := ((Q i).map_eq_zero_iff x.val).mpr fun v hv ↦ hz v (hb i j hlt hv)
      have hp := ((P i).map_eq_zero_iff x.val).mpr fun v hv ↦ hz v (hb i j hlt (hs i hv))
      rw [hq, hp, sub_zero]
    · have hx := Submodule.topologicalClosure_mono (Submodule.span_mono (hb j i hgt))
        x.property.1
      rw [(P i).map_eq_self hx, (Q i).map_eq_self
        (Submodule.topologicalClosure_mono (Submodule.span_mono (hs i)) hx), sub_self]
  · intro W hw hv
    have hc (i : ι) : (Submodule.span ℝ (B i)).topologicalClosure ≤ W := by
      induction i using WellFoundedLT.induction with
      | _ i ih =>
      have hp : (Submodule.span ℝ (D i)).topologicalClosure ≤ W := by
        refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr ?_) hw
        rintro a ha
        obtain ⟨j, hj⟩ := mem_iUnion.mp ha
        exact ih _ j.property ((Submodule.span ℝ (B j.val)).le_topologicalClosure
          (Submodule.subset_span hj))
      intro x hx
      have hr : (Q i).toMap x - (P i).toMap x ∈ W := hv i (R i x).property
      rw [(Q i).map_eq_self hx] at hr
      simpa using W.add_mem hr (hp ((P i).mem x))
    have hu : (Submodule.span ℝ (⋃ i, B i)).topologicalClosure ≤ W := by
      refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr ?_) hw
      intro a ha
      obtain ⟨i, hi⟩ := mem_iUnion.mp ha
      exact hc i ((Submodule.span ℝ (B i)).le_topologicalClosure (Submodule.subset_span hi))
    exact fun x ↦ hu (hd x)
  · intro x hx
    have hq (i : ι) : (Q i).toMap x = 0 := by
      induction i using WellFoundedLT.induction with
      | _ i ih =>
      have hp : (P i).toMap x = 0 := by
        refine ((P i).map_eq_zero_iff x).mpr fun v hv ↦ ?_
        obtain ⟨j, hj⟩ := mem_iUnion.mp hv
        exact ((Q j.val).map_eq_zero_iff x).mp (ih j.val j.property) v hj
      have he : (Q i).toMap x - (P i).toMap x = 0 := congrArg Subtype.val (hx i)
      rwa [hp, sub_zero] at he
    have hz := hn x (hd x) 0 (fun v hv ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp hv
      rw [← (Q i).eval x v hi, hq i, map_zero])
    simpa using hz

end TopologyByExample.Banach
