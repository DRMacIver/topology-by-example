/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchCarrier

/-!
# Coincident labels on a countable list

A countable dense sample on the code side suffices for all
assignments of binary labels to the listed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.Carrier

open Set Filter Topology

variable (D : Carrier)

theorem lists (h : D.system.Rich) :
    ∃ f : ℕ → D.Space, ∀ c : ℕ → Code,
      ∃ (x y : D.Space) (i j : ℕ → ℕ) (t : Code), x ≠ y ∧
        Tendsto (f ∘ i) atTop (𝓝 x) ∧ Tendsto (f ∘ j) atTop (𝓝 y) ∧
        Tendsto (c ∘ i) atTop (𝓝 t) ∧ Tendsto (c ∘ j) atTop (𝓝 t) := by
  have hne : D.region.Nonempty :=
    ne_empty_iff_nonempty.mp fun e ↦ D.uncountable (e.symm ▸ countable_empty)
  obtain ⟨f, hf, hd⟩ := D.system.sample hne
  let g : ℕ → D.Space := fun n ↦ ⟨f n, hf n⟩
  refine ⟨g, fun c ↦ ?_⟩
  let r : Request := fun _ i ↦ ((f i).val, c i)
  have hu : ¬r.target.Countable := by
    intro e
    exact System.large_image D.uncountable
      ((e.mono (show D.system.code '' D.region ⊆ r.target from
        subset_iInter fun _ ↦ hd)))
  obtain ⟨a, t, ha⟩ := h r hu
  obtain ⟨_, i, -, -, hi, ht⟩ := ha false
  obtain ⟨_, j, -, -, hj, hs⟩ := ha true
  have hi' : Tendsto (f ∘ i) atTop (𝓝 (D.system.point (a, false))) := hi
  have hj' : Tendsto (f ∘ j) atTop (𝓝 (D.system.point (a, true))) := hj
  have hx := D.closed.mem_of_tendsto hi' (Eventually.of_forall fun n ↦ hf (i n))
  have hy := D.closed.mem_of_tendsto hj' (Eventually.of_forall fun n ↦ hf (j n))
  exact ⟨⟨_, hx⟩, ⟨_, hy⟩, i, j, t, fun e ↦
    Bool.false_ne_true (congrArg Prod.snd (D.system.point.injective (congrArg Subtype.val e))),
    D.embedding.isInducing.tendsto_nhds_iff.mpr hi',
    D.embedding.isInducing.tendsto_nhds_iff.mpr hj', ht, hs⟩

end TopologyByExample.TwinPatches.Carrier
