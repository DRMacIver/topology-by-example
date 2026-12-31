/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Faces
import TopologyByExample.Theorems.UnknotControl

/-!
# Moving a point while fixing the bottom face

In a cylinder on a Hilbert cube, any two points off the bottom face
are equivalent by an ambient homeomorphism that fixes the bottom.
This follows by unknotting the union of that face with one point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open Unknot

private theorem add_point {X : Type*} [TopologicalSpace X] (h : IsCube X)
    {A : Set X} (ha : IsZSet A) (x : X) : IsZSet (A ∪ {x}) := by
  obtain ⟨e⟩ := h
  have hz := z_image ((z_image ha e).union (isZSet_singleton (e x))) e.symm
  simpa only [image_union, image_singleton, image_image, Homeomorph.symm_apply_apply,
    image_id'] using hz

/-- The complement of the bottom face of a Hilbert cube cylinder is
a single orbit under the pointwise stabilizer of that face. -/
theorem IsCube.move_off_face {K : Type*} [TopologicalSpace K] [T2Space K] [CompactSpace K]
    (h : IsCube K) {x y : I × K} (hx : x.1 ≠ 0) (hy : y.1 ≠ 0) :
    ∃ d : I × K ≃ₜ I × K, (∀ k, d (0, k) = (0, k)) ∧ d x = y := by
  let i := fun k : K ↦ ((0 : I), k)
  have hi : Continuous i := continuous_const.prodMk continuous_id
  have hz : IsZSet (range i) := by
    refine z_ends (isCompact_range hi).isClosed continuous_fst
      (continuous_fst.prodMk continuous_snd.snd) (fun _ ↦ rfl) (fun _ _ ↦ rfl) ?_
    rintro _ ⟨k, rfl⟩
    exact .inl rfl
  let f := fun z : I × K ↦ Sum.elim i (fun _ : Unit ↦ z)
  have hc (z : I × K) : Continuous (f z) := continuous_sum_dom.mpr ⟨hi, continuous_const⟩
  have hf {z : I × K} (hn : z.1 ≠ 0) : Injective (f z) := by
    rintro (a | _) (b | _) he
    · exact congrArg Sum.inl (congrArg Prod.snd he)
    · exact (hn (congrArg Prod.fst he.symm)).elim
    · exact (hn (congrArg Prod.fst he)).elim
    · rfl
  have hr (z : I × K) : IsZSet (range (f z)) := by
    have he : range (f z) = range i ∪ {z} := by
      ext w
      constructor
      · rintro ⟨k | _, rfl⟩
        · exact .inl ⟨k, rfl⟩
        · exact .inr rfl
      · rintro (⟨k, rfl⟩ | (rfl : w = z))
        · exact ⟨.inl k, rfl⟩
        · exact ⟨.inr (), rfl⟩
    rw [he]
    exact add_point h.interval hz z
  obtain ⟨e, he⟩ := h.interval.extend h.interval (hc x) (hf hx) (hr x)
    (hc y) (hf hy) (hr y)
  exact ⟨e, fun k ↦ he (.inl k), he (.inr ())⟩

end TopologyByExample.ConeSquare
