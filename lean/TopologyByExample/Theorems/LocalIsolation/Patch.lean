/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Region
public import TopologyByExample.Theorems.LocalIsolation.Cube
public import TopologyByExample.Theorems.FixedPointGermExtension
public import TopologyByExample.Theorems.FixedPointCompactExtension
public import TopologyByExample.Theorems.FixedPointAlexander
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A perturbation supported in one coordinate cube

Local realisability at one fixed point extends the map over the cube.
Use the bounded comparison and lift its changes to isotopies. Neither
isotopy moves a point outside the original open cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

variable {m : ℕ} {X : Type} [MetricSpace X] {e : E m → X} {R : ℝ}

theorem lift {P : E m ≃ₜ E m} (he : IsOpenEmbedding e) (hR : 0 < R)
    (hp : Inside P (ball 0 R)) :
    ∃ F ∈ Isotopy.supportedIn (e '' ball 0 R), ∀ x, F.map 1 (e x) = e (P x) := by
  obtain ⟨G, hg, hg'⟩ := Isotopy.alexander hR (φ := P) (fun _ hx ↦ hp.fix hx)
  have hs : G ∈ Isotopy.supportedIn (closedBall 0 R) :=
    fun t x hx ↦ hg t x (fun h ↦ hx (ball_subset_closedBall h))
  obtain ⟨F, hf, he'⟩ := extend_compact_isotopy he (isCompact_closedBall _ _) hs
  refine ⟨F, fun t y hy ↦ ?_, fun x ↦ by rw [he', hg']⟩
  by_cases h : y ∈ range e
  · obtain ⟨x, rfl⟩ := h
    rw [he', hg t x (fun h ↦ hy (mem_image_of_mem _ h))]
  exact hf t y (fun h' ↦ h (image_subset_range _ _ h'))

/-- Isolate on the unit core of a coordinate patch, while supporting all
changes in the somewhat larger open cube of radius R. -/
theorem patch [NeZero m] (hw : Available m) (he : IsOpenEmbedding e) (hR : 1 < R)
    {h : X ≃ₜ X} {o : E m} (ho : o ∈ ball 0 R) (hc : CanLocalize h (e o))
    (hs : ∀ x ∈ closedBall 0 R, h (e x) ∈ range e)
    (hf : ∀ x ∈ closedBall 0 R, h (e x) = e x → ‖x‖ < 1 ∧ x.1 = 0) :
    ∃ P ∈ Isotopy.supportedIn (e '' ball 0 R), ∃ Q ∈ Isotopy.supportedIn (e '' ball 0 R),
      Regular (((P.map 1).trans h).trans (Q.map 1)) e (e '' ball 0 R) := by
  obtain ⟨H, ⟨K, hk, hK⟩, hH⟩ := CanLocalize.extend_closedBall he hc ho hs
  have hi : Inside H univ := ⟨K, subset_univ _, hk, hK⟩
  have hF (x : E m) (hx : ‖x‖ ≤ R) (h' : H x = x) : ‖x‖ < 1 ∧ x.1 = 0 := by
    have ht := mem_closedBall_zero_iff.mpr hx
    exact hf x ht ((hH x ht).symm.trans (congrArg e h'))
  obtain ⟨A, B, ha, hb, hfin, hg⟩ := isolate hw hR hi hF
  obtain ⟨P, hp, hA⟩ := lift he (zero_lt_one.trans hR) ha
  obtain ⟨Q, hq, hB⟩ := lift he (zero_lt_one.trans hR) hb
  refine ⟨P, hp, Q, hq, regular_of_model he ?_ hfin hg⟩
  intro z hz
  change Q.map 1 (h (P.map 1 (e z))) = e (B (H (A z)))
  rw [hA, ← hH (A z) (ball_subset_closedBall (ha.maps hz)), hB]

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
