/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.CompactStar
import TopologyByExample.Theorems.FixedMore

/-!
# Fixed points of compact star cylinders

On any finite set of arms the substar is a retract of a cube, by taking
the positive part of each coordinate minus the sum of all others. This
gives a fixed point in each prescribed finite set of coordinates, and
compactness supplies a common fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.PilotCompactStar

variable {J : Type}

private abbrev Cube (s : Finset J) := Option ↥s → I

private def encode (s : Finset J) (x : Cylinder J) : Cube s
  | none => x.2
  | some i => proj i.val x.1

private theorem continuous_encode (s : Finset J) : Continuous (encode s) := by
  apply continuous_pi
  rintro (_ | i)
  · exact continuous_snd
  · exact (proj i.val).continuous.comp continuous_fst

variable {s : Finset J}

open Classical in
private def radius (i : s) (x : Cube s) : I :=
  ⟨max 0 ((x (some i)).val - ∑ j ∈ Finset.univ.erase i, (x (some j)).val),
    le_max_left _ _, max_le zero_le_one ((sub_le_self _ (Finset.sum_nonneg
      fun j _ ↦ (x (some j)).property.1)).trans (x (some i)).property.2)⟩

private theorem continuous_radius (i : s) : Continuous (radius i) :=
  (continuous_const.max ((continuous_subtypeVal.comp (continuous_apply (some i))).sub
    (continuous_finsetSum _ fun j _ ↦ continuous_subtypeVal.comp
      (continuous_apply (some j))))).subtype_mk _

private theorem radius_zero {x : Cube s} {i j : s} (hne : j ≠ i)
    (h : x (some i) ≤ x (some j)) : radius i x = 0 := by
  classical
  apply Subtype.ext
  exact max_eq_left (sub_nonpos.mpr (le_trans (show (x (some i)).val ≤ (x (some j)).val from h)
    (Finset.single_le_sum (f := fun k ↦ (x (some k)).val)
      (fun k _ ↦ (x (some k)).property.1) (Finset.mem_erase.mpr ⟨hne, Finset.mem_univ _⟩))))

private theorem radius_encode (i : s) (x : Cylinder J) :
    radius i (encode s x) = proj i.val x.1 := by
  classical
  apply Subtype.ext
  simp only [radius, encode]
  by_cases h : proj i.val x.1 = 0
  · rw [h, Icc.coe_zero]
    exact max_eq_left (sub_nonpos.mpr (Finset.sum_nonneg fun j _ ↦ (proj j.val x.1).property.1))
  have hz (j : s) (hj : j ∈ Finset.univ.erase i) : (proj j.val x.1).val = 0 := by
    have hi : proj j.val x.1 = 0 := by_contra fun hn ↦
      (Finset.mem_erase.mp hj).1 (Subtype.ext (x.1.property _ _ hn h))
    rw [hi, Icc.coe_zero]
  rw [Finset.sum_eq_zero hz, sub_zero, max_eq_right (proj i.val x.1).property.1]

open Classical in
private def decode (x : Cube s) : Cylinder J :=
  (⟨fun i ↦ if h : i ∈ s then radius ⟨i, h⟩ x else 0, by
    intro i j hi hj
    by_contra hn
    by_cases hs : i ∈ s
    · by_cases ht : j ∈ s
      · simp only [dite_eq_left hs] at hi
        simp only [dite_eq_left ht] at hj
        have he : (⟨i, hs⟩ : s) ≠ ⟨j, ht⟩ := fun e ↦ hn (congrArg Subtype.val e)
        rcases le_total (x (some ⟨i, hs⟩)) (x (some ⟨j, ht⟩)) with h | h
        · exact hi (radius_zero he.symm h)
        exact hj (radius_zero he h)
      exact hj (dite_eq_right ht)
    exact hi (dite_eq_right hs)⟩, x none)

private theorem continuous_decode : Continuous (decode (s := s)) := by
  classical
  refine Continuous.prodMk (Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _) (continuous_apply _)
  by_cases hi : i ∈ s
  · simp only [dite_eq_left hi]
    exact continuous_radius _
  simp only [dite_eq_right hi]
  exact continuous_const

private theorem proj_decode (x : Cylinder J) (i : J) (hi : i ∈ s) :
    proj i (decode (encode s x)).1 = proj i x.1 :=
  (dite_eq_left hi).trans (radius_encode ⟨i, hi⟩ x)

/-- The compact cylinder has the fixed-point property, regardless of the number of arms. -/
theorem fixedPointProperty_cylinder [Nonempty J] : FixedPointProperty (Cylinder J) := by
  refine ⟨fun f hf ↦ ?_⟩
  let A (i : J) := {p : Cylinder J | proj i (f p).1 = proj i p.1 ∧ (f p).2 = p.2}
  have hc (i) : IsClosed (A i) :=
    (isClosed_eq ((proj i).continuous.comp hf.fst) ((proj i).continuous.comp continuous_fst)).inter
      (isClosed_eq hf.snd continuous_snd)
  have hn (s : Finset J) : (⋂ i ∈ s, A i).Nonempty := by
    obtain ⟨x, hx⟩ := (fixedPoint_cube (Option ↥s)).out (encode s ∘ f ∘ decode)
      ((continuous_encode _).comp (hf.comp continuous_decode))
    have he : decode (encode s (f (decode x))) = decode x := congrArg decode hx
    refine ⟨decode x, mem_iInter₂.mpr fun i hi ↦ ⟨?_, congrFun hx none⟩⟩
    exact (proj_decode _ i hi).symm.trans (congrArg (fun p ↦ proj i p.1) he)
  obtain ⟨p, hp⟩ := CompactSpace.iInter_nonempty hc hn
  exact ⟨p, Prod.ext (Subtype.ext (funext fun i ↦ (mem_iInter.mp hp i).1))
    (mem_iInter.mp hp (Classical.arbitrary J)).2⟩

/-- The star is a retract of its cylinder. -/
theorem fixedPointProperty [Nonempty J] : FixedPointProperty (Space J) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨p, hp⟩ := (fixedPointProperty_cylinder (J := J)).out (fun p ↦ (f p.1, p.2))
    ((hf.comp continuous_fst).prodMk continuous_snd)
  exact ⟨p.1, congrArg Prod.fst hp⟩

end TopologyByExample.PilotCompactStar
