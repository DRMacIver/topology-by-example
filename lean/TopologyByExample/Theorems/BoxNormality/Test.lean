/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoxNormality.Projection
public import TopologyByExample.Theorems.BoxNormality.Diagonal
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Failure of normality for products of ordinary and box powers

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BoxNormality

open Set TopologicalSpace

variable {T Y : Type*}

/-- The preimage of a product range under the forgetful map to the
ordinary product is the box of ranges. -/
theorem range_box (f : Y → T) :
    (Power.val : Power T → ℕ → T) ⁻¹' range (fun a : ℕ → Y ↦ f ∘ a) =
      Power.box (fun _ ↦ range f) := by
  ext x
  constructor
  · rintro ⟨a, ha⟩ n
    exact ⟨a n, congrFun ha n⟩
  · intro h
    choose a ha using (show ∀ n, ∃ y, f y = x.val n from h)
    exact ⟨a, funext ha⟩

variable [TopologicalSpace T] [TopologicalSpace Y]

/-- If a separable space maps continuously onto a nonclosed open subset
of a Hausdorff space, the product of the ordinary power of the former
with the box power of the latter is not normal. -/
theorem not_normal [T2Space T] [Nonempty Y] [SeparableSpace Y]
    {f : Y → T} (hf : Continuous f) (ho : IsOpen (range f))
    {p : T} (hp : p ∈ closure (range f)) (hn : p ∉ range f) :
    ¬ NormalSpace ((ℕ → Y) × Power T) := by
  have h : Continuous (fun a : ℕ → Y ↦ f ∘ a) :=
    continuous_pi fun n ↦ hf.comp (continuous_apply n)
  apply range_test h Power.continuous_val
  · rw [range_box]
    exact Power.isOpen_box fun _ ↦ ho
  · rw [range_box]
    exact Power.not_countable_closed_cover hp hn

/-- In particular, the ordinary power times the box power of the
one-point compactification fails normality. Taking Y to be the discrete
natural numbers recovers the convergent sequence example. -/
theorem onePoint [NoncompactSpace Y] [LocallyCompactSpace Y] [T2Space Y]
    [SeparableSpace Y] : ¬ NormalSpace ((ℕ → Y) × Power (OnePoint Y)) := by
  obtain ⟨y, _⟩ := (OnePoint.denseRange_coe (X := Y)).exists_mem_open
    isOpen_univ univ_nonempty
  have : Nonempty Y := ⟨y⟩
  apply not_normal OnePoint.isOpenEmbedding_coe.continuous OnePoint.isOpen_range_coe
    (OnePoint.denseRange_coe (OnePoint.infty : OnePoint Y))
  rintro ⟨x, h⟩
  exact OnePoint.coe_ne_infty x h

end TopologyByExample.BoxNormality
