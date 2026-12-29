/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGermCompression

/-!
# Realising a homeomorphism on a compact part of a chart

Compress the compactum into the neighbourhood of agreement with
a local realisation. Compose with this realisation and undo the
compression in the image chart. The result has compact support
in the union of the two charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [MetricSpace X] {e : E → X} {h : X ≃ₜ X} {K : Set X}

/-- Realise h on a compactum in a chart containing a point with
arbitrarily local realisations of its germ. -/
theorem CanLocalize.extend_in_patch (he : IsOpenEmbedding e)
    {o : X} (hc : CanLocalize h o) (ho : o ∈ range e)
    (hk : IsCompact K) (hs : K ⊆ range e) :
    ∃ H : X ≃ₜ X, (∃ L, IsCompact L ∧ L ⊆ range e ∪ h '' range e ∧
      ∀ x ∉ L, H x = x) ∧ EqOn H h K := by
  obtain ⟨p, rfl⟩ := ho
  let B := e '' closedBall p 1
  have hb : IsCompact B := (isCompact_closedBall p 1).image he.continuous
  have hnb : B ∈ 𝓝 (e p) := Filter.mem_of_superset
    ((he.isOpenMap _ isOpen_ball).mem_nhds (mem_image_of_mem e (mem_ball_self one_pos)))
    (image_mono ball_subset_closedBall)
  obtain ⟨A, hA, hnear⟩ := hc B hnb
  let U := {x | A x = h x}
  have hu : U ∈ 𝓝 (e p) := hnear
  obtain ⟨g, ⟨D, hd, hd', hfix⟩, hmap, -⟩ :=
    compress_chart_at he (mem_range_self p) hk hs hu
  let H := (((g.trans A).trans h.symm).trans g.symm).trans h
  refine ⟨H, ⟨(D ∪ B) ∪ h '' D, (hd.union hb).union (hd.image h.continuous),
    union_subset_union (union_subset hd' (image_subset_range ..)) (image_mono hd'),
    fun x hx ↦ ?_⟩, fun x hx ↦ ?_⟩
  · have h₁ : x ∉ D := fun h ↦ hx (Or.inl (Or.inl h))
    have h₂ : x ∉ B := fun h ↦ hx (Or.inl (Or.inr h))
    have h₃ : h.symm x ∉ D := fun h' ↦ hx (Or.inr ⟨_, h', h.apply_symm_apply x⟩)
    have h₄ : g.symm (h.symm x) = h.symm x := g.symm_apply_eq.mpr (hfix _ h₃).symm
    change h (g.symm (h.symm (A (g x)))) = x
    rw [hfix _ h₁, hA _ h₂, h₄, h.apply_symm_apply]
  · change h (g.symm (h.symm (A (g x)))) = h x
    rw [show A (g x) = h (g x) from hmap hx, h.symm_apply_apply, g.symm_apply_apply]

omit [NormedSpace ℝ E] [ProperSpace E] in
/-- Restrict a homeomorphism supported in a compact part of a chart
to a compactly supported homeomorphism in its coordinates. -/
theorem restrict_to_chart (he : IsOpenEmbedding e) (hk : IsCompact K)
    (hs : K ⊆ range e) (hf : ∀ x ∉ K, h x = x) :
    ∃ G : E ≃ₜ E, (∃ L, IsCompact L ∧ ∀ x ∉ L, G x = x) ∧
      ∀ x, e (G x) = h (e x) := by
  have hr : range e = h ⁻¹' (range e) := by
    ext x
    constructor
    · intro hx
      by_contra h'
      have heq : h x = x := h.injective (hf (h x) (fun hu ↦ h' (hs hu)))
      exact h' (show h x ∈ range e from heq.symm ▸ hx)
    intro hx
    by_contra h'
    have heq := hf x (fun hu ↦ h' (hs hu))
    exact h' (heq ▸ (show h x ∈ range e from hx))
  let d := he.isEmbedding.toHomeomorph
  let G := (d.trans (h.sets hr)).trans d.symm
  have hg (x : E) : e (G x) = h (e x) :=
    congrArg Subtype.val (d.apply_symm_apply (h.sets hr (d x)))
  refine ⟨G, ⟨e ⁻¹' K, he.isEmbedding.isInducing.isCompact_preimage' hk hs, fun x hx ↦ ?_⟩, hg⟩
  exact he.injective ((hg x).trans (hf _ hx))

end TopologyByExample.FixedPointIndex
