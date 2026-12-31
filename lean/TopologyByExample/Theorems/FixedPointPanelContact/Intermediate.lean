/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Step
import Mathlib.Analysis.Complex.Basic

/-!
# Separating intermediate arcs from the stationary source

The upper edge of a panel lies on a chart line after a shear. A
small ambient change carries it off the stationary source, keeping
the initial and final arcs fixed. The same change of coordinates
can then be applied to every subsequent panel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open ArcAvoidance Crossing Panel

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {a b : ℝ}
  {l r : ℝ → ℝ} {C O B : Set X} {f : X ≃ₜ X} {β γ η : ℝ → X}

theorem transport (D : Diagram O β η e a b l r) (J : X ≃ₜ X) (hJ : MapsTo J O O)
    {β' : ℝ → X} (hβ : EqOn β' (J ∘ β) (Icc 0 1)) :
    Diagram O β' (J ∘ η) (J ∘ e) a b l r := by
  refine ⟨J.isOpenEmbedding.comp D.chart, D.left, D.lt, D.right, D.heights, D.strict,
    ?_, fun s hs ↦ ?_, fun s hs ↦ congrArg J (D.finish s hs), ?_, ?_⟩
  · rintro _ ⟨s, hs, z, hz, rfl⟩
    exact hJ (D.inside ⟨s, hs, z, hz, rfl⟩)
  · exact (hβ (subinterval D hs)).trans (congrArg J (D.start s hs))
  · exact fun u hu hn ↦ (hβ hu).trans (congrArg J (D.outside u hu hn))
  exact fun s hs z hz u hu hn h ↦ D.clear s hs z hz u hu hn (J.injective (h.trans (hβ hu)))

theorem edge_axis (he : IsOpenEmbedding e) (h : Heights a b l r) :
    OnAxis (edge e a b r) := by
  obtain ⟨_, R, _, hR, _, _, hr, _⟩ := h.extend
  let S : V ≃ₜ V :=
    { toFun := fun p ↦ (p.1, p.2.1, p.2.2 + R p.1)
      invFun := fun p ↦ (p.1, p.2.1, p.2.2 - R p.1)
      left_inv := fun _ ↦ Prod.ext rfl (Prod.ext rfl (add_sub_cancel_right _ _))
      right_inv := fun _ ↦ Prod.ext rfl (Prod.ext rfl (sub_add_cancel _ _))
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  let J := (Homeomorph.refl ℝ).prodCongr Complex.equivRealProdCLM.toHomeomorph
  refine ⟨e ∘ S ∘ J, he.comp (S.isOpenEmbedding.comp J.isOpenEmbedding), ?_⟩
  rintro _ ⟨s, hs, rfl⟩
  refine ⟨s, congrArg e ?_⟩
  change (s, (0 : ℂ).re, (0 : ℂ).im + R s) = _
  simp [hr hs]

theorem Ready.clean (H : Ready f O C B β) (D : Diagram O β η e a b l r)
    (hc : IsCompact (γ '' Icc 0 1)) (hg : Disjoint (γ '' Icc 0 1) C) :
    ∃ J : X ≃ₜ X, MapsTo J O O ∧ EqOn (J ∘ γ) γ (Icc 0 1) ∧
      Diagram O β (J ∘ η) (J ∘ e) a b l r ∧ Disjoint ((J ∘ η) '' Icc 0 1) C := by
  let U := O \ (β '' Icc 0 1 ∪ γ '' Icc 0 1)
  have hu : IsOpen U :=
    H.patch.sdiff ((isCompact_Icc.image_of_continuousOn H.cont).union hc).isClosed
  have hs : edge e a b r ∩ C ⊆ U := by
    rintro _ ⟨⟨s, hs, rfl⟩, h⟩
    refine ⟨D.inside ⟨s, hs, r s, ⟨D.heights.order _ hs, le_rfl⟩, rfl⟩, ?_⟩
    exact fun h' ↦ h'.elim (disjoint_right.mp H.start h) (disjoint_right.mp hg h)
  have ha := edge_axis D.chart D.heights
  have hv := compact_edge D.chart.continuous D.heights.upper
  obtain ⟨K, hK, _, hk⟩ := ha.separablePair hv H.source H.axis
    (.refl X) (.refl X) hu (by simpa using hs) one_pos
  have hm : MapsTo (K.map 1) O O := by
    intro x hx
    by_contra hn
    exact hn (mem_of_eq_of_mem ((K.map 1).injective
      (hK 1 _ (fun h ↦ hn h.1)).symm).symm hx)
  have hb (s) (hs : s ∈ Icc (0 : ℝ) 1) : K.map 1 (β s) = β s :=
    hK 1 _ fun h ↦ h.2 (Or.inl (mem_image_of_mem _ hs))
  refine ⟨_, hm, fun s hs ↦ hK 1 _ fun h ↦ h.2 (Or.inr (mem_image_of_mem _ hs)),
    transport D _ hm (fun s hs ↦ (hb _ hs).symm), ?_⟩
  have hd : Disjoint (K.map 1 '' edge e a b r) C := by simpa using hk
  apply disjoint_left.mpr
  rintro _ ⟨u, hu, rfl⟩
  by_cases hi : u ∈ Ioo a b
  · have ht := Ioo_subset_Icc_self hi
    exact disjoint_left.mp hd ⟨_, ⟨u, ht, rfl⟩, congrArg _ (D.finish u ht).symm⟩
  rw [comp_apply, ← D.outside u hu hi, hb u hu]
  exact disjoint_left.mp H.start (mem_image_of_mem _ hu)

end TopologyByExample.FixedPointIndex.PanelContact
