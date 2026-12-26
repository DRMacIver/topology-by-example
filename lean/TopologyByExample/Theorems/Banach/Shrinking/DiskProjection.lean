/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Central
public import TopologyByExample.Theorems.Banach.Shrinking.RadialShrink
public import TopologyByExample.Theorems.Banach.Shrinking.Bing

/-!
# The projection of the disk product is a near-homeomorphism

The hypotheses express the size, retraction and ball-pair conditions
used in the proof. The two controls on the radial homeomorphism apply
near the boundary and near the centres respectively.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

universe u

variable {X E : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] [Nontrivial E]

/-- The projection of the disk product meets Bing's shrinking criterion. -/
theorem canShrink_disk (hi : ¬ FiniteDimensional ℝ X)
    (hw : Cardinals.weight (X × E) ≤ Cardinals.density X)
    {i : X → E} {j : E → X} (hi' : Continuous i) (hj : Continuous j)
    (hij : Function.LeftInverse j i)
    (b : Disk E ≃ₜ E × E) (hb : ∀ y, (b y).2 = 0 ↔ ‖y.val‖ = 1) :
    CanShrink (@Prod.fst X (Disk E)) := by
  intro U hu he V ho hd
  obtain ⟨α, W, hc, ha, hw', hw₁, hc'⟩ := exists_central_control ho hd
  obtain ⟨f, hf, h⟩ := exists_covering_boundary hi hw hi' hj hij b hb (hu.inter hw')
    (fun x ↦ ⟨he _, hw₁ _⟩)
  obtain ⟨m, hm, hs⟩ := exists_radial_shrinking hf ho hd hc ha
  refine ⟨m ∘ f.g, near_postcomp f.near m, fun p ↦ ?_, fun x ↦ ?_⟩
  · rw [Function.comp_apply, hm]
    exact (h p).1
  rcases hs x with hs | ⟨T, ht, ht'⟩
  · exact hs
  obtain ⟨S, hs, hs'⟩ := hc' x
  refine ⟨T ∩ S, inter_mem ht hs, fun p q hp hq ↦ hs' _ hp.2 _ hq.2 _ _
    ?_ ?_ (ht' p hp.1) (ht' q hq.1)⟩
  · rw [Function.comp_apply, hm]; exact (h p).2
  · rw [Function.comp_apply, hm]; exact (h q).2

/-- Compress the whole disk factor as finely as desired. -/
theorem near_fst_disk (hi : ¬ FiniteDimensional ℝ X)
    (hw : Cardinals.weight (X × E) ≤ Cardinals.density X)
    {i : X → E} {j : E → X} (hi' : Continuous i) (hj : Continuous j)
    (hij : Function.LeftInverse j i)
    (b : Disk E ≃ₜ E × E) (hb : ∀ y, (b y).2 = 0 ↔ ‖y.val‖ = 1) :
    IsNearHomeomorphism (@Prod.fst X (Disk E)) := by
  have : CompleteSpace (Disk E) := isClosed_closedBall.completeSpace_coe
  exact (canShrink_disk hi hw hi' hj hij b hb).isNearHomeomorphism continuous_fst
    (Function.Surjective.denseRange fun x ↦ ⟨(x, centre E), rfl⟩)

end TopologyByExample.Banach.Shrinking
