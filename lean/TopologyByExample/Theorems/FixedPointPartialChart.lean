/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
public import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Topology.MetricSpace.Bounded

/-!
# Transport of isotopies through partial charts

Transport a family supported on a compact subset of the target of a chart,
leaving the complement of its inverse image pointwise fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex

open scoped unitInterval

variable {X E : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X] [TopologicalSpace E]
    {K : Set E}

/-- An isotopy fixing the complement of a set maps the set onto itself at each time. -/
theorem Isotopy.preserves {F : Isotopy E} (hs : ∀ t z, z ∉ K → F.map t z = z)
    (t : I) {z : E} (hz : z ∈ K) : F.map t z ∈ K := by
  by_contra h
  have he := (F.map t).injective (hs t _ h)
  exact h (he.symm ▸ hz)

/-- Extend a compactly supported isotopy of the coordinate space by the identity. -/
theorem extend_partial_chart (e : OpenPartialHomeomorph X E) (hK : IsCompact K)
    (hk : K ⊆ e.target) (F : Isotopy E) (hs : ∀ t z, z ∉ K → F.map t z = z) :
    ∃ H : Isotopy X, (∀ t x, x ∈ e.source → H.map t x = e.symm (F.map t (e x))) ∧
      ∀ t x, x ∉ e.symm '' K → H.map t x = x := by
  classical
  have ht (t : I) {z : E} (hz : z ∈ e.target) : F.map t z ∈ e.target := by
    by_cases hz' : z ∈ K
    · exact hk (F.preserves hs t hz')
    · rwa [hs t _ hz']
  let f (t : I) (x : X) := if x ∈ e.source then e.symm (F.map t (e x)) else x
  have hf (t : I) {x : X} (hx : x ∈ e.source) : f t x = e.symm (F.map t (e x)) :=
    ite_eq_left hx
  have hfix (t : I) (x : X) (hx : x ∉ e.symm '' K) : f t x = x := by
    by_cases he : x ∈ e.source
    · have h : e x ∉ K := fun hh ↦ hx ⟨e x, hh, e.left_inv he⟩
      rw [hf t he, hs t _ h, e.left_inv he]
    · exact ite_eq_right he
  have hc : Continuous fun p : I × X ↦ f p.1 p.2 := by
    refine continuous_iff_continuousAt.mpr ?_
    rintro ⟨t, x⟩
    by_cases hx : x ∈ e.source
    · have hy : ContinuousAt (fun p : I × X ↦ F.map p.1 (e p.2)) (t, x) :=
        F.continuous.continuousAt.comp (continuousAt_fst.prodMk
          ((e.continuousAt hx).comp continuousAt_snd))
      refine ((e.symm.continuousAt (ht t (e.map_source hx))).comp
        (f := fun p : I × X ↦ F.map p.1 (e p.2)) hy).congr ?_
      filter_upwards [(continuousAt_snd (p := (t, x))).preimage_mem_nhds
        (e.open_source.mem_nhds hx)] with p hp
      exact (hf _ hp).symm
    · have hcl := (hK.image_of_continuousOn (e.symm.continuousOn.mono hk)).isClosed
      have h : x ∉ e.symm '' K := by
        rintro ⟨y, hy, rfl⟩
        exact hx (e.map_target (hk hy))
      refine (continuousAt_snd (p := (t, x))).congr ?_
      filter_upwards [(continuousAt_snd (p := (t, x))).preimage_mem_nhds
        (hcl.isOpen_compl.mem_nhds h)] with p hp
      exact (hfix _ _ hp).symm
  have hb (t : I) : Function.Bijective (f t) := by
    let g (y : X) := if y ∈ e.source then e.symm ((F.map t).symm (e y)) else y
    have ht' (y : X) (hy : y ∈ e.source) : (F.map t).symm (e y) ∈ e.target := by
      by_contra hn
      have h := hs t _ (mt (fun h ↦ hk h) hn)
      rw [Homeomorph.apply_symm_apply] at h
      exact hn (h ▸ e.map_source hy)
    have hl : Function.LeftInverse g (f t) := by
      intro x
      by_cases hx : x ∈ e.source
      · dsimp only [g]
        rw [hf t hx, ite_eq_left (e.map_target (ht t (e.map_source hx))),
          e.right_inv (ht t (e.map_source hx)), Homeomorph.symm_apply_apply, e.left_inv hx]
      · simp [g, f, hx]
    have hr : Function.RightInverse g (f t) := by
      intro y
      by_cases hy : y ∈ e.source
      · dsimp only [g]
        rw [ite_eq_left hy, hf t (e.map_target (ht' y hy)), e.right_inv (ht' y hy),
          Homeomorph.apply_symm_apply, e.left_inv hy]
      · simp [g, f, hy]
    exact ⟨hl.injective, hr.surjective⟩
  have h₀ (x : X) : f 0 x = x := by
    by_cases hx : x ∈ e.source
    · rw [hf 0 hx, F.start, e.left_inv hx]
    · exact ite_eq_right hx
  obtain ⟨H, hH⟩ := Isotopy.exists_of_bounded f hc h₀ hb
    (fun _ _ ↦ dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ _) (mem_univ _))
  exact ⟨H, fun t x hx ↦ (hH t x).trans (hf t hx), fun t x hx ↦
    (hH t x).trans (hfix t x hx)⟩

end TopologyByExample.FixedPointIndex
