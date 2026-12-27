/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Space
public import TopologyByExample.Spaces.SnakeDg.Stretch

/-!
# Finite projections to the bucket handle

Stretching by a finite family of ramps defines a surjection to the
original continuum. Its fibres are exactly the classes determined by
the point of that continuum and the selected additional coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval

namespace Graph

variable (F : Finset Transversal) {z w : Graph}

theorem stretch_zero_iff : stretch F z = 0 ↔ height z = 0 := by
  refine ⟨fun h ↦ ?_, stretch_zero F⟩
  by_contra hn
  obtain ⟨w, hc, ht⟩ := exists_above (code z) 0
  have hl := stretch_lt F hc (ht.trans_lt (lt_of_le_of_ne bot_le (Ne.symm hn)))
  exact hl.ne ((stretch_zero F ht).trans h.symm)

theorem stretch_one_iff : stretch F z = 1 ↔ height z = 1 := by
  refine ⟨fun h ↦ ?_, stretch_one F⟩
  by_contra hn
  obtain ⟨w, hc, ht⟩ := exists_above (code z) 1
  have hl := stretch_lt F hc.symm ((lt_of_le_of_ne le_top hn).trans_eq ht.symm)
  exact hl.ne (h.trans (stretch_one F ht).symm)

/-- Projection from the full graph using the selected ramps. -/
def project : C(Graph, Base) :=
  BucketHandle.binaryCoding.comp (code.prodMk (stretch F))

theorem project_surjective : Surjective (project F) := by
  intro x
  obtain ⟨c, t, rfl⟩ := point_surjective x
  have hc := (connected_vertical c isClosed_univ isConnected_univ).image _
    (stretch F).continuous.continuousOn
  obtain ⟨z, hz, ht⟩ := exists_above c 0
  obtain ⟨w, hw, hs⟩ := exists_above c 1
  have h₀ : 0 ∈ stretch F '' vertical c univ := ⟨z, ⟨hz, trivial⟩, stretch_zero F ht⟩
  have h₁ : 1 ∈ stretch F '' vertical c univ := ⟨w, ⟨hw, trivial⟩, stretch_one F hs⟩
  obtain ⟨u, hu, he⟩ := hc.2.Icc_subset h₀ h₁ (show t ∈ Icc (0 : I) 1 from ⟨bot_le, le_top⟩)
  exact ⟨u, congrArg₂ point hu.1 he⟩

theorem project_eq (hb : base (resolve z) = base (resolve w))
    (hv : ∀ j ∈ F, values z j = values w j) : project F z = project F w := by
  change point (code z) (height z) = point (code w) (height w) at hb
  change point (code z) (stretch F z) = point (code w) (stretch F w)
  have ht := height_eq hb
  by_cases h₀ : height z = 0
  · rw [stretch_zero F h₀, stretch_zero F (ht.symm.trans h₀)]
    rwa [ht, ht.symm.trans h₀] at hb
  by_cases h₁ : height z = 1
  · rw [stretch_one F h₁, stretch_one F (ht.symm.trans h₁)]
    rwa [ht, ht.symm.trans h₁] at hb
  apply congrArg₂ point (code_eq hb h₀ h₁)
  have he : total F z = total F w := by
    unfold total
    rw [ht, Finset.sum_congr (s₁ := F) (s₂ := F) (g := fun j ↦ (values w j : ℝ))
      rfl (fun j hj ↦ congrArg Subtype.val (hv j hj))]
  exact Subtype.ext (congrArg (· / (1 + (F.card : ℝ))) he)

theorem equal_of_project (h : project F z = project F w) :
    base (resolve z) = base (resolve w) ∧ ∀ j ∈ F, values z j = values w j := by
  change point (code z) (stretch F z) = point (code w) (stretch F w) at h
  change point (code z) (height z) = point (code w) (height w) ∧ _
  have hs := height_eq h
  by_cases h₀ : stretch F z = 0
  · have hz := (stretch_zero_iff F).mp h₀
    have hw := (stretch_zero_iff F).mp (hs.symm.trans h₀)
    rw [hz, hw]
    exact ⟨by rwa [← hs, h₀] at h,
      fun j _ ↦ (endpoint_zero hz j).trans (endpoint_zero hw j).symm⟩
  by_cases h₁ : stretch F z = 1
  · have hz := (stretch_one_iff F).mp h₁
    have hw := (stretch_one_iff F).mp (hs.symm.trans h₁)
    rw [hz, hw]
    exact ⟨by rwa [← hs, h₁] at h,
      fun j _ ↦ (endpoint_one hz j).trans (endpoint_one hw j).symm⟩
  have hc := code_eq h h₀ h₁
  have ht : height z = height w :=
    le_antisymm (le_of_not_gt fun hl ↦ (stretch_lt F hc.symm hl).ne hs.symm)
      (le_of_not_gt fun hl ↦ (stretch_lt F hc hl).ne hs)
  refine ⟨congrArg₂ point hc ht, fun j hj ↦ ?_⟩
  exact le_antisymm (le_of_not_gt fun hl ↦
      (stretch_value_lt F hc.symm ht.symm hj hl).ne hs.symm)
    (le_of_not_gt fun hl ↦ (stretch_value_lt F hc ht hj hl).ne hs)

end Graph

end TopologyByExample.SnakeDg
