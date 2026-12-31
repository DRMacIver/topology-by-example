/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Parameter
public import TopologyByExample.Theorems.PL.Motion.Inverse
public import TopologyByExample.Theorems.IsotopyPasting

/-!
# Simultaneous motions on a weak realization

Disjoint isotopies paste whenever each simplex meets only finitely
many regions of motion. This is a condition on the simplex as a whole,
so the complex need not be locally finite.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL.WeakRealization

open scoped unitInterval

variable {V ι : Type*} {K : PreAbstractSimplicialComplex V}

local notation "X" => WeakRealization K

variable {W : ι → Set (WeakRealization K)} {F : ι → Isotopy (WeakRealization K)}
    (hd : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    (hfin : ∀ s ∈ K, ∃ a : Finset ι, ∀ x ∈ simplex K s, ∀ i, x ∈ W i → i ∈ a)
    (hf : ∀ i t x, x ∉ W i → (F i).map t x = x)

include hd hfin hf

private theorem paste_maps :
    ∃ f : I → X → X, (Continuous fun p : I × X ↦ f p.1 p.2) ∧
      (∀ t x, (∀ i, x ∉ W i) → f t x = x) ∧
      ∀ i t x, x ∈ W i → f t x = (F i).map t x := by
  classical
  let f (t : I) (x : X) := if h : ∃ i, x ∈ W i then (F h.choose).map t x else x
  have fo (t : I) (x : X) (h : ∀ i, x ∉ W i) : f t x = x :=
    dite_eq_right (not_exists.mpr h)
  have fi (i : ι) (t : I) (x : X) (h : x ∈ W i) : f t x = (F i).map t x := by
    have hp : ∃ j, x ∈ W j := ⟨i, h⟩
    have he : hp.choose = i := by_contra fun hn ↦
      disjoint_left.mp (hd _ _ hn) hp.choose_spec h
    dsimp only [f]
    rw [dite_eq_left hp, he]
  refine ⟨f, continuous_param fun s hs ↦ ?_, fo, fi⟩
  obtain ⟨a, ha⟩ := hfin s hs
  obtain ⟨G, go, gi⟩ := Isotopy.combine_on hd hf a
  have he (t : I) (x : X) (hx : x ∈ simplex K s) : G.map t x = f t x := by
    by_cases h : ∃ i, x ∈ W i
    · obtain ⟨i, hw⟩ := h
      exact (gi i (ha x hx i hw) t x hw).trans (fi i t x hw).symm
    · exact (go t x fun i _ ↦ not_exists.mp h i).trans (fo t x (not_exists.mp h)).symm
  exact (G.continuous.comp (continuous_fst.prodMk
    ((continuous_faceInclusion hs).comp continuous_snd))).congr
    fun (p : I × ProductFace K s) ↦ he p.1 (faceInclusion K s p.2) p.2.property

/-- Combine disjoint motions, finitely many over each closed simplex. -/
theorem paste :
    ∃ G : Isotopy X, (∀ t x, (∀ i, x ∉ W i) → G.map t x = x) ∧
      ∀ i t x, x ∈ W i → G.map t x = (F i).map t x := by
  let B (i : ι) : Isotopy X :=
    ⟨fun t ↦ ((F i).map t).symm,
      fun x ↦ ((F i).map 0).symm_apply_eq.mpr ((F i).start x).symm,
      (F i).continuous_symm, (F i).continuous⟩
  have hb (i t x) (hx : x ∉ W i) : (B i).map t x = x :=
    ((F i).map t).symm_apply_eq.mpr (hf i t x hx).symm
  obtain ⟨f, fc, fo, fi⟩ := paste_maps hd hfin hf
  obtain ⟨g, gc, go, gi⟩ := paste_maps hd hfin hb
  refine ⟨Isotopy.ofMutual f g fc gc ?_ ?_ ?_, fo, fi⟩
  · intro t x
    by_cases h : ∃ i, x ∈ W i
    · obtain ⟨i, hi⟩ := h
      have hm : (F i).map t x ∈ W i := by
        by_contra he
        exact he ((((F i).map t).injective (hf i t _ he)).symm ▸ hi)
      rw [fi i t x hi, gi i t _ hm]
      exact ((F i).map t).symm_apply_apply x
    · rw [fo t _ (not_exists.mp h), go t _ (not_exists.mp h)]
  · intro t x
    by_cases h : ∃ i, x ∈ W i
    · obtain ⟨i, hi⟩ := h
      have hm : (B i).map t x ∈ W i := by
        by_contra he
        exact he ((((B i).map t).injective (hb i t _ he)).symm ▸ hi)
      rw [gi i t x hi, fi i t _ hm]
      exact ((F i).map t).apply_symm_apply x
    · rw [go t _ (not_exists.mp h), fo t _ (not_exists.mp h)]
  · intro x
    by_cases h : ∃ i, x ∈ W i
    · obtain ⟨i, hi⟩ := h
      exact (fi i 0 x hi).trans ((F i).start x)
    exact fo 0 _ (not_exists.mp h)

end TopologyByExample.PL.WeakRealization
