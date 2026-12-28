/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.CantorCopiesRothberger
public import TopologyByExample.Theorems.FunctionallyCountablePSpace

/-!
# Continuous real images and countable clopen algebras

A point missed by a real image but belonging to its closure is an
endpoint of the closure of the image of a clopen subset. This gives a
countable bound on the omissions and a Polish image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.CountablyManyClopenSets

variable {X : Type*} [TopologicalSpace X] [CountablyManyClopenSets X]

/-- The missing part of the closure of a continuous real image is countable. -/
theorem countable_omissions {f : X → ℝ} (hf : Continuous f) :
    (closure (range f) \ range f).Countable := by
  let C := {U : Set X | IsClopen U}
  have hc : C.Countable := countable_coe_iff.mp (inferInstance : CountablyManyClopenSets X)
  let L (U : Set X) := closure (f '' U)
  let A (U : Set X) := {t : ℝ | IsGreatest (L U) t}
  let B (U : Set X) := {t : ℝ | IsLeast (L U) t}
  have ha (U) : (A U).Countable :=
    Set.Subsingleton.countable (fun _ hp _ hq ↦ IsGreatest.unique hp hq)
  have hb (U) : (B U).Countable :=
    Set.Subsingleton.countable (fun _ hp _ hq ↦ IsLeast.unique hp hq)
  apply (hc.biUnion fun U _ ↦ (ha U).union (hb U)).mono
  rintro t ⟨ht, hm⟩
  let U := f ⁻¹' Iio t
  have hu : Uᶜ = f ⁻¹' Ioi t := by
    ext x
    change ¬ f x < t ↔ t < f x
    exact ⟨fun hn ↦ lt_of_le_of_ne (le_of_not_gt hn) fun he ↦ hm ⟨x, he.symm⟩,
      fun hl ↦ not_lt_of_ge hl.le⟩
  have hv : IsClopen U :=
    ⟨isOpen_compl_iff.mp (hu.symm ▸ isOpen_Ioi.preimage hf), isOpen_Iio.preimage hf⟩
  have he : range f = f '' U ∪ f '' Uᶜ := by rw [← image_union, union_compl_self, image_univ]
  rw [he, closure_union] at ht
  rcases ht with h | h
  · refine mem_iUnion₂.mpr ⟨U, hv, .inl ⟨h, ?_⟩⟩
    apply closure_minimal _ (isClosed_Iic (a := t))
    rintro _ ⟨x, hx, rfl⟩
    exact (show f x < t from hx).le
  refine mem_iUnion₂.mpr ⟨Uᶜ, hv.compl, .inr ⟨h, ?_⟩⟩
  apply closure_minimal _ (isClosed_Ici (a := t))
  rintro _ ⟨x, hx, rfl⟩
  exact le_of_not_gt hx

/-- Continuous real images are Gδ in the real line. -/
theorem isGδ_range {f : X → ℝ} (hf : Continuous f) : IsGδ (range f) := by
  have he : range f = closure (range f) ∩ (closure (range f) \ range f)ᶜ := by
    have := subset_closure (s := range f)
    grind
  rw [he]
  exact isClosed_closure.isGδ.inter (countable_omissions hf).isGδ_compl

/-- Projective Rothberger selection rules out the Cantor copy in an
uncountable Polish image. -/
theorem functionallyCountable (h : ProjectivelyRothberger X) :
    FunctionallyCountable X := by
  intro f hf
  have : PolishSpace (range f) := (isGδ_range hf).polishSpace
  apply countable_coe_iff.mp
  by_contra hn
  exact (ContainsCantorSet.of_polish hn).not_rothberger (h.range_image hf)

/-- The open fibres of a locally constant map are distinct clopen sets. -/
theorem countable_range {Y : Type*} {f : X → Y} (h : IsLocallyConstant f) :
    (range f).Countable := by
  let g (y : range f) : {U : Set X | IsClopen U} :=
    ⟨f ⁻¹' {y.val}, isOpen_compl_iff.mp (h {y.val}ᶜ), h _⟩
  have hi : Injective g := by
    intro y z he
    obtain ⟨x, hx⟩ := y.property
    have hu : x ∈ (g z).val := he ▸ (show x ∈ (g y).val from hx)
    exact Subtype.ext (hx.symm.trans hu)
  exact countable_coe_iff.mp (hi.countable)

/-- A P-space with countably many clopen sets is functionally countable. -/
theorem functionallyCountable_of_pSpace [PSpace X] : FunctionallyCountable X :=
  fun _ hf ↦ countable_range (PSpace.locallyConstant IsGδ.singleton hf)

end TopologyByExample.CountablyManyClopenSets
