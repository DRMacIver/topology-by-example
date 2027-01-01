/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Inducing.Bounded
public import TopologyByExample.Theorems.AlphaPointOverlap
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Exceptional fibres and α₁ on their support

Outside an exceptional set the multiplicity may be uniformly bounded.
Over the exceptional set the full dichotomy is precisely the remaining
test. If the fibre sizes there tend to infinity and the support has α₂,
that test is equivalent to α₁ on the support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

open Transversal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {f : X → Y} {E : Set Y} {d : ℕ}

/-- When the exceptional set contains the image of the limit, it suffices to
test the full dichotomy in its inverse image. -/
theorem FullAt.iff_on_preimage (h : FullAt (f x)) (hf : IsInducing f)
    (hx : f x ∈ E) (hb : ∀ z ∉ E, Nonempty ((f ⁻¹' {z}) ↪ Fin d)) :
    FullAt x ↔ FullAt (⟨x, hx⟩ : ↥(f ⁻¹' E)) := by
  refine ⟨fun hh ↦ hh.restrict Subtype.val_injective
    (converges_image_iff IsEmbedding.subtypeVal rfl), ?_⟩
  intro hh
  apply (h.iff_fibres_on hf hb).mpr
  intro t ht hsub hm
  apply (fullAt_iff_fibres (hf.comp IsInducing.subtypeVal)).mp hh t ht
  intro z
  let p := (hm z).some
  have hp (i) : (p i).val ∈ f ⁻¹' E := by
    change f (p i).val ∈ E
    rw [show f (p i).val = z from (p i).property]
    exact hsub i.val i.property
  refine ⟨⟨fun i ↦ ⟨⟨_, hp i⟩, (p i).property⟩, fun i j he ↦ ?_⟩⟩
  have he' : (⟨_, hp i⟩ : ↥(f ⁻¹' E)) = ⟨_, hp j⟩ := congrArg Subtype.val he
  exact p.injective (Subtype.ext (congrArg (Subtype.val : ↥(f ⁻¹' E) → X) he'))

/-- Over an α₁ support any number of indistinguishable copies is harmless. -/
theorem FullAt.of_inducing_except_one (h : FullAt (f x)) (hf : IsInducing f)
    (hb : ∀ z ∉ E, Nonempty ((f ⁻¹' {z}) ↪ Fin d)) (hE : SelectsOn .one (f x) E) :
    FullAt x := by
  apply (h.iff_fibres_on hf hb).mpr
  intro t ht hsub _ _
  obtain ⟨A, _, _, _, ha, hc⟩ := hE t ht hsub (by nofun)
  exact ⟨A, ha, infinite_univ.mono fun i _ ↦ hc i⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem fits_of_deadlines {t : ℕ → Set Y}
    (h : ∀ i, ∀ z ∈ t i, Nonempty (Fin (i + 1) ↪ (f ⁻¹' {z}))) : FitsFibres f t := by
  intro z
  rcases (f ⁻¹' {z}).finite_or_infinite with hf | hi
  · let := hf.fintype
    have bound (i : {i | z ∈ t i}) : i.val < Fintype.card ↥(f ⁻¹' {z}) := by
      obtain ⟨e⟩ := h i.val z i.property
      have he := Fintype.card_le_of_injective e e.injective
      rw [Fintype.card_fin] at he
      exact he
    let u : {i | z ∈ t i} ↪ Fin (Fintype.card ↥(f ⁻¹' {z})) :=
      ⟨fun i ↦ ⟨i.val, bound i⟩, fun _ _ he ↦ Subtype.ext (congrArg Fin.val he)⟩
    exact ⟨u.trans (Fintype.equivFin _).symm.toEmbedding⟩
  exact ⟨(Embedding.subtype _).trans (hi.natEmbedding _)⟩

/-- If the sizes of the fibres tend to infinity on an α₂ support, the full
dichotomy upstairs forces α₁ on that support. Infinite fibres are allowed. -/
theorem FullAt.one_on (h : FullAt x) (hf : IsInducing f)
    (hE : SelectsOn .two (f x) E)
    (hg : ∀ n : ℕ, {z ∈ E | ¬ Nonempty (Fin n ↪ (f ⁻¹' {z}))}.Finite) :
    SelectsOn .one (f x) E := by
  apply (one_iff_omit_finite (fun i ↦ {z | ¬ Nonempty (Fin (i + 1) ↪ (f ⁻¹' {z}))})
    (fun i ↦ hg (i + 1))).mpr
  intro t ht hsub hd
  apply (fullAt_iff_fibres hf).mp h t ht
  · exact fits_of_deadlines fun i z hz ↦ not_not.mp fun hn ↦ disjoint_left.mp (hd i) hz hn
  intro u hu hi
  have hr : Rows (f x) u := fun i ↦
    ⟨(ht i).1.mono (hu i), hi i, (ht i).2.2.subset (hu i)⟩
  obtain ⟨A, _, _, _, ha, hm⟩ := hE u hr (fun i ↦ (hu i).trans (hsub i)) (by nofun)
  exact ⟨A, ha, fun i _ ↦ (hm i).nonempty⟩

/-- A sharp criterion with bounded multiplicity outside E and diverging multiplicity
on E. The support E need not contain the image of the limit. -/
theorem FullAt.iff_one_on (h : FullAt (f x)) (hf : IsInducing f)
    (hb : ∀ z ∉ E, Nonempty ((f ⁻¹' {z}) ↪ Fin d))
    (hE : SelectsOn .two (f x) E)
    (hg : ∀ n : ℕ, {z ∈ E | ¬ Nonempty (Fin n ↪ (f ⁻¹' {z}))}.Finite) :
    FullAt x ↔ SelectsOn .one (f x) E :=
  ⟨fun hh ↦ hh.one_on hf hE hg, h.of_inducing_except_one hf hb⟩

end TopologyByExample.Alpha
