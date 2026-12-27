/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointClosure
public import TopologyByExample.Theorems.DeltaPytkeev

/-!
# Infinite refinements at an ideal point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

/-- At a point adjoined by an ideal one needs countably many infinite
subsets of each positive set, one disjoint from each small set. -/
theorem pytkeev_iff : PytkeevSpace I.Domain ↔
    ∀ A, ¬ I.Small A → ∃ B : ℕ → Set D, (∀ n, B n ⊆ A ∧ (B n).Infinite) ∧
      ∀ S, I.Small S → ∃ n, B n ⊆ Sᶜ := by
  constructor
  · intro h A ha
    have hx : I.star ∉ I.point '' A := by
      rintro ⟨d, _, hd⟩
      exact I.point_ne d hd
    obtain ⟨B, hb, hc⟩ := h.out _ _ (I.accumulates.mpr ha) hx
    refine ⟨fun n ↦ I.point ⁻¹' B n, fun n ↦
      ⟨fun _ hy ↦ I.injective.mem_set_image.mp ((hb n).1 hy), fun hf ↦ ?_⟩, ?_⟩
    · apply (hb n).2
      apply (hf.image I.point).subset
      intro y hy
      obtain ⟨d, -, rfl⟩ := (hb n).1 hy
      exact ⟨d, hy, rfl⟩
    intro S hs
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (I.neighbourhood hs)
    obtain ⟨n, hn⟩ := hc U ho hx
    exact ⟨n, fun _ hy hz ↦ hu (hn hy) (mem_image_of_mem _ hz)⟩
  intro h
  constructor
  intro A x ha hx
  cases x with
  | some d =>
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp ha _ (I.isOpen_point d) rfl
    have hye : y = I.point d := hy
    rw [hye] at hy'
    exact (hx hy').elim
  | none =>
    have he : A ⊆ I.point '' (I.point ⁻¹' A) := by
      rintro (_ | d) hd
      · exact (hx hd).elim
      exact ⟨d, hd, rfl⟩
    obtain ⟨B, hb, hc⟩ := h _ (I.accumulates.mp (closure_mono he ha))
    refine ⟨fun n ↦ I.point '' B n, fun n ↦
      ⟨image_subset_iff.mpr (hb n).1, (hb n).2.image I.injective.injOn⟩, ?_⟩
    intro U ho hu
    obtain ⟨n, hn⟩ := hc _ (I.isOpen_iff.mp ho hu)
    exact ⟨n, image_subset_iff.mpr fun _ h ↦ not_not.mp (hn h)⟩

end System

end TopologyByExample.IdealPoint
