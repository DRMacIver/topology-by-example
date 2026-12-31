/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SevenSphere.ProjectiveBase
import TopologyByExample.Spaces.SevenSphere.Rotation
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# Reflections and a fixed-point-free involution of real projective seven-space

Reflections preserve antipodal pairs. The same holds for left multiplication
by an octonion whose left translation squares to negation. The induced map
on projective space is a free involution.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Function Topology

namespace TopologyByExample.SevenProjective

open SevenSphere

local notation "S" => EuclSphere 7

private theorem descend_involution {f : S → S} (hf : Continuous f)
    (ho : ∀ x, f (-x) = -f x) (hs : ∀ x, q (f (f x)) = q x) :
    ∃ h : Space ≃ₜ Space, ∀ x, h (q x) = q (f x) := by
  let π : C(S, Space) := ⟨q, cover.continuous⟩
  let r : C(S, Space) := ⟨q ∘ f, cover.continuous.comp hf⟩
  have hp : IsQuotientMap π := cover.toIsQuotientMap
  have hr : FactorsThrough r π := by
    intro x y h
    rcases (q_eq x y).mp h with hxy | hxy
    · exact congrArg r hxy
    · change q (f x) = q (f y)
      rw [hxy, ho, q_neg]
  let g := hp.lift r hr
  have hg (x : S) : g (q x) = q (f x) := DFunLike.congr_fun (hp.lift_comp r hr) x
  have hi : Involutive g := by
    intro y
    obtain ⟨x, rfl⟩ := cover.surjective y
    rw [hg, hg, hs]
  exact ⟨⟨⟨g, g, hi, hi⟩, g.continuous, g.continuous⟩, hg⟩

/-- Reflections of the sphere descend to homeomorphisms of its antipodal quotient. -/
public theorem homogeneousSpace : HomogeneousSpace Space := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨x, rfl⟩ := cover.surjective a
  obtain ⟨y, rfl⟩ := cover.surjective b
  let K := (Submodule.span ℝ {x.val - y.val})ᗮ
  let R := K.reflection
  let f (z : S) : S := ⟨R z.val, mem_sphere_zero_iff_norm.mpr
    ((R.norm_map _).trans (mem_sphere_zero_iff_norm.mp z.property))⟩
  have hf : Continuous f := (R.continuous.comp continuous_subtypeVal).subtype_mk _
  have he : f x = y := Subtype.ext (Submodule.reflection_sub (by
    rw [mem_sphere_zero_iff_norm.mp x.property, mem_sphere_zero_iff_norm.mp y.property]))
  obtain ⟨h, hh⟩ := descend_involution hf (fun z ↦ Subtype.ext (map_neg R z.val))
    (fun z ↦ congrArg q (Subtype.ext (K.reflection_reflection z.val)))
  exact ⟨h, (hh x).trans (congrArg q he)⟩

/-- A quarter turn on the seven-sphere induces a fixed-point-free involution. -/
public theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Space := by
  obtain ⟨j, hj⟩ := exists_quarter_turn
  let f (x : S) := sphereMul (j, x)
  have hf : Continuous f := continuous_sphereMul.comp (continuous_const.prodMk continuous_id)
  have ho (x : S) : f (-x) = -f x := sphereMul_neg_right _ _
  have hs (x : S) : f (f x) = -x := hj x
  obtain ⟨h, hh⟩ := descend_involution hf ho (fun x ↦ by rw [hs, q_neg])
  intro hfp
  obtain ⟨y, hy⟩ := hfp.out h
  obtain ⟨x, rfl⟩ := cover.surjective y
  rw [hh, q_eq] at hy
  apply ne_neg_of_mem_unit_sphere ℝ x
  rw [← hs]
  rcases hy with he | he
  · rw [he, he]
  · rw [he, ho, he, neg_neg]

end TopologyByExample.SevenProjective
