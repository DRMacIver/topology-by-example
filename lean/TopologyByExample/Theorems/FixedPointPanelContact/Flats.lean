/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Guide
import TopologyByExample.Theorems.TorusTrick.Cyclic
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Separating test fibres and test points of a strip

A single vertical fibre is on a chart line. For a whole strip
one can instead avoid a point by the two-plane against point
case of disjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

local notation "V" => ℝ × ℝ × ℝ

open ArcAvoidance Crossing TorusTrick

variable {X : Type} [MetricSpace X] {e : V → X} {a b s z : ℝ}
  {l r : ℝ → ℝ} {C : Set X}

theorem guide_axis (he : IsOpenEmbedding e) : OnAxis (guide e l s z) := by
  let P := (Homeomorph.prodCongr (Homeomorph.refl ℝ) Complex.equivRealProdCLM.toHomeomorph).trans
    (Homeomorph.prodComm ℝ (ℝ × ℝ))
  let Q := (P.trans (Homeomorph.prodAssoc ℝ ℝ ℝ)).trans (Homeomorph.addLeft (s, 0, 0))
  refine ⟨e ∘ Q, he.comp Q.isOpenEmbedding, ?_⟩
  rintro _ ⟨u, _, rfl⟩
  refine ⟨u, congrArg e ?_⟩
  change (s, (0 : ℝ), (0 : ℝ)) + ((0 : ℂ).re, (0 : ℂ).im, u) = _
  simp

theorem compact_guide (he : Continuous e) : IsCompact (guide e l s z) :=
  isCompact_Icc.image (by fun_prop)

omit [MetricSpace X] in
theorem strip_image :
    strip e a b l r = e '' strip id a b l r := by
  ext x
  constructor
  · rintro ⟨s, hs, z, hz, rfl⟩
    exact ⟨_, ⟨s, hs, z, hz, rfl⟩, rfl⟩
  rintro ⟨_, ⟨s, hs, z, hz, rfl⟩, rfl⟩
  exact ⟨s, hs, z, hz, rfl⟩

theorem compact_strip (he : Continuous e) (H : Heights a b l r) :
    IsCompact (strip e a b l r) := by
  rw [strip_image]
  exact H.compact.image he

private theorem on_plane : OnFlats 2 (TorusTrick.split.symm '' strip id a b l r) := by
  let M : Submodule ℝ E := LinearMap.ker (LinearMap.proj 1 : E →ₗ[ℝ] ℝ)
  have hm : M < ⊤ := lt_top_iff_ne_top.mpr fun h ↦ by
    have he : (1 : E) ∈ M := h.symm ▸ Submodule.mem_top
    exact one_ne_zero (show (1 : ℝ) = 0 from he)
  have hr := Submodule.finrank_lt_finrank_of_lt hm
  rw [finrank_top, Module.finrank_pi, Fintype.card_fin] at hr
  refine OnFlats.of_submodule 0 (M := M) (Nat.le_of_lt_succ hr) ?_
  rintro _ ⟨_, ⟨s, hs, z, hz, rfl⟩, rfl⟩
  rw [sub_zero]
  exact (rfl : (0 : ℝ) = 0)

/-- Separate the strip from a test point on the other arc. -/
theorem strip_point (he : IsOpenEmbedding e) (H : Heights a b l r)
    (ha : OnAxis C) {x : X} (hx : x ∈ C) : SeparablePair (strip e a b l r) {x} := by
  obtain ⟨j, hj, hc⟩ := ha
  obtain ⟨t, rfl⟩ := hc hx
  let D := TorusTrick.split.trans
    ((Homeomorph.refl ℝ).prodCongr Complex.equivRealProdCLM.toHomeomorph.symm)
  let K := TorusTrick.split.symm '' strip id a b l r
  have hk : IsCompact K := H.compact.image TorusTrick.split.symm.continuous
  intro F G O ho hs ε hε
  have heq : F '' strip e a b l r = (F ∘ e ∘ TorusTrick.split) '' K := by
    unfold K
    rw [strip_image, image_image, image_image]
    simp only [comp_apply, Homeomorph.apply_symm_apply]
  have heq' : G '' {j (t, 0)} = (G ∘ j ∘ D) '' {D.symm (t, 0)} := by
    simp
  rw [heq, heq'] at hs ⊢
  exact move_off_flats_of_three (m := 3) (k := 2) (l := 0) le_rfl (by decide)
    (F.isOpenEmbedding.comp (he.comp TorusTrick.split.isOpenEmbedding))
    (G.isOpenEmbedding.comp (hj.comp D.isOpenEmbedding)) hk isCompact_singleton
    on_plane (OnFlats.of_finite _ (finite_singleton _)) ho hs hε

end TopologyByExample.FixedPointIndex.PanelContact
