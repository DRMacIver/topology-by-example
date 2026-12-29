/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Boundary.Panel
public import TopologyByExample.Theorems.PairCancellation.TentDisk

/-!
# Separating the images of both edges from a panel

The extended upper edge is protected. Points of its tails belong
to its image and can therefore be kept outside the working patch.
A second compact union of chart arcs can be protected as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Boundary

open Crossing PanelContact Tent

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {a b : ℝ} {l : ℝ → ℝ} {W U : Set X}

theorem axis_edge (he : IsOpenEmbedding e) (hl : Continuous l) (hab : a ≤ b) :
    Axes (edge e a b l) :=
  .of_axis (compact_edge he.continuous hl.continuousOn) (edge_axis he (l := l)
    ⟨hab, hl.continuousOn, hl.continuousOn, fun _ _ ↦ le_rfl, rfl, rfl⟩)

omit [MetricSpace X] in
theorem bottom_sub (h : Heights a b 0 l) :
    edge e a b 0 ⊆ disk e a b l := by
  rintro _ ⟨s, hs, rfl⟩
  exact ⟨s, hs, _, ⟨le_rfl, h.order s hs⟩, rfl⟩

omit [MetricSpace X] in
theorem top_sub (h : Heights a b 0 l) :
    edge e a b l ⊆ disk e a b l := by
  rintro _ ⟨s, hs, rfl⟩
  exact ⟨s, hs, _, ⟨h.order s hs, le_rfl⟩, rfl⟩

omit [MetricSpace X] in
theorem loop_sub (h : Heights a b 0 l) : loop e a b l ⊆ disk e a b l :=
  union_subset (bottom_sub h) (top_sub h)

omit [MetricSpace X] in
private theorem off_top (he : Injective e)
    {s z : ℝ} (hz : z < l s) : e (s, 0, z) ∉ edge e a b l := by
  rintro ⟨t, _, ht⟩
  have hst : t = s := congrArg Prod.fst (he ht)
  subst t
  exact hz.ne (congrArg (fun v ↦ v.2.2) (he ht)).symm

/-- Clear both images, with the prescribed map untouched on the
upper edge, its exterior continuation and any extra protected arcs. -/
theorem off_disk [CompactSpace X] (he : IsOpenEmbedding e)
    (hab : a < b) (hl : Continuous l) (h : Heights a b 0 l)
    (hp : ∀ s ∈ Ioo a b, 0 < l s) (ho : IsOpen U) (hf : ∀ x ∈ U, f x ≠ x)
    (hi : MapsTo f (disk e a b l) U)
    (ht : edge e 0 1 l ⊆ edge e a b l ∪ f '' edge e 0 1 l)
    (hs : Disjoint (f '' loop e a b l) (loop e a b l ∪ W))
    (hd : Disjoint (f '' edge e a b l) (disk e a b l))
    (hw : Axes W) (hW : Disjoint W (disk e a b l)) :
    ∃ P Q : Isotopy X, Supported P U ∧ Supported Q U ∧
      (∀ x, Q.map 1 (f (P.map 1 x)) = x ↔ f x = x) ∧
      let g := ((P.map 1).trans f).trans (Q.map 1)
      EqOn g f (edge e 0 1 l ∪ W) ∧ Disjoint (g '' loop e a b l) (disk e a b l) := by
  let A := edge e a b 0
  let B := edge e a b l
  let M := B ∪ W
  let F := edge e 0 1 l
  let D := disk e a b l
  have hM : Axes M := (axis_edge he hl hab.le).union hw
  have hF : IsCompact F := compact_edge he.continuous hl.continuousOn
  have hA : A ∪ M = loop e a b l ∪ W := (union_assoc A B W).symm
  have h' (s z : ℝ) (hs' : s ∈ Ioo a b) (hz : z ∈ Ico (0 : ℝ) (l s)) :
      e (s, 0, z) ∈ D :=
    ⟨s, Ioo_subset_Icc_self hs', z, ⟨hz.1, hz.2.le⟩, rfl⟩
  have hside : Side f e a b l M (U \ f '' F) := by
    refine ⟨he, hab, hl, h, hp, hM, axis_edge he continuous_const hab.le, ?_,
      ho.sdiff (hF.image f.continuous).isClosed, fun x hx ↦ hf x hx.1, ?_, ?_⟩
    · rw [hA]
      exact hs.mono_left (image_mono subset_union_left)
    · intro s h₁ z h₂
      refine ⟨hi (h' s z h₁ h₂), ?_⟩
      rintro ⟨x, hx, heq⟩
      exact off_top he.injective h₂.2 (show e (s, 0, z) ∈ F from f.injective heq ▸ hx)
    intro s h₁ z h₂
    rintro (hx | hx)
    · exact off_top he.injective h₂.2 hx
    exact disjoint_left.mp hW hx (h' s z h₁ h₂)
  have hk : IsCompact (D ∪ W) := (compact_strip he.continuous h).union hw.compact
  have hc : A ∪ M ⊆ D ∪ W := by
    rw [hA]
    exact union_subset_union (loop_sub h) Subset.rfl
  have hu : Disjoint (f '' B) (D ∪ W) := by
    rw [disjoint_union_right]
    exact ⟨hd, hs.mono (image_mono subset_union_right) subset_union_right⟩
  obtain ⟨P, Q, hP, hQ, hfix, hpre, hpost, hgap⟩ := hside.realize hk hc hu
  let g := ((P.map 1).trans f).trans (Q.map 1)
  have hm : EqOn g f M := by
    intro x hx
    change Q.map 1 (f (P.map 1 x)) = f x
    rw [hpre (Or.inr hx)]
    exact hpost ⟨x, hx, rfl⟩
  refine ⟨P, Q, hP.mono sdiff_subset, hQ.mono sdiff_subset, hfix, ?_, ?_⟩
  · rintro x (hx | hx)
    · have hq : Q.map 1 (f x) = f x := hQ.fixed fun hq ↦ hq.2 ⟨x, hx, rfl⟩
      rcases ht hx with hy | hy
      · exact hm (Or.inl hy)
      have hp' : P.map 1 x = x := hP.fixed fun hp' ↦ hp'.2 hy
      change Q.map 1 (f (P.map 1 x)) = f x
      rwa [hp']
    exact hm (Or.inr hx)
  apply disjoint_left.mpr
  rintro _ ⟨x, (hx | hx), rfl⟩ hy
  · have hxy : g x = Q.map 1 (f x) :=
      congrArg (Q.map 1 ∘ f) (hpre (Or.inl hx))
    exact disjoint_left.mp hgap ⟨_, ⟨x, hx, rfl⟩, hxy.symm⟩ (Or.inl hy)
  exact disjoint_left.mp hd ⟨_, hx, (hm (Or.inl hx)).symm⟩ hy

end Boundary

end TopologyByExample.FixedPointIndex.Cancellation.Three
