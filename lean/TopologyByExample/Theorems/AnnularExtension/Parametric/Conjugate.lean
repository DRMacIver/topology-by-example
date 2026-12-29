/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Parametric.Family
public import TopologyByExample.Theorems.AnnularExtension.Contraction
import Mathlib.Tactic.Linarith

/-!
# Continuity of transported contractions

Use the inverse chart on the image of one compact annulus together
with the identity off the smaller support. This needs only joint
continuity of the forward maps of the given family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric Function Filter Topology

namespace TopologyByExample.FixedPointIndex.CollarFill.Family

private theorem on_image {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [T2Space Y] {S : Set X} {f : X → Y} {g : Y → Z}
    (hs : IsCompact S) (hc : ContinuousOn f S) (hi : InjOn f S)
    (hg : ContinuousOn (g ∘ f) S) : ContinuousOn g (f '' S) := by
  let := isCompact_iff_compactSpace.mp hs
  have he := hc.domRestrict.isClosedEmbedding (injOn_iff_injective.mp hi)
  rw [← range_domRestrict, ← image_univ, he.isEmbedding.isInducing.continuousOn_image_iff]
  exact hg.domRestrict.continuousOn

variable {T : Type*} [TopologicalSpace T] [T2Space T] [CompactSpace T]
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [ProperSpace V]
    {h : T → OpenPartialHomeomorph V V} {g : T → V ≃ₜ V}

/-- Evaluations of the conjugates by the annular charts are jointly continuous. -/
theorem continuous_conjugate (hh : Family h)
    (hg : ∀ t, ∀ x ∈ (h t).source, g t (h t x) = h t (shell x))
    (hi : ∀ t y, y ∉ h t '' band 2 (49 / 5) → g t y = y) :
    Continuous fun p : T × V ↦ g p.1 p.2 := by
  let U : Set (T × V) := univ ×ˢ broad V
  let F (p : T × V) := (p.1, h p.1 p.2)
  let G (p : T × V) := g p.1 p.2
  have hF : ContinuousOn F U := by
    rintro ⟨t, x⟩ hp
    exact (continuousAt_fst.prodMk (hh.varies t x (broad_bounds hp.2))).continuousWithinAt
  have hI : InjOn F U := by
    rintro ⟨t, x⟩ hx ⟨u, y⟩ hy he
    obtain rfl : t = u := congrArg Prod.fst he
    exact Prod.ext rfl ((h t).injOn (hh.broad_sub t hx.2) (hh.broad_sub t hy.2)
      (congrArg Prod.snd he))
  have hG : ContinuousOn G (F '' U) := by
    apply on_image (isCompact_univ.prod (compact_band _ _)) hF hI
    refine ContinuousOn.congr (f := fun p : T × V ↦ h p.1 (shell p.2)) ?_ ?_
    · rintro ⟨t, x⟩ hp
      have hb := broad_bounds hp.2
      have he : ContinuousAt (fun p : T × V ↦ (p.1, shell p.2)) (t, x) :=
        continuousAt_fst.prodMk (shell.continuous.continuousAt.comp continuousAt_snd)
      exact ((hh.varies t (shell x) ⟨shell_gt hb.1, (shell_le x).trans_lt hb.2⟩).comp
        (f := fun p : T × V ↦ (p.1, shell p.2)) he).continuousWithinAt
    · rintro ⟨t, x⟩ hp
      exact hg t x (hh.broad_sub t hp.2)
  let K : Set (T × V) := univ ×ˢ band 2 (49 / 5)
  have hK : IsClosed (F '' K) := by
    have hs : K ⊆ U := fun _ hp ↦ ⟨hp.1, narrow_sub hp.2⟩
    exact ((isCompact_univ.prod (compact_band _ _)).image_of_continuousOn (hF.mono hs)).isClosed
  apply continuous_iff_continuousAt.mpr
  rintro ⟨t, y⟩
  by_cases hm : (t, y) ∈ F '' K
  · obtain ⟨⟨u, x⟩, hx, he⟩ := hm
    have hb := broad_bounds (narrow_sub hx.2)
    have hd := near_norm (hh.close u x hb.1 hb.2).2
    have he' : h u x = y := congrArg Prod.snd he
    rw [he'] at hd
    have hl : 19 / 10 < ‖y‖ := by linarith [hx.2.1]
    have hu : ‖y‖ < 99 / 10 := by linarith [hx.2.2]
    have hU : F '' U ∈ 𝓝 (t, y) := by
      filter_upwards [(isOpen_lt continuous_const continuous_snd.norm).mem_nhds hl,
        (isOpen_lt continuous_snd.norm continuous_const).mem_nhds hu] with p hp hp'
      obtain ⟨z, hz, he⟩ := hh.covers p.1 hp hp'
      exact ⟨(p.1, z), ⟨mem_univ _, hz⟩, Prod.ext rfl he⟩
    exact hG.continuousAt hU
  · refine (continuousAt_snd (p := (t, y))).congr ?_
    filter_upwards [hK.isOpen_compl.mem_nhds hm] with p hp
    refine (hi p.1 p.2 ?_).symm
    rintro ⟨x, hx, he⟩
    exact hp ⟨(p.1, x), ⟨mem_univ _, hx⟩, Prod.ext rfl he⟩

end TopologyByExample.FixedPointIndex.CollarFill.Family
