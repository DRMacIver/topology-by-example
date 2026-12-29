/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Transfer
public import TopologyByExample.Theorems.FixedPointCancelPair
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cancellation with a prescribed upper graph

The interior of the projected coincidence condition contains the
closed lower edge after conjugation. Perform the final planar clearing
and vertical motion there and transport the result back.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}
  {ν : ℝ → ℝ} {r R s : ℝ} {K : Space n ≃ₜ Space n}

variable [CompactSpace X]

private theorem remove_rigid (hn : 2 ≤ n) (he : IsOpenEmbedding e)
    (hm : Matched f e)
    (hf : ∀ s ∈ Icc (0 : ℝ) 1, ∀ z ∈ Icc 0 (tent s), f (e (s, z, 0)) = e (s, z, 0) → z = 0)
    (hp : ∀ s ∈ Icc (0 : ℝ) 1, ∀ᶠ p in 𝓝 (s, 0, 0), Projected f e p p) :
    Removable f (range e) (e (0, 0, 0)) (e (1, 0, 0)) := by
  let U := {p | Projected f e p p}
  refine ChartStrip.cancel_pair hn he f tent_continuous tent_zero tent_one (fun _ ↦ tent_pos)
    hm hf (isOpen_interior (s := U)) ?_ ?_
  · exact fun s hs ↦ mem_interior_iff_mem_nhds.mpr (hp s hs)
  intro s z w u h
  have h' : Projected f e (s, z, w) (s, z, w) := interior_subset h
  exact h' u

/-- Cancel the endpoints when the image of the lower edge is the prescribed graph. -/
theorem Matched.removable (hn : 2 ≤ n) (h : Ready f e F) (hm : Matched f e) :
    Removable f (range e) (e (0, 0, 0)) (e (1, 0, 0)) := by
  obtain ⟨r, R, a⟩ := h.shelter
  obtain ⟨ν, hν, hc⟩ := hm.control h.chart
  obtain ⟨K, hk⟩ := hν.signed n r a.height
  obtain ⟨g, hg, ho⟩ := hk.lift h.chart
  have hf := a.preserve_fixed h hk hg ho
  apply Removable.conjugate (g := g) _ (fun x hx ↦ ho x (fun h ↦ hx (image_subset_range _ _ h)))
    (hf _ (h.endpoint (.inl rfl))) (hf _ (h.endpoint (.inr rfl)))
  exact remove_rigid hn h.chart (a.matched hm hk hg)
    (fun _ hs _ hz he ↦ h.strip hs hz ((readIn_fixed hf _).mp he))
    (fun _ hs ↦ a.read h.chart hm hc hk hg ho hs)

assert_standard_axioms Matched.removable

end TopologyByExample.FixedPointIndex.Cancellation
