/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Preparation.Separate
public import TopologyByExample.Theorems.FixedPointPanelContact.Arc
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving an arc whose initial position may meet its source

First clear the initial arc by a small postcomposition that fixes
the destination. Conjugate the entire prescribed motion by the
same homeomorphism, then use the panel theorem once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation

open ArcAvoidance Crossing PanelContact

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] [CompactSpace X]
  {e : V → X} {U B C W : Set X} {f : X ≃ₜ X} {β : ℝ → X}

/-- Only the destination need be disjoint from the source, provided
the endpoints lie in stationary neighbourhoods. -/
theorem move_arc (he : IsOpenEmbedding e) (hβ : ∀ s, β s = e (s, 0))
    (hu : IsOpen U) (hf : ∀ x ∈ U, f x ≠ x) (hc : IsCompact C) (hc' : OnAxis C)
    (hb : IsCompact B) (hd : Disjoint U B) (him : f '' C = β '' Icc 0 1 ∪ B)
    (G : Isotopy X) (hw : IsOpen W) (h₀ : β 0 ∈ W) (h₁ : β 1 ∈ W)
    (hfix : ∀ t x, x ∈ W → G.map t x = x)
    (ht : ∀ t s, s ∈ Ioo (0 : ℝ) 1 → G.map t (β s) ∈ U)
    (hγ : Disjoint ((G.map 1 ∘ β) '' Icc 0 1) C) :
    Motion f U C B β (G.map 1 ∘ β) := by
  let A := β '' Icc 0 1
  let Z := (G.map 1 ∘ β) '' Icc 0 1
  have hcont : Continuous β := by
    rw [funext hβ]
    exact he.continuous.comp (continuous_id.prodMk continuous_const)
  have ha : IsCompact A := isCompact_Icc.image hcont
  have ha' : OnAxis A := by
    unfold A
    rw [funext hβ]
    exact on_axis he _
  have hz : IsCompact Z := isCompact_Icc.image ((G.map 1).continuous.comp hcont)
  have hsub : A ∩ C ⊆ U \ Z := by
    rintro _ ⟨⟨s, hs, rfl⟩, hy⟩
    have hn : β s ∉ Z := disjoint_right.mp hγ hy
    have hs' : s ∈ Ioo (0 : ℝ) 1 := by
      rcases hs.1.eq_or_lt with h | h
      · subst s
        exact (hn ⟨0, hs, hfix 1 _ h₀⟩).elim
      rcases hs.2.eq_or_lt with h' | h'
      · subst s
        exact (hn ⟨1, hs, hfix 1 _ h₁⟩).elim
      exact ⟨h, h'⟩
    exact ⟨by simpa only [G.start] using ht 0 s hs', hn⟩
  obtain ⟨J, hj, hclear, hfixed⟩ := clear_first (hu.sdiff hz.isClosed)
    (fun x hx ↦ hf x hx.1) ha hc ha' hc' hsub
  have hs : Supported J U := hj.mono sdiff_subset
  have hB : EqOn (J.map 1) id B := fun _ hx ↦ hs.fixed (disjoint_right.mp hd hx)
  let j := J.map 1
  have hready : Ready (f.trans j) U C B (j ∘ β) := by
    refine ⟨hu, fun x hx h ↦ hf x hx ((hfixed x).mp h), hc, hc', hb, hd, ?_,
      (j.continuous.comp hcont).continuousOn, ?_⟩
    · change (j ∘ f) '' C = _
      rw [image_comp, him, image_union, image_image, image_congr hB, image_id]
      rfl
    rw [image_comp]
    exact hclear
  have eq (t s) : (G.conjugate j).map t (j (β s)) = j (G.map t (β s)) := by
    change j (G.map t (j.symm (j (β s)))) = _
    rw [j.symm_apply_apply]
  have agree (s) (hs : s ∈ Icc (0 : ℝ) 1) :
      (G.conjugate j).map 1 (j (β s)) = G.map 1 (β s) :=
    (eq 1 s).trans (hj.fixed fun h ↦ h.2 ⟨s, hs, rfl⟩)
  have hW (t x) (hx : x ∈ j '' W) : (G.conjugate j).map t x = x := by
    obtain ⟨y, hy, rfl⟩ := hx
    change j (G.map t (j.symm (j y))) = _
    rw [j.symm_apply_apply, hfix _ _ hy]
  obtain ⟨P, Q, hp, hq, hfix', hp', hq', hm⟩ :=
    hready.move (j.isOpenEmbedding.comp he) (fun s _ ↦ congrArg j (hβ s))
      (G.conjugate j) (j.isOpenMap W hw) (mem_image_of_mem _ h₀)
      (mem_image_of_mem _ h₁) hW (fun t s h _ ↦ (eq t s).symm ▸ supported_maps hs (ht t s h))
      (by rw [image_congr (show EqOn ((G.conjugate j).map 1 ∘ j ∘ β) (G.map 1 ∘ β)
        (Icc 0 1) from agree)]; exact hγ)
  refine ⟨P, J.trans Q, hp, hs.trans hq, fun x ↦ (hfix' x).trans (hfixed x), hp',
    fun x hx ↦ (congrArg (Q.map 1) (hB hx)).trans (hq' hx), ?_⟩
  exact fun s hs ↦ (hm s hs).trans (agree s hs)

assert_standard_axioms move_arc

end TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation
