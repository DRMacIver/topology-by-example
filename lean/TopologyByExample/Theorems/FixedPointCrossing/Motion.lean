/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Free
public import TopologyByExample.Theorems.FixedPointCrossing.Strip
public import TopologyByExample.Theorems.FixedPointCrossing.Vertical
import TopologyByExample.Theorems.FixedPointCompactExtension
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Realising a graph motion in a chart

The prescribed patch contains the entire closed strip. A second open
set need contain only the nontrivial vertical intervals. This allows
the motion to fix a protected set accumulating at the ends.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {a b : ℝ} {l r : ℝ → ℝ} {O U : Set X}

/-- A graph motion with compact support in the patch and with every
point outside the given second open set kept stationary. -/
theorem Heights.motion (h : Heights a b l r) (he : IsOpenEmbedding e)
    (ho : IsOpen O) (hs : strip e a b l r ⊆ O) (hu : IsOpen U)
    (hv : ∀ s ∈ Icc a b, l s < r s → ∀ z ∈ Icc (l s) (r s), e (s, 0, z) ∈ U) :
    ∃ J : Isotopy X, Supported J O ∧ J ∈ Isotopy.supportedIn U ∧
      ∀ s ∈ Icc a b, J.map 1 (e (s, 0, l s)) = e (s, 0, r s) := by
  have hsub : strip id a b l r ⊆ e ⁻¹' O := by
    rintro _ ⟨s, h₁, z, h₂, rfl⟩
    exact hs ⟨s, h₁, z, h₂, rfl⟩
  obtain ⟨W, hw, hW, hcl, hk⟩ := exists_open_between_and_isCompact_closure
    h.compact (ho.preimage he.continuous) hsub
  obtain ⟨L, R, hL, hR, hle, hl, hr, hi, M, hM⟩ := h.extend
  have hstrict : ∀ s, L s < R s → ∀ z ∈ Icc (L s) (R s), (s, 0, z) ∈ W ∩ e ⁻¹' U := by
    intro s ht z hz
    have hmem := hi s ht
    rw [hl hmem, hr hmem] at ht hz
    exact ⟨hW ⟨s, hmem, z, hz, rfl⟩, hv s hmem ht z hz⟩
  obtain ⟨F, hF, hf⟩ := vertical hL hR hle hM (hw.inter (hu.preimage he.continuous)) hstrict
  have hF' : F ∈ Isotopy.supportedIn (closure W) :=
    fun t x hx ↦ hF t x fun h ↦ hx (subset_closure h.1)
  obtain ⟨J, hJ, hj⟩ := extend_compact_isotopy he hk hF'
  refine ⟨J, ⟨_, hk.image he.continuous, image_subset_iff.mpr hcl, hJ⟩, ?_, fun s hs ↦ ?_⟩
  · intro t x hx
    by_cases hm : x ∈ e '' closure W
    · obtain ⟨p, _, rfl⟩ := hm
      rw [hj, hF t _ (fun h ↦ hx h.2)]
    exact hJ t _ hm
  rw [hj, ← hl hs, ← hr hs, hf]

assert_standard_axioms Heights.motion

end TopologyByExample.FixedPointIndex.Crossing
