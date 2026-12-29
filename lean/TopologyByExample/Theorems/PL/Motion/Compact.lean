/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Isotopies on compact Hausdorff spaces

Joint continuity of a family of bijections on a compact Hausdorff space
also gives joint continuity of the inverses. This lets us glue motions
defined on closed subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.FixedPointIndex.Isotopy

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- On a compact Hausdorff space it suffices to check the forward maps. -/
def ofCompact (f : I → X → X) (hc : Continuous fun p : I × X ↦ f p.1 p.2)
    (h₀ : ∀ x, f 0 x = x) (hb : ∀ t, Bijective (f t)) : Isotopy X := by
  let g : I × X → I × X := fun p ↦ (p.1, f p.1 p.2)
  have hg : Bijective g := by
    constructor
    · rintro ⟨t, x⟩ ⟨u, y⟩ h
      obtain rfl : t = u := congrArg Prod.fst h
      exact Prod.ext rfl ((hb t).injective (congrArg Prod.snd h))
    · rintro ⟨t, x⟩
      obtain ⟨y, hy⟩ := (hb t).surjective x
      exact ⟨(t, y), Prod.ext rfl hy⟩
  let e : I × X ≃ₜ I × X := Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective g hg) (continuous_fst.prodMk hc)
  let k : I → X ≃ₜ X := fun t ↦ Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective (f t) (hb t)) (hc.comp (continuous_const.prodMk continuous_id))
  refine ⟨k, h₀, hc, (continuous_snd.comp e.symm.continuous).congr fun p ↦ ?_⟩
  have h : e.symm p = (p.1, (k p.1).symm p.2) :=
    e.symm_apply_eq.mpr (Prod.ext rfl ((k p.1).apply_symm_apply p.2).symm)
  exact congrArg Prod.snd h

@[simp]
theorem ofCompact_apply (f : I → X → X) (hc : Continuous fun p : I × X ↦ f p.1 p.2)
    (h₀ : ∀ x, f 0 x = x) (hb : ∀ t, Bijective (f t)) (t : I) (x : X) :
    (ofCompact f hc h₀ hb).map t x = f t x := rfl

/-- An isotopy of one member of a closed cover by two sets extends by
the identity if it fixes the overlap throughout. -/
theorem extend_closed {s u : Set X} (hs : IsClosed s) (hu : IsClosed u) (h : s ∪ u = univ)
    (H : Isotopy s) (hf : ∀ t x, x.val ∈ u → H.map t x = x) :
    ∃ F : Isotopy X, (∀ t (x : s), F.map t x.val = (H.map t x).val) ∧
      ∀ t x, x ∈ u → F.map t x = x := by
  classical
  let f (t : I) (x : X) := if hx : x ∈ s then (H.map t ⟨x, hx⟩).val else x
  have fs (t : I) (x : s) : f t x.val = (H.map t x).val := dite_eq_left x.property
  have fu (t : I) (x : X) (hx : x ∈ u) : f t x = x := by
    dsimp only [f]
    split
    · rw [hf t _ hx]
    · rfl
  have hc : Continuous fun p : I × X ↦ f p.1 p.2 := by
    have he : (Prod.snd : I × X → X) ⁻¹' s ∪ Prod.snd ⁻¹' u = univ := by
      rw [← preimage_union, h, preimage_univ]
    rw [← continuousOn_univ, ← he]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (hs.preimage continuous_snd)
      (hu.preimage continuous_snd)
    · rw [continuousOn_iff_continuous_domRestrict]
      let b : (Prod.snd : I × X → X) ⁻¹' s → I × s := fun p ↦ (p.val.1, ⟨p.val.2, p.property⟩)
      have hb : Continuous b := continuous_subtypeVal.fst.prodMk
        (continuous_subtypeVal.snd.subtype_mk _)
      exact (continuous_subtypeVal.comp (H.continuous.comp hb)).congr fun p ↦
        (fs p.val.1 ⟨p.val.2, p.property⟩).symm
    · exact continuous_snd.continuousOn.congr fun p hp ↦ fu p.1 p.2 hp
  have h₀ (x : X) : f 0 x = x := by
    dsimp only [f]
    split
    · rw [H.start]
    · rfl
  have hb (t : I) : Bijective (f t) := by
    let g (x : X) := if hx : x ∈ s then ((H.map t).symm ⟨x, hx⟩).val else x
    have gs (x : s) : g x.val = ((H.map t).symm x).val := dite_eq_left x.property
    refine bijective_iff_has_inverse.mpr ⟨g, fun x ↦ ?_, fun x ↦ ?_⟩
    · by_cases hx : x ∈ s
      · rw [fs t ⟨x, hx⟩, gs, Homeomorph.symm_apply_apply]
      · simp only [f, g, dite_eq_right hx]
    · by_cases hx : x ∈ s
      · rw [gs ⟨x, hx⟩, fs, Homeomorph.apply_symm_apply]
      · simp only [g, f, dite_eq_right hx]
  exact ⟨ofCompact f hc h₀ hb, fs, fu⟩

end TopologyByExample.FixedPointIndex.Isotopy
