/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualLabels
public import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Common specialisations of eventually alternating labels

Translate two representatives so that both have the identity on the even
positions of a common tail. Blanking out all earlier coordinates then
gives a common specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In the full label space a sequence specialises to precisely its restrictions. -/
theorem LabelCover.specializes_iff {G : Type*} {x y : LabelCover.Total G} :
    x ⤳ y ↔ ∀ n a, y.val n = some a → x.val n = some a := by
  refine ⟨fun h n a ha ↦ h.mem_open (LabelCover.open_slice n a) ha, fun h ↦ ?_⟩
  rw [specializes_iff_pure]
  change pure x ≤ @nhds (LabelCover.Total G)
    (generateFrom {U | ∃ n a, U = LabelCover.slice n a}) y
  rw [nhds_generateFrom]
  refine le_iInf₂ ?_
  rintro _ ⟨hy, n, a, rfl⟩
  exact le_principal_iff.mpr (h n a hy)

namespace EventualLabels

variable {G : Type*} [Group G]

private theorem normalized (x : Space G) :
    ∃ y : Total G, project y = x ∧ ∀ᶠ n in atTop, y.val.val n = (LabelCover.first G).val n := by
  obtain ⟨y, rfl⟩ := quotient_covering.surjective x
  obtain ⟨g, hg⟩ := y.property
  refine ⟨g⁻¹ • y, quotient_covering.map_smul g⁻¹, ?_⟩
  filter_upwards [hg] with n hn
  rw [smul_val, LabelCover.smul_val, hn, ← LabelCover.smul_val, inv_smul_smul]

private def tail (N : ℕ) : Total G := by
  let b := LabelCover.first G
  refine ⟨⟨fun n ↦ if N ≤ n then b.val n else none, ?_, ?_⟩, 1, ?_⟩
  · refine b.blanks.mono fun n hn ↦ ?_
    change (if N ≤ n then b.val n else none) = none
    split
    · exact hn
    · rfl
  · refine (b.labels.sdiff (finite_Iio N)).mono ?_
    rintro n ⟨hn, hN⟩
    change (if N ≤ n then b.val n else none) ≠ none
    rw [ite_eq_left (le_of_not_gt hN)]
    exact hn
  · filter_upwards [eventually_ge_atTop N] with n hn
    simp [hn, b]

private theorem specializes_tail {y : Total G} {N : ℕ}
    (h : ∀ n ≥ N, y.val.val n = (LabelCover.first G).val n) : y ⤳ tail N := by
  apply (subtype_specializes_iff _ _).mpr
  apply LabelCover.specializes_iff.mpr
  intro n a ha
  change (if N ≤ n then (LabelCover.first G).val n else none) = some a at ha
  split at ha
  · exact (h n ‹N ≤ n›).trans ha
  · cases ha

/-- Two orbits specialise to the orbit of their common normalised tail. -/
theorem ultraconnected : UltraconnectedSpace (Space G) := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  obtain ⟨u, rfl, hu⟩ := normalized x
  obtain ⟨v, rfl, hv⟩ := normalized y
  obtain ⟨N, h⟩ := eventually_atTop.mp (hu.and hv)
  refine ⟨project (tail N), ?_, ?_⟩
  · exact (specializes_tail fun n hn ↦ (h n hn).1).map quotient_covering.continuous
  · exact (specializes_tail fun n hn ↦ (h n hn).2).map quotient_covering.continuous

end EventualLabels

end TopologyByExample
