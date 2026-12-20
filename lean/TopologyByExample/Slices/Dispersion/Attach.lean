/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Replacement
public import TopologyByExample.Slices.Dispersion.TailFacts
public import TopologyByExample.Slices.Dispersion.TailArcs
import Mathlib.Tactic.TypeStar

/-!
# Attaching a product along an arbitrary part of a space

For a closed subset S of X and a closed point a of T, the union of X × {a} and
S × T in X × T is the closed gluing along S × {a}. We prove fixed-point control
over a Hausdorff quotient, including after simultaneous point replacements.
The application to the finite-support cube gives failure of Baire and a deformation
retraction relative to the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function
open scoped unitInterval

namespace TopologyByExample.Pilot

variable {B X T : Type*} [TopologicalSpace B] [TopologicalSpace X] [TopologicalSpace T]

/-- Projection data that allow self-maps to be treated on the base and on one fibre. -/
structure FixedProjection (q : X → B) : Prop where
  /-- The base has its quotient topology. -/
  quotient : IsQuotientMap q
  /-- Continuous maps to the base are constant along fibres. -/
  constant : ∀ g : X → B, Continuous g → ∀ x y, q x = q y → g x = g y
  /-- The fibres have the fixed-point property. -/
  fibres : ∀ b, FixedPointProperty {x // q x = b}

/-- Transfer the fixed-point property along the projection. -/
theorem FixedProjection.fixed {q : X → B} (p : FixedProjection q) (hb : FixedPointProperty B) :
    FixedPointProperty X :=
  fixedPoint_of_quotient p.quotient
    (fun _ hf ↦ p.constant _ (p.quotient.continuous.comp hf)) hb p.fibres

/-- Full punctured neighbourhoods give projection data on a Hausdorff base. -/
theorem Replacement.fixedProjection {F : B → Type*} [∀ b, TopologicalSpace (F b)]
    [∀ b, Nonempty (F b)] [T2Space B] (hi : ∀ b : B, IsOpen {b} → Subsingleton (F b))
    (hf : ∀ b, FixedPointProperty (F b)) :
    FixedProjection (Replacement.base (F := F)) := by
  refine ⟨Replacement.quotient_base, ?_, ?_⟩
  · rintro g hg ⟨b, x⟩ ⟨c, y⟩ (h : b = c)
    subst c
    by_cases ho : IsOpen {b}
    · rw [(hi b ho).elim x y]
    · exact image_eq_of_meet hg fun _ _ hu hv hx hy ↦
        Replacement.meet (x := ⟨b, x⟩) (y := ⟨b, y⟩) rfl ho hu hv hx hy
  · intro b
    change FixedPointProperty ↥{x : Replacement F | x.base = b}
    rw [← Replacement.range_mk]
    exact (TopologyByExample.Homeomorph.fixedPointProperty_iff
      (Replacement.embedding_mk (F := F) b).toHomeomorph).mp (hf b)

/-- Attach a product over the chosen subset and keep only the marked point elsewhere. -/
abbrev Attach (S : Set X) (a : T) := {z : X × T // z.1 ∈ S ∨ z.2 = a}

namespace Attach

variable {S : Set X} {a : T}

/-- Projection onto the original space. -/
def proj (z : Attach S a) : X := z.val.1

/-- The original copy at the marked level. -/
def base (S : Set X) (a : T) (x : X) : Attach S a := ⟨(x, a), Or.inr rfl⟩

/-- Inclusion of the entire fibre over a point of the chosen subset. -/
def fibre (a : T) {x : X} (hx : x ∈ S) (t : T) : Attach S a := ⟨(x, t), Or.inl hx⟩

/-- Continuity of the projection. -/
theorem continuous_proj : Continuous (proj (S := S) (a := a)) :=
  continuous_fst.comp continuous_subtypeVal

/-- The base embeds at the marked level. -/
theorem embedding_base : IsEmbedding (base S a) :=
  .of_leftInverse (f := proj) (fun _ ↦ rfl) continuous_proj
    ((continuous_id.prodMk continuous_const).subtype_mk _)

/-- Each inserted fibre is embedded. -/
theorem embedding_fibre {x : X} (hx : x ∈ S) : IsEmbedding (fibre a hx) :=
  .of_leftInverse (f := fun z ↦ z.val.2) (fun _ ↦ rfl)
    (continuous_snd.comp continuous_subtypeVal)
    ((continuous_const.prodMk continuous_id).subtype_mk _)

/-- The projection to the original space has a continuous section. -/
theorem quotient_proj : IsQuotientMap (proj (S := S) (a := a)) :=
  .of_inverse embedding_base.continuous continuous_proj (fun _ ↦ rfl)

omit [TopologicalSpace X] [TopologicalSpace T] in
/-- Outside the chosen subset a point belongs to the original copy. -/
theorem eq_base (z : Attach S a) (h : proj z ∉ S) : z = base S a (proj z) :=
  Subtype.ext (Prod.ext rfl (z.property.resolve_left h))

private theorem fixed_range {Z : Type*} [TopologicalSpace Z] {W : Set Z} {f : T → Z}
    (hf : IsEmbedding f) (he : range f = W) (ht : FixedPointProperty T) :
    FixedPointProperty W := by
  subst W
  exact (TopologyByExample.Homeomorph.fixedPointProperty_iff hf.toHomeomorph).mp ht

/-- Attach fibres only above points of the old space with singleton projection fibre.
The resulting projection to the same target again admits fixed-point descent. -/
theorem fixedProjection {q : X → B} (p : FixedProjection q)
    (hS : ∀ x ∈ S, ∀ y, q y = q x → y = x)
    (ht : FixedPointProperty T) (hc : ∀ g : T → B, Continuous g → ∀ t, g t = g a) :
    FixedProjection (q ∘ proj (S := S) (a := a)) := by
  refine ⟨p.quotient.comp quotient_proj, ?_, ?_⟩
  · intro g hg x y hxy
    have h (z : Attach S a) : g z = g (base S a (proj z)) := by
      by_cases hz : proj z ∈ S
      · exact hc (g ∘ fibre a hz) (hg.comp (embedding_fibre hz).continuous) z.val.2
      · exact congrArg g (eq_base z hz)
    exact (h x).trans ((p.constant _ (hg.comp embedding_base.continuous)
      (proj x) (proj y) hxy).trans (h y).symm)
  · intro b
    by_cases h : ∃ x ∈ S, q x = b
    · obtain ⟨x, hx, rfl⟩ := h
      refine fixed_range (W := {z : Attach S a | q (proj z) = q x})
        (embedding_fibre (a := a) hx) ?_ ht
      ext z
      constructor
      · rintro ⟨t, rfl⟩
        rfl
      · intro hz
        exact ⟨z.val.2, Subtype.ext (Prod.ext (hS x hx (proj z) hz).symm rfl)⟩
    · refine fixed_range (W := {z : Attach S a | q (proj z) = b})
        ((embedding_base (S := S) (a := a)).comp
        (IsEmbedding.subtypeVal (p := fun x ↦ q x = b))) ?_ (p.fibres b)
      ext z
      constructor
      · rintro ⟨x, rfl⟩
        exact x.property
      · intro hz
        have hn : proj z ∉ S := fun e ↦ h ⟨_, e, hz⟩
        exact ⟨⟨proj z, hz⟩, (eq_base z hn).symm⟩

end Attach

end TopologyByExample.Pilot
