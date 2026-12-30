/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.GridDispersion
public import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.CoreCube.Separation
import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Spaces.DiscreteReals

/-!
# A generic point does not suffice for the dispersion conjunction

Adjoin a generic point to an uncountable discrete space. For the base,
adjoin one more point whose only open neighbourhood is the whole space.
Using this second point as the site makes every base point specialize
to every attached point. No countable deletion can remove all these pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

/-- Generic points of the base remain generic in any row construction. -/
theorem hasGenericPoint_iff {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T] :
    HasGenericPoint (Space A S T) ↔ HasGenericPoint A.B := by
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨foot x, fun b ↦ (hx (base b)).map continuous_foot⟩
  · rintro ⟨b, hb⟩
    exact ⟨base b, fun x ↦ base_specializes.mpr (hb (foot x))⟩

private def singleSite (Y : Type) [TopologicalSpace Y] : Design where
  B := OpenExtension Y
  top := inferInstance
  D := {OpenExtension.point}
  count := countable_singleton _
  active := univ
  uniform := true
  code := ⟨Prod.snd, fun _ _ h ↦ Prod.ext (Subsingleton.elim _ _) h⟩
  p := ⟨_, rfl⟩
  q := ⟨_, rfl⟩

/-- The base and both attachments can be T₀ spaces with generic points
and countable dispersion sets while their combination lacks a countable dispersion set. -/
theorem dispersion_counterexample :
    ∃ (A : Design) (Y : Type) (_ : TopologicalSpace Y),
      T0Space A.B ∧ HasGenericPoint A.B ∧ HasCountableDispersionSet A.B ∧
      T0Space Y ∧ HasGenericPoint Y ∧ HasCountableDispersionSet Y ∧
      T0Space (Space A Y Y) ∧ HasGenericPoint (Space A Y Y) ∧
      ¬HasCountableDispersionSet (Space A Y Y) := by
  let X := WithDiscreteTopology ℝ
  let Y := ClosedExtension X
  let A := singleSite Y
  let p : Y := ClosedExtension.point
  have hx : Uncountable X := not_countable_iff.mp DiscreteReals.not_countable
  have hg : HasGenericPoint Y := ⟨p, ClosedExtension.point_specializes⟩
  have hb : HasGenericPoint A.B := by
    refine ⟨OpenExtension.some p, ?_⟩
    intro b
    change OpenExtension Y at b
    cases b with
    | point => exact OpenExtension.specializes_point _
    | coe y => exact (ClosedExtension.point_specializes y).map OpenExtension.continuous_some
  have ht : IsTotallyDisconnected ({p}ᶜ : Set Y) := by
    rw [← ClosedExtension.range_some, ← image_univ]
    exact ClosedExtension.isEmbedding_some.isTotallyDisconnected_image.mpr
      TotallyDisconnectedSpace.isTotallyDisconnected_univ
  have hd : HasCountableDispersionSet (OpenExtension Y) := by
    let D : Set (OpenExtension Y) := {OpenExtension.point, OpenExtension.some p}
    have he : Dᶜ = OpenExtension.some '' ({p}ᶜ : Set Y) := by
      ext z
      cases z with
      | point => simp [D]
      | coe y => simp [D, OpenExtension.some_injective.mem_set_image]
    refine ⟨⟨D, (countable_singleton _).insert _, ?_⟩⟩
    rw [he]
    exact OpenExtension.isEmbedding_some.isTotallyDisconnected_image.mpr ht
  have ha : T0Space A.B := inferInstanceAs (T0Space (OpenExtension Y))
  refine ⟨A, Y, inferInstance, ha, hb, hd, inferInstance, hg,
    ⟨⟨{p}, countable_singleton _, ht⟩⟩, inferInstance, hasGenericPoint_iff.mpr hb, ?_⟩
  intro h
  have hi : Uncountable A.B := inferInstanceAs (Uncountable (OpenExtension Y))
  exact not_countable_univ ((countable_predecessors h).mono
    (show (univ : Set A.B) ⊆ _ from fun b _ ↦ OpenExtension.specializes_point b))

end TopologyByExample.CoreCube.Space
